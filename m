From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] stalwart_1_0: 1.0.0 -> 1.1.1
Date: Mon, 02 Nov 2026 18:41:45 +0000
Message-ID: <582349.patch.bd2b790352e0@nixpkgs.nixlore.dev>
In-Reply-To: <582349@nixpkgs.nixlore.dev>
References: <582349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582349/commits/bd2b790352e0fb04f9374696447f88d901720103
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/stalwart/compare/v1.0.0...v1.1.1
* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v1.1.1
* clean up module by removing code related to checkPhase. Upstream has
  moved all tests to a private repository as part of initiative to
  "protect stalwart from AI clones" [1]

Resolves: #581790

[1] https://stalw.art/blog/protecting-stalwart/
---
 pkgs/by-name/st/stalwart_1_0/package.nix | 175 +++--------------------
 1 file changed, 20 insertions(+), 155 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1_0/package.nix b/pkgs/by-name/st/stalwart_1_0/package.nix
index 85bc8b9de911..28304dd4e9fc 100644
--- a/pkgs/by-name/st/stalwart_1_0/package.nix
+++ b/pkgs/by-name/st/stalwart_1_0/package.nix
@@ -1,28 +1,30 @@
 {
   lib,
+  stdenv,
   rustPlatform,
+  callPackage,
   fetchFromGitHub,
-  pkg-config,
+  nix-update-script,
+  _experimental-update-script-combinators,
+
   aws-lc,
   bzip2,
+  foundationdb,
+  pkg-config,
+  rocksdb_11_8,
   rust-jemalloc-sys-unprefixed,
   sqlite,
-  foundationdb,
   zstd,
-  stdenv,
-  _experimental-update-script-combinators,
-  nix-update-script,
-  rocksdb,
-  callPackage,
-  cacert,
-  libredirect,
-  writeTextFile,
+
   withFoundationdb ? false,
   stalwartEnterprise ? false,
 }:
+let
+  rocksdb = rocksdb_11_8;
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "1.0.0";
+  version = "1.1.1";
 
   __structuredAttrs = true;
 
@@ -30,10 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LqqXdkbJwEF/Pmw/aCNFPuw0dGrH+3evcEATYXv75tU=";
+    hash = "sha256-qspkVWx2myrPzctMRrPse3m1tniRe5L7+cAOr8avML8=";
   };
 
-  cargoHash = "sha256-iGbpHgtLvKBO/YUB0LOuxRRIny9RONkTNpMjjOvWI2M=";
+  cargoHash = "sha256-Wdqv6GAsQZNlt6xdiM/iEyP8WBYK26z0d3fA7iedVoU=";
 
   env = {
     ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
@@ -78,6 +80,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "redis"
     "azure"
     "nats"
+    "keep"
   ]
   ++ lib.optionals withFoundationdb [ "foundationdb" ]
   ++ lib.optionals stalwartEnterprise [ "enterprise" ];
@@ -88,148 +91,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   cargoTestFlags = finalAttrs.cargoBuildFlags;
 
