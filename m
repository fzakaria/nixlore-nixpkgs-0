From: "DanConwayDev" <DanConwayDev@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] ngit-grasp: init at 3.0.4
Date: Fri, 18 Sep 2026 15:07:44 +0000
Message-ID: <564621.patch.edd97406fdf3@nixpkgs.nixlore.dev>
In-Reply-To: <564621@nixpkgs.nixlore.dev>
References: <564621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564621/commits/edd97406fdf3c4ae4b4ffe19d7e9cdfc91ec85f3
X-GitHub-Login: DanConwayDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the standalone distributed Git hosting service and fixture for ngit
integration tests from its canonical self-hosted release tag. Provide Git,
OpenSSH and OpenSSL, wrap runtime tools and CA defaults, and run the full
package suite wherever Unix target binaries can execute.

Backport two merged upstream test fixes: seed dependency-batching inputs
before explicit maintenance, and wait for complete reconnect evidence.
Keep production behavior unchanged. Patch runtime-generated shell fixtures
for the sandbox and permit Darwin loopback networking. Windows support and
a service module are outside this addition.

Validation: native Linux package tests and install checks pass. The exact
package also passed the user's ARM Linux and ARM Darwin review runs.
Formatting, parsing, platform evaluation and nixpkgs-vet passed during
candidate validation. No tests are disabled.

Assisted-by: Codex (GPT-5)
Assisted-by: Codex (GPT-6)
---
 .../deterministic-dependency-batching.patch   | 347 ++++++++++++++++++
 pkgs/by-name/ng/ngit-grasp/package.nix        |  97 +++++
 .../ngit-grasp/reconnect-test-readiness.patch |  97 +++++
 3 files changed, 541 insertions(+)
 create mode 100644 pkgs/by-name/ng/ngit-grasp/deterministic-dependency-batching.patch
 create mode 100644 pkgs/by-name/ng/ngit-grasp/package.nix
 create mode 100644 pkgs/by-name/ng/ngit-grasp/reconnect-test-readiness.patch

