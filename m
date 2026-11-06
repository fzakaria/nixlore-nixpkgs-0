From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atuin: fix timing issues
Date: Fri, 06 Nov 2026 02:56:11 +0000
Message-ID: <583850.patch.18fae4b071e6@nixpkgs.nixlore.dev>
In-Reply-To: <583850@nixpkgs.nixlore.dev>
References: <583850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583850/commits/18fae4b071e6f9eee505d72f2cbf8e9fb759751d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin/package.nix | 31 +++++++++++++++----------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 26900cd2a3b9..4946729a9883 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -30,6 +30,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-rwB3hdVygTRAxaSCIioFAjMWw9V5bkRUBXHyFrQ4MtI=";
 
+  # crates/atuin-common/src/secrets.rs sets a `REDACT_BUDGET` of 250ms for release builds
+  # and 5s (which we increase to 30s here) for debug builds.
+  # 5s (let alone 250ms) is too short for the tests to pass sometimes, but increasing
+  # the timeout by patching it for release mode would make some things slower at runtime.
+  postPatch = ''
+    substituteInPlace crates/atuin-common/src/secrets.rs \
+      --replace-fail 'Duration::from_secs(5)' 'Duration::from_secs(30)'
+  '';
+
   # atuin's default features include 'check-updates', which do not make sense
   # for distribution builds. List all other default features.
   # see https://github.com/atuinsh/atuin/blob/main/crates/atuin/Cargo.toml#L42
@@ -70,6 +79,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/atuin gen-completions -s zsh)
   '';
 
+  # Due to the REDACT_BUDGET issue mentioned above, we need to build the tests in debug mode.
+  checkType = "debug";
+
+  # Many tests are timing-sensitive on Darwin.
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
   checkFlags = [
     # tries to make a network access
     "--skip=registration"
@@ -85,22 +100,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=operator_creates_resets_and_deletes_a_user"
     # timing-dependent: fails when the index reload is too fast to measure
     "--skip=end_history_is_not_starved_by_an_index_reload"
-    # timing sensitive
-    "--skip=a_copy_behind_another_machine_catches_up_as_it_resumes"
-    "--skip=capture_starts_when_the_config_turns_it_on"
-    "--skip=continuing_a_diverged_session_carries_one_branch"
-    "--skip=continuing_in_another_agent_carries_the_conversation"
-    "--skip=disjoint_concurrent_deletes_leave_the_index_empty"
-    "--skip=a_session_gone_on_with_elsewhere_catches_up_where_it_came_from::agent_1_Agent__Claude"
-    "--skip=capture_keeps_the_conversation_and_tool_calls::agent_1_Agent__Claude::capture_tools_1_true"
-    "--skip=capture_follows_a_transcript_exactly_once_across_restarts::agent_1_Agent__Claude"
-    "--skip=capture_follows_a_transcript_exactly_once_across_restarts::agent_3_Agent__Copilot"
-    "--skip=capture_follows_a_transcript_exactly_once_across_restarts::agent_4_Agent__Opencode"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Pi's liveness checks can treat unrelated host processes as an active session
-    "--skip=a_diverged_copy_resumes_only_as_chosen::agent_4_Agent__Pi"
-    "--skip=a_session_gone_on_with_elsewhere_catches_up_where_it_came_from::agent_3_Agent__Pi"
   ];
 
   # The e2e tests start an interactive bash, which sources the host's