-  doCheck = true;
-  nativeCheckInputs = [
-    # ... panicked at crates/utils/src/lib.rs:94:17: Failed to build TLS connectors: Failed to build platform verifier: unexpected error: No CA certificates were loaded from the system
-    cacert
-  ];
-
-  # Allow network access during tests on Darwin/macOS
-  __darwinAllowLocalNetworking = true;
-  # Allow access to DNS settings exposed via config daemon
-  # thread ... panicked at tests/src/lib.rs:49:13: Errors: [ Build { ... , message: "Failed to read system DNS config: failed to access System Configuration dynamic store", }, ]
-  #  -> https://github.com/hickory-dns/hickory-dns/blob/f09321075b1f97902b7bc4ca4ffda7816fcf2971/crates/resolver/src/system_conf/apple.rs#L21
-  #    ->  https://crates.io/crates/system-configuration
-  #      -> https://developer.apple.com/documentation/systemconfiguration/scdynamicstore?language=objc
-  #        -> "The handle to an open dynamic store session with the system configuration daemon." (configd)
-  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    (allow mach-lookup (global-name "com.apple.SystemConfiguration.configd"))
-  '';
-
-  preCheck =
-    let
-      nsswitch = writeTextFile {
-        name = "nsswitch.conf";
-        text = ''
-          hosts: files dns
-        '';
-      };
-      hosts = writeTextFile {
-        name = "hosts";
-        text = ''
-          127.0.0.1 localhost
-        '';
-      };
-      # ... panicked at tests/src/lib.rs:49:13: Errors: [ Build { ... , message: "Failed to read system DNS config: io error: No such file or directory (os error 2)" }, ... ]
-      #   -> https://github.com/hickory-dns/hickory-dns/blob/v0.26.1/crates/resolver/src/system_conf/unix.rs#L25
-      #   -> known issue: https://github.com/hickory-dns/hickory-dns/issues/2959
-      resolvConf = writeTextFile {
-        name = "resolv.conf";
-        text = ''
-          nameserver 127.0.0.1
-        '';
-      };
-    in
-    (lib.optionalString stdenv.hostPlatform.isLinux ''
-      export NIX_REDIRECTS="/etc/nsswitch.conf=${nsswitch}:/etc/hosts=${hosts}:/etc/resolv.conf=${resolvConf}"
-      export LD_PRELOAD="${libredirect}/lib/libredirect.so"
-    '')
-    + ''
-      export STORE=RocksDb
-    '';
-
-  checkFlags = lib.forEach (
-    [
-      # Require running mysql, postgresql daemon
-      "directory::imap::imap_directory"
-      "directory::internal::internal_directory"
-      "directory::ldap::ldap_directory"
-      "directory::sql::sql_directory"
-      "directory::oidc::oidc_directory"
-      "store::blob::blob_tests"
-      "store::lookup::lookup_tests"
-      "smtp::lookup::sql::lookup_sql"
-      # Require running ldap directory
-      "directory::directory_tests"
-      # Require running nats or redis instance
-      "cluster::broadcast::cluster_tests"
-      # flaky tests: ... panicked at tests/src/utils/jmap.rs:434:32: Missing created item 0: { "methodResponses": [ [ "x:Domain/set", { "accountId": "d333333", "notCreated": { "i0": { "type": "primaryKeyViolation", "properties": [ "name" ], "objectId": { "object": "Domain", "id": "c" } } } }, "0" ] ], "sessionState": "a22d1fca" }
-      "cluster::stress::stress_tests"
-      "imap::imap_tests"
-      "system::system_tests"
-      "telemetry::telemetry_tests"
-      # flaky test: ... panicked at tests/src/utils/jmap.rs:434:32: Missing created item 0: { "methodResponses": [ [ "error", { "type": "serverUnavailable", description": "This server is temporarily unavailable. Attempting this same operation later may succeed." }, "0" ] ], "sessionState": "a22d1fca" }
-      "jmap::jmap_tests"
-      "automation::automation_tests"
-      # thread 'webdav::webdav_tests' (4676902) panicked at tests/src/utils/webdav.rs:591:13: Expected 201 Created but got 409 Conflict
-      "webdav::webdav_tests"
-      # panicked at tests/src/smtp/inbound/mod.rs:270:18: Unexpected event: WorkerDone { queue_id: 312710620013133824, queue_name: QueueName([100, 101, 102, 97, 117, 108, 116, 0]), status: Completed }
-      "smtp::outbound::smtp::smtp_delivery"
-      # flaky test: ... panicked at tests/src/smtp/outbound/lmtp.rs:245:5: assertion `left == right` failed
-      #   left: 3
-      #   right: 4
-      "smtp::outbound::lmtp::lmtp_delivery"
-      # flaky test: ... panicked at tests/src/smtp/reporting/analyze.rs:110:5: assertion `left == right` failed
-      #   left: 0
-      #   right: 5
-      "smtp::reporting::analyze::report_analyze"
-      # flaky test: ... panicked at tests/src/smtp/queue/manager.rs:200:32: Expected rcpt b not found in [Recipient { address: "c", retry: Schedule { due: 1781399468, inner: 0 }, notify: Schedule { due: 1781399473, inner: 0 }, expires: Ttl(9), queue: QueueName([100, 101, 102, 97, 117, 108, 116, 0]), status: Scheduled, flags: 0, orcpt: None }]
-      "smtp::queue::manager::queue_due"
-      # flaky test: ... panicked at tests/src/smtp/queue/retry.rs:237:5: assertion `left == right` failed
-      #   left: [1, 2, 2]
-      #  right: [1, 2, 3]
-      "smtp::queue::retry::queue_retry"
-      # error[E0432]: unresolved import `r2d2_sqlite`
-      "backend::sqlite::pool::SqliteConnectionManager::with_init"
-      # thread 'smtp::management::queue::manage_queue' panicked at tests/src/smtp/inbound/mod.rs:45:23: No queue event received.
-      # NOTE: Test unreliable on high load systems
-      "smtp::management::queue::manage_queue"
-      # NOTE: long running test(s), needs live dependencies, likely to fail on systems under high load
-      "smtp::inbound::antispam::antispam"
-      # flaky test (darwin): ... panicked at tests/src/smtp/inbound/mod.rs:287:18:
-      # Unexpected event: Refresh
-      # (linux): Invalid address: failed to lookup address information: Temporary failure in name resolution
-      "smtp::outbound::dane::dane_verify"
-    ]
-    # ... panicked at tests/src/lib.rs:49:13: Errors: [ Build { ... , message: "Invalid address: failed to lookup address information: Temporary failure in name resolution", }, ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      "smtp::inbound::auth::auth"
-      "smtp::inbound::basic::basic_commands"
-      "smtp::inbound::data::data"
-      "smtp::inbound::dmarc::dmarc"
-      "smtp::inbound::ehlo::ehlo"
-      "smtp::inbound::limits::limits"
-      "smtp::inbound::mail::mail"
-      "smtp::inbound::milter::milter_session"
-      "smtp::inbound::milter::mta_hook_session"
-      "smtp::inbound::rcpt::rcpt"
-      "smtp::inbound::rewrite::address_rewrite"
-      "smtp::inbound::scripts::sieve_scripts"
-      "smtp::inbound::sign::sign_and_seal"
-      "smtp::inbound::throttle::throttle_inbound"
-      "smtp::inbound::vrfy::vrfy_expn"
-      "smtp::lookup::expressions::expressions"
-      "smtp::lookup::utils::strategies"
-      "smtp::management::report::manage_reports"
-      "smtp::outbound::dane::dane_test"
-      "smtp::outbound::extensions::extensions"
-      "smtp::outbound::fallback_relay::fallback_relay"
-      "smtp::outbound::ip_lookup::ip_lookup_strategy"
-      "smtp::outbound::mta_sts::mta_sts_verify"
-      "smtp::outbound::throttle::throttle_outbound"
-      "smtp::outbound::tls::starttls_optional"
-      "smtp::queue::concurrent::concurrent_queue"
-      "smtp::queue::dsn::generate_dsn"
-      "smtp::queue::virtualq::virtual_queue"
-      "smtp::reporting::dmarc::report_dmarc"
-      "smtp::reporting::scheduler::report_scheduler"
-      "smtp::reporting::tls::report_tls"
-      "store::search_tests"
-      "store::store_tests"
-      # since 0.16.10
-      "smtp::outbound::dane::dane_downgrade_on_tlsa_servfail"
-    ]
-  ) (test: "--skip=${test}");
+  # Since 0.16.27 -> 1.0.0, tests have been deleted from upstream and only accessible in a private repository [1].
+  # Therefore, removing all code related to setting up test infra to clean up module, and disable doCheck.
+  #  [1] https://stalw.art/blog/protecting-stalwart/
+  doCheck = false;
 
   postInstall = ''
     mkdir -p $out/etc/stalwart