diff --git a/pkgs/by-name/ng/ngit-grasp/deterministic-dependency-batching.patch b/pkgs/by-name/ng/ngit-grasp/deterministic-dependency-batching.patch
new file mode 100644
index 000000000000..20cf59bdaf98
--- /dev/null
+++ b/pkgs/by-name/ng/ngit-grasp/deterministic-dependency-batching.patch
@@ -0,0 +1,347 @@
+From b58691301b20cee9919b8e2e7f8631b4050cdac8 Mon Sep 17 00:00:00 2001
+From: DanConwayDev <DanConwayDev@protonmail.com>
+Date: Mon, 21 Sep 2026 15:01:27 +0000
+Subject: [PATCH] test(sync): make dependency batching regression deterministic
+
+Sequential acceptance publications can cross maintenance ticks and retain
+independent retry deadlines, so the Darwin test can fail despite correct
+per-pass batching. Replace that timer-dependent integration assertion with
+a manager test that seeds both cold dependencies before explicit maintenance.
+
+Observe the actual WebSocket REQ and require both IDs in one filter with the
+correct limit. Bound fixture waits and own its task through an abort guard.
+Keep existing admission and recovery integration coverage; production sync
+behavior and timer settings are unchanged. Document the batching precondition.
+
+Validation: full workspace suite passed (3,566 passed, 16 ignored), batching
+regression passed 20 repetitions, and formatting/whitespace checks passed.
+Independent review found no blockers. Darwin packaging validation is pending.
+
+Assisted-by: Codex (GPT-6)
+---
+ docs/how-to/test-fixtures.md          |   6 +
+ src/sync/mod.rs                       | 166 ++++++++++++++++++++++++++
+ tests/sync/maintainer_reprocessing.rs | 106 +---------------
+ 3 files changed, 173 insertions(+), 105 deletions(-)
+
+diff --git a/docs/how-to/test-fixtures.md b/docs/how-to/test-fixtures.md
+index 138ffe7..9a13144 100644
+--- a/docs/how-to/test-fixtures.md
++++ b/docs/how-to/test-fixtures.md
+@@ -72,6 +72,12 @@ and retain assertions about terminal flush and post-push promotion ordering.
+ Fixed sleeps remain appropriate only when elapsed time is itself under test;
+ polling an observable condition must always have a bounded deadline.
+ 
++For maintenance batching, seed all due inputs before explicitly invoking the
++manager pass and inspect the emitted query. Sequential network publications can
++straddle timer ticks and acquire different retry deadlines; waiting longer does
++not guarantee they will ever share a batch. Keep separate integration coverage
++for admission and eventual recovery through the public protocol.
++
+ Targeted regressions include `fixture_lifecycle`, `relay_identity`,
+ `git_response_streaming`, and the shared Git-server tests in `sync`.
+ Full package validation remains necessary after these scoped checks.
+diff --git a/src/sync/mod.rs b/src/sync/mod.rs
+index 85d2fe5..c7b762a 100644
+--- a/src/sync/mod.rs
++++ b/src/sync/mod.rs
+@@ -9272,6 +9272,172 @@ impl SyncManager {
+ mod tests {
+     use super::*;
+ 
++    /// Seed both repositories before driving maintenance: sequential network
++    /// publication can straddle ticks and leave their retry deadlines offset.
++    #[tokio::test]
++    async fn unresolved_repositories_share_one_dependency_poll_per_relay() {
++        use futures_util::{SinkExt, StreamExt};
++        use tokio_tungstenite::tungstenite::Message;
++
++        let listener = tokio::net::TcpListener::bind("127.0.0.1:0")
++            .await
++            .expect("reserve query observer listener");
++        let address = listener.local_addr().unwrap();
++        let relay_url = format!("ws://{address}");
++        let (query_tx, query_rx) = tokio::sync::oneshot::channel();
++        let server = tokio::spawn(async move {
++            let (socket, _) = listener.accept().await.unwrap();
++            let mut socket = tokio_tungstenite::accept_async(socket).await.unwrap();
++            let mut query_tx = Some(query_tx);
++            while let Some(frame) = socket.next().await {
++                let frame = frame.unwrap();
++                if !frame.is_text() {
++                    continue;
++                }
++                let request: serde_json::Value =
++                    serde_json::from_str(frame.to_text().unwrap()).unwrap();
++                if request[0] == "REQ" {
++                    // Observe the complete dependency exchange through its CLOSE.
++                    query_tx
++                        .take()
++                        .expect("one batched dependency query")
++                        .send(request.clone())
++                        .unwrap();
++                    socket
++                        .send(Message::Text(
++                            serde_json::json!(["EOSE", request[1]]).to_string().into(),
++                        ))
++                        .await
++                        .unwrap();
++                } else if request[0] == "CLOSE" {
++                    break;
++                }
++            }
++        });
++        // Abort the owned fixture on assertion failure as well as normal exit.
++        struct AbortServer(tokio::task::AbortHandle);
++        impl Drop for AbortServer {
++            fn drop(&mut self) {
++                self.0.abort();
++            }
++        }
++        let _server_guard = AbortServer(server.abort_handle());
++        let directory = tempfile::tempdir().expect("create manager directory");
++        let git_path = directory.path().join("git");
++        let mut config = Config::for_testing();
++        config.git_data_path = git_path.to_string_lossy().into_owned();
++        config.relay_data_path = directory
++            .path()
++            .join("relay")
++            .to_string_lossy()
++            .into_owned();
++        // Cold-index behavior is the subject; no wall-clock TTL wait is needed.
++        config.rejected_hot_cache_duration_secs = 0;
++        let purgatory = Arc::new(crate::purgatory::Purgatory::new(git_path.clone()));
++        let runtime = crate::nostr::builder::create_relay(
++            &config,
++            purgatory.clone(),
++            crate::grasp06::receive::RepoInitLocks::default(),
++            None,
++        )
++        .await
++        .expect("create manager relay runtime");
++        // Treat the observer as our own service to suppress unrelated live
++        // subscriptions. Exact-ID recovery still uses its connected socket.
++        let mut manager = SyncManager::new(
++            None,
++            address.to_string(),
++            runtime.stores.database.clone(),
++            runtime.write_policy,
++            runtime.relay,
++            &config,
++            git_path.clone(),
++            None,
++            None,
++            None,
++        );
++        let connection = RelayConnection::new(
++            relay_url.clone(),
++            None,
++            RelayTargetSource::OperatorConfigured,
++            OutboundTargetPolicy::default(),
++        );
++        connection.connect(5).await.expect("connect query observer");
++        manager.connections.insert(relay_url.clone(), connection);
++        manager.relay_sync_index.write().await.insert(
++            relay_url.clone(),
++            RelayState {
++                connection_status: ConnectionStatus::Connected,
++                ..RelayState::default()
++            },
++        );
++        let invitee = Keys::generate();
++        let mut expected_ids = HashSet::new();
++        for identifier in ["batched-dependency-one", "batched-dependency-two"] {
++            let owner = Keys::generate();
++            let invitation = EventBuilder::new(Kind::GitRepoAnnouncement, "Owner invitation")
++                .tags([
++                    Tag::identifier(identifier),
++                    Tag::custom(
++                        "clone",
++                        [format!("https://example.invalid/{identifier}.git")],
++                    ),
++                    Tag::custom("relays", [relay_url.clone()]),
++                    Tag::custom("maintainers", [invitee.public_key().to_hex()]),
++                ])
++                .finalize(&owner)
++                .unwrap();
++            expected_ids.insert(invitation.id.to_hex());
++            manager.rejected_events_index.add_announcement_from_relay(
++                invitation,
++                owner.public_key(),
++                identifier.into(),
++                RejectionReason::DoesNotListService,
++                Some(relay_url.clone()),
++            );
++            let acceptance = EventBuilder::new(Kind::GitRepoAnnouncement, "Invitee acceptance")
++                .tags([
++                    Tag::identifier(identifier),
++                    Tag::custom("clone", [format!("http://{address}/{identifier}.git")]),
++                    Tag::custom("relays", [relay_url.clone()]),
++                    Tag::custom("maintainers", [owner.public_key().to_hex()]),
++                ])
++                .finalize(&invitee)
++                .unwrap();
++            purgatory.add_announcement(
++                acceptance,
++                identifier.into(),
++                invitee.public_key(),
++                git_path.join(identifier),
++                HashSet::from([relay_url.clone()]),
++            );
++        }
++
++        // No background manager loop runs: this pass sees both fresh entries.
++        tokio::time::timeout(
++            Duration::from_secs(5),
++            manager.sync_purgatory_announcements_to_index(),
++        )
++        .await
++        .expect("maintenance must finish");
++        let query = tokio::time::timeout(Duration::from_secs(5), query_rx)
++            .await
++            .expect("dependency query deadline")
++            .expect("query observer");
++        assert_eq!(query.as_array().unwrap().len(), 3, "one exact-ID filter");
++        let actual_ids: HashSet<String> = serde_json::from_value(query[2]["ids"].clone()).unwrap();
++        assert_eq!(
++            actual_ids, expected_ids,
++            "both repositories share one query"
++        );
++        assert_eq!(query[2]["limit"], 2);
++        tokio::time::timeout(Duration::from_secs(5), server)
++            .await
++            .expect("query fixture must finish after CLOSE")
++            .expect("query fixture");
++        manager.shutdown().await;
++    }
++
+     #[tokio::test]
+     async fn accepted_dependency_reprocesses_a_synced_policy_orphan() {
+         let directory = tempfile::tempdir().expect("create test directory");
+diff --git a/tests/sync/maintainer_reprocessing.rs b/tests/sync/maintainer_reprocessing.rs
+index d19f116..1d9746b 100644
+--- a/tests/sync/maintainer_reprocessing.rs
++++ b/tests/sync/maintainer_reprocessing.rs
+@@ -37,9 +37,7 @@ use std::time::Duration;
+ 
+ use nostr_sdk::prelude::*;
+ 
+-use crate::common::{
+-    censoring_proxy::CensoringProxy, mock_relay::MockRelay, sync_helpers::*, TestRelay,
+-};
++use crate::common::{sync_helpers::*, TestRelay};
+ 
+ async fn wait_for_log(path: &Path, needle: &str, timeout: Duration) -> bool {
+     let deadline = tokio::time::Instant::now() + timeout;
+@@ -591,108 +589,6 @@ async fn test_invitee_only_acceptance_recovers_cold_owner_invitation() {
+     owner_relay.stop().await;
+ }
+ 
+-/// Cold dependency polling for separate repositories sharing a relay is
+-/// combined into one exact-ID query on each maintenance round.
+-#[tokio::test]
+-async fn unresolved_repositories_share_one_dependency_poll_per_relay() {
+-    let source = MockRelay::start().await;
+-    let proxy = CensoringProxy::start(source.url()).await;
+-    let invitee_relay =
+-        TestRelay::start_with_sync_and_rejected_hot_cache(Some(proxy.url().to_string()), 1).await;
+-    let invitee_keys = Keys::generate();
+-    let owners = [Keys::generate(), Keys::generate()];
+-    let identifiers = ["batched-dependency-one", "batched-dependency-two"];
+-
+-    let mut invitations = Vec::new();
+-    for (owner, identifier) in owners.iter().zip(identifiers) {
+-        let invitation = EventBuilder::new(Kind::GitRepoAnnouncement, "Owner invitation")
+-            .tags([
+-                Tag::identifier(identifier),
+-                Tag::custom(
+-                    "clone",
+-                    [format!(
+-                        "https://example.invalid/{}/{}.git",
+-                        owner.public_key().to_hex(),
+-                        identifier
+-                    )],
+-                ),
+-                Tag::custom("relays", [proxy.url().to_string()]),
+-                Tag::custom("maintainers", [invitee_keys.public_key().to_hex()]),
+-            ])
+-            .finalize(owner)
+-            .expect("Failed to create owner invitation");
+-        send_to_relay_url(source.url(), &invitation)
+-            .await
+-            .expect("Failed to seed owner invitation");
+-        invitations.push(invitation);
+-    }
+-
+-    for invitation in &invitations {
+-        let invitation_note = invitation
+-            .id
+-            .to_bech32()
+-            .expect("Failed to encode invitation event ID");
+-        assert!(
+-            wait_for_log(
+-                &invitee_relay.log_path(),
+-                &invitation_note,
+-                Duration::from_secs(10),
+-            )
+-            .await,
+-            "Invitee relay should reject and index both owner invitations"
+-        );
+-        proxy.withhold(invitation.id);
+-    }
+-
+-    // Passage of the configured one-second hot-cache TTL is required so both
+-    // repositories exercise cold exact-ID recovery on the same relay.
+-    tokio::time::sleep(Duration::from_secs(2)).await;
+-
+-    let acceptances: Vec<Event> = owners
+-        .iter()
+-        .zip(identifiers)
+-        .zip(&invitations)
+-        .map(|((owner, identifier), invitation)| {
+-            repository_announcement(
+-                &invitee_keys,
+-                &[&invitee_relay],
+-                &[owner.public_key()],
+-                identifier,
+-            )
+-            .custom_created_at(timestamp_after(invitation.created_at))
+-            .finalize(&invitee_keys)
+-            .expect("Failed to create invitee acceptance")
+-        })
+-        .collect();
+-    let client = Client::default();
+-    client
+-        .add_relay(invitee_relay.url())
+-        .await
+-        .expect("Failed to add invitee relay");
+-    client.connect().await;
+-    for acceptance in &acceptances {
+-        client
+-            .send_event(acceptance)
+-            .await
+-            .expect("Failed to publish invitee acceptance");
+-    }
+-    client.disconnect().await;
+-
+-    assert!(
+-        wait_for_log(
+-            &invitee_relay.log_path(),
+-            "repository_count=2 requested_count=2 fetched_count=0",
+-            Duration::from_secs(20),
+-        )
+-        .await,
+-        "Separate repositories should share one dependency query to their common relay"
+-    );
+-
+-    invitee_relay.stop().await;
+-    proxy.stop().await;
+-    source.stop().await;
+-}
+-
+ /// Listing a maintainer immediately authorizes that maintainer's state for the
+ /// inviting owner's repository; reciprocal acceptance is not required.
+ ///
+-- 
+2.54.0
+
diff --git a/pkgs/by-name/ng/ngit-grasp/package.nix b/pkgs/by-name/ng/ngit-grasp/package.nix
new file mode 100644
index 000000000000..029ec1a94e0c
--- /dev/null
+++ b/pkgs/by-name/ng/ngit-grasp/package.nix
@@ -0,0 +1,97 @@
+{
+  cacert,
+  fetchgit,
+  git,
+  lib,
+  makeWrapper,
+  openssh,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ngit-grasp";
+  version = "3.0.4";
+
+  __structuredAttrs = true;
+
+  # The tests start relay fixtures on loopback sockets.
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchgit {
+    url = "https://ngit.dev/ngit-grasp.git";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Lb/DdfrMsfYnp+aUVGhpLxnNxPTEukUToDpXIteYZp8=";
+  };
+
+  cargoHash = "sha256-tbYG9Kr+e+MKA9oFR7lwDCq8PNqJyovSobPUGNoeByY=";
+
+  # Backport upstream test synchronization fixes pending the next release.
+  patches = [
+    ./deterministic-dependency-batching.patch
+    ./reconnect-test-readiness.patch
+  ];
+
+  postPatch = ''
+    # This test creates its fake Git script at runtime, after shebang patching.
+    substituteInPlace tests/git_response_streaming.rs \
+      --replace-fail '#!/usr/bin/env bash' '#!${stdenv.shell}'
+  '';
+
+  cargoBuildFlags = [
+    "-p"
+    "ngit-grasp"
+  ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    pkg-config
+  ];
+
+  buildInputs = [ openssl ];
+
+  propagatedUserEnvPkgs = [
+    git
+    openssh
+  ];
+
+  nativeCheckInputs = [
+    cacert
+    git
+  ];
+
+  # Run the package suite, including integration tests with local relay fixtures.
+  cargoTestFlags = [
+    "-p"
+    "ngit-grasp"
+  ];
+
+  postInstall = ''
+    wrapProgram "$out/bin/ngit-grasp" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          git
+          openssh
+        ]
+      } \
+      --set-default SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  versionCheckProgram = "${placeholder "out"}/bin/ngit-grasp";
+
+  meta = {
+    description = "Distributed Git hosting service powered by Nostr";
+    homepage = "https://ngit.dev/ngit-grasp";
+    changelog = "https://ngit.dev/ngit-grasp/changelog";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ danconwaydev ];
+    mainProgram = "ngit-grasp";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/ng/ngit-grasp/reconnect-test-readiness.patch b/pkgs/by-name/ng/ngit-grasp/reconnect-test-readiness.patch
new file mode 100644
index 000000000000..b7cfcffecff3
--- /dev/null
+++ b/pkgs/by-name/ng/ngit-grasp/reconnect-test-readiness.patch
@@ -0,0 +1,97 @@
+From 113b456d7febf1bdd18837fa3bb471875f7d7dc6 Mon Sep 17 00:00:00 2001
+From: DanConwayDev <DanConwayDev@protonmail.com>
+Date: Mon, 21 Sep 2026 15:01:40 +0000
+Subject: [PATCH] test(sync): wait for complete reconnect recovery evidence
+
+A delayed test task may observe more than the requested two reconnects.
+Treat the fixture's minimum session count as the readiness precondition,
+then wait for the complete relay-specific retained-failure-streak log line.
+
+This preserves the backoff assertion without assuming when the test task
+runs or accepting another relay's log as readiness. Production reconnect
+behavior and deadlines are unchanged; unrelated fixture cleanup is excluded.
+
+Validation: full workspace suite passed (3,566 passed, 16 ignored); both
+focused reconnect tests passed after final import cleanup. Formatting and
+whitespace checks passed. Independent review found no remaining findings.
+
+Assisted-by: Codex (GPT-6)
+---
+ tests/sync/reconnect_backoff.rs | 39 ++++++++++++---------------------
+ 1 file changed, 14 insertions(+), 25 deletions(-)
+
+diff --git a/tests/sync/reconnect_backoff.rs b/tests/sync/reconnect_backoff.rs
+index 3730563..95d1bbb 100644
+--- a/tests/sync/reconnect_backoff.rs
++++ b/tests/sync/reconnect_backoff.rs
+@@ -31,35 +31,29 @@ async fn discovery_only_mailbox_keeps_failure_history_through_cleanup() {
+     flapping
+         .wait_for_connections(2, Duration::from_secs(60))
+         .await;
+-    let logs = wait_for_log(
+-        &syncing.log_path(),
+-        "consecutive_failures=1",
+-        Duration::from_secs(15),
+-    )
+-    .await;
+-    assert!(logs.lines().any(|line| {
+-        line.contains(flapping.url())
+-            && line.contains("consecutive_failures=1")
+-            && line.contains("preserving failure streak until stable")
+-    }));
++    wait_for_retained_failure_streak(&syncing, flapping.url(), Duration::from_secs(15)).await;
+ 
+     syncing.stop().await;
+     flapping.stop().await;
+     index.stop().await;
+ }
+ 
+-async fn wait_for_log(log_path: &std::path::Path, needle: &str, timeout: Duration) -> String {
++async fn wait_for_retained_failure_streak(relay: &TestRelay, url: &str, timeout: Duration) {
+     tokio::time::timeout(timeout, async {
+         loop {
+-            let contents = std::fs::read_to_string(log_path).unwrap_or_default();
+-            if contents.contains(needle) {
+-                return contents;
++            let contents = std::fs::read_to_string(relay.log_path()).unwrap_or_default();
++            if contents.lines().any(|line| {
++                line.contains(url)
++                    && line.contains("consecutive_failures=1")
++                    && line.contains("preserving failure streak until stable")
++            }) {
++                return;
+             }
+             tokio::task::yield_now().await;
+         }
+     })
+     .await
+-    .unwrap_or_else(|_| panic!("relay log never contained {needle:?}"))
++    .unwrap_or_else(|_| panic!("relay {url} never reconnected with its first failure retained"));
+ }
+ 
+ #[tokio::test]
+@@ -101,17 +95,12 @@ async fn flapping_relay_handshakes_do_not_reset_exponential_backoff() {
+     // its WebSocket handshake as proof of stability. Each session reaches a
+     // normal REQ before the fixture drops it. Unit coverage below the actor
+     // boundary verifies that the retained count drives the next backoff step.
+-    let attempts = flapping
++    // The fixture reports all sessions observed so far. A delayed test task
++    // may resume after further reconnects; only the minimum is a precondition.
++    flapping
+         .wait_for_connections(2, Duration::from_secs(25))
+         .await;
+-    assert_eq!(attempts.len(), 2);
+-    let logs = wait_for_log(
+-        &syncing.log_path(),
+-        "consecutive_failures=1",
+-        Duration::from_secs(20),
+-    )
+-    .await;
+-    assert!(logs.contains("preserving failure streak until stable"));
++    wait_for_retained_failure_streak(&syncing, flapping.url(), Duration::from_secs(20)).await;
+ 
+     client.disconnect().await;
+     syncing.stop().await;
+-- 
+2.54.0
+
