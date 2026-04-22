From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stalwart: 0.15.5 -> 0.16.0
Date: Wed, 22 Apr 2026 11:09:13 +0000
Message-ID: <512341.patch.22ef52fdc90b@nixpkgs.nixlore.dev>
In-Reply-To: <512341@nixpkgs.nixlore.dev>
References: <512341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512341/commits/22ef52fdc90b2ee4b786c5e2a74bc7a14603d58e
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-fix-missing-Duration-import.patch    | 45 +++++++++++++++++++
 pkgs/by-name/st/stalwart/package.nix          | 42 +++++++++++++++--
 2 files changed, 84 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/st/stalwart/0001-fix-missing-Duration-import.patch

diff --git a/pkgs/by-name/st/stalwart/0001-fix-missing-Duration-import.patch b/pkgs/by-name/st/stalwart/0001-fix-missing-Duration-import.patch
new file mode 100644
index 000000000000..a5f9e38fb1c0
--- /dev/null
+++ b/pkgs/by-name/st/stalwart/0001-fix-missing-Duration-import.patch
@@ -0,0 +1,45 @@
+--- a/crates/jmap/src/registry/get.rs	2026-04-22 14:58:54.693000885 +0200
++++ b/crates/jmap/src/registry/get.rs	2026-04-22 14:59:12.035883748 +0200
+@@ -347,6 +347,10 @@
+                 .await
+                 .map(|get| get.into_response()),
+             // SPDX-SnippetEnd
++            #[cfg(not(feature = "enterprise"))]
++            ObjectType::ArchivedItem | ObjectType::Metric | ObjectType::Trace => {
++                Ok(get.not_found_any().into_response())
++            }
+             ObjectType::SpamTrainingSample => {
+                 spam_sample_get(get).await.map(|get| get.into_response())
+             }
+--- a/crates/jmap/src/registry/set.rs	2026-04-22 14:58:54.698000851 +0200
++++ b/crates/jmap/src/registry/set.rs	2026-04-22 14:59:21.124822404 +0200
+@@ -681,6 +681,13 @@
+                 .await
+                 .map(|set| set.into_response()),
+             // SPDX-SnippetEnd
++            #[cfg(not(feature = "enterprise"))]
++            ObjectType::ArchivedItem => {
++                set.fail_all_create("Enterprise feature not available");
++                set.fail_all_update("Enterprise feature not available");
++                set.fail_all_destroy("Enterprise feature not available");
++                Ok(set.into_response())
++            }
+             ObjectType::SpamTrainingSample => {
+                 spam_sample_set(set).await.map(|set| set.into_response())
+             }
+--- a/crates/services/src/task_manager/scheduler.rs	2026-04-22 14:58:54.703000817 +0200
++++ b/crates/services/src/task_manager/scheduler.rs	2026-04-22 14:59:03.492941435 +0200
+@@ -4,12 +4,10 @@
+  * SPDX-License-Identifier: AGPL-3.0-only OR LicenseRef-SEL
+  */
+
+-#[cfg(feature = "enterprise")]
+-use std::time::Duration;
+ use std::{
+     collections::BinaryHeap,
+     sync::Arc,
+-    time::{Instant, SystemTime},
++    time::{Duration, Instant, SystemTime},
+ };
+
+ use common::{
diff --git a/pkgs/by-name/st/stalwart/package.nix b/pkgs/by-name/st/stalwart/package.nix
index c33ab8c066f3..cb849644906b 100644
--- a/pkgs/by-name/st/stalwart/package.nix
+++ b/pkgs/by-name/st/stalwart/package.nix
@@ -21,16 +21,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "0.15.5";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T7ft+GQLLPWgVFoo3m3pLDwgXRwa5idRFlhKjDLkQaw=";
+    hash = "sha256-ZGqm3mL7rgI83iK18J0W4TPcgsvPSKrOEgd1ydhcr1k=";
   };
 
-  cargoHash = "sha256-WneUROKV+uLX1d5TIOanO0jhHLsHHpFcXKUB6zdbSzA=";
+  cargoHash = "sha256-7qwZvWrrq5rSMkwu5x2l4FZoKnfd8mD1nosMsTg0+Bs=";
+
+  patches = [
+    ./0001-fix-missing-Duration-import.patch
+  ];
 
   depsBuildBuild = [
     pkg-config
@@ -173,6 +177,38 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # thread 'store::search_tests' (912386) panicked at tests/src/store/mod.rs:116:10:
     # Missing store type. Try running `STORE=<store_type> cargo test`: NotPresent
     "store::search_tests"
+    # Missing or invalid store type. Try running `STORE=<store_type> cargo test`: NotPresent
+    "automation::automation_tests"
+    "cluster::broadcast::cluster_tests"
+    "cluster::stress::stress_tests"
+    "directory::directory_tests"
+    "smtp::inbound::basic::basic_commands"
+    "smtp::inbound::ehlo::ehlo"
+    "smtp::inbound::limits::limits"
+    "smtp::inbound::mail::mail"
+    "smtp::inbound::milter::milter_session"
+    "smtp::inbound::milter::mta_hook_session"
+    "smtp::inbound::rcpt::rcpt"
+    "smtp::inbound::rewrite::address_rewrite"
+    "smtp::inbound::sign::sign_and_seal"
+    "smtp::inbound::throttle::throttle_inbound"
+    "smtp::lookup::expressions::expressions"
+    "smtp::lookup::utils::strategies"
+    "smtp::management::report::manage_reports"
+    "smtp::outbound::dane::dane_test"
+    "smtp::outbound::dane::dane_verify"
+    "smtp::outbound::fallback_relay::fallback_relay"
+    "smtp::outbound::ip_lookup::ip_lookup_strategy"
+    "smtp::outbound::mta_sts::mta_sts_verify"
+    "smtp::outbound::throttle::throttle_outbound"
+    "smtp::outbound::tls::starttls_optional"
+    "smtp::queue::dsn::generate_dsn"
+    "smtp::queue::manager::queue_due"
+    "smtp::reporting::dmarc::report_dmarc"
+    "smtp::reporting::scheduler::report_scheduler"
+    "smtp::reporting::tls::report_tls"
+    "system::system_tests"
+    "telemetry::telemetry_tests"
   ] (test: "--skip=${test}");
 
   doCheck = !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
