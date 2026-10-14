From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tabularis: 0.22.0 -> 0.28.0
Date: Wed, 14 Oct 2026 23:50:08 +0000
Message-ID: <574195.patch.b67ec07c334c@nixpkgs.nixlore.dev>
In-Reply-To: <574195@nixpkgs.nixlore.dev>
References: <574195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574195/commits/b67ec07c334c8377a8f58a2c6718997aef8e6531
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabularis/package.nix | 29 +++++++++++++++++++++------
 1 file changed, 23 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ta/tabularis/package.nix b/pkgs/by-name/ta/tabularis/package.nix
index 00e919188386..a5e48800bc5d 100644
--- a/pkgs/by-name/ta/tabularis/package.nix
+++ b/pkgs/by-name/ta/tabularis/package.nix
@@ -19,26 +19,26 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tabularis";
-  version = "0.22.0";
+  version = "0.28.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "TabularisDB";
     repo = "tabularis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RXkyhgicrUCuQ0Ei4mnBwPwSAEtmWA35kVn9oGQEYX0=";
+    hash = "sha256-BOfkHOg9nb4ZlGeni838Ymd1mAW/EWROQgtvQN1vhtE=";
   };
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-z3dMc9mnBfyjsSVWh/7nQWmogndl/bfrbvuz7X0JIMM=";
+  cargoHash = "sha256-JQcIE4ihVELB5rSg6LWEGi5+a5SgNoLVAeCQJEVKhCg=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 3;
-    hash = "sha256-pvocyG5wDCqpokUcYp3yoiOMK+Cbg2xKlYj0W1CtPME=";
+    hash = "sha256-KG5r3fCTxsblyCF3bgzZcgqlhAfIpGSiYLaKWTpwTvA=";
   };
 
   postPatch = ''
@@ -64,12 +64,29 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  checkFlags = [
-    "--skip=pool_manager_tests::postgres_tls_connector_tests::test_tls_connector_verify_full"
+  # Fails in sandbox
+  checkFlags = map (x: "--skip=${x}") [
+    "plugins::compat::tests::json_suffix_url_takes_legacy_path"
+    "plugins::connection_metadata::tests::concurrent_discovery_is_shared_and_reconnect_refreshes"
+    "plugins::connection_metadata::tests::only_remote_method_not_found_falls_back"
+    "plugins::connection_metadata::tests::rpc_snapshots_isolate_types_dialect_and_sql_fallbacks"
+    "plugins::connection_metadata::tests::static_plugin_receives_no_discovery_rpc"
+    "plugins::driver::startup_tests::registering_an_unresponsive_plugin_does_not_wait_for_handshake"
+    "pool_manager_tests::postgres_tls_connector_tests::test_tls_connector_accepts_every_produced_ssl_mode"
+    "pool_manager_tests::postgres_tls_connector_tests::test_tls_connector_verify_full"
+    "ssm_tunnel::tests::extend_path_tests::an_empty_inherited_path_still_gains_the_well_known_directories"
+    "ssm_tunnel::tests::extend_path_tests::appends_well_known_directories_after_the_inherited_ones"
+    "theme_packages::tests::author_journeys::author_generated_archives_use_read_only_discovery_and_exact_tracked_registry_updates"
+    "theme_packages::tests::transport::cancellation_during_redirected_download_has_no_commit_or_profile_write"
+    "theme_packages::tests::transport::integrity_and_download_limits_leave_the_previous_installation_unchanged"
+    "theme_packages::tests::transport::latest_and_explicit_updates_follow_one_tracked_redirect_and_preserve_preferences"
+    "theme_packages::tests::transport_edges::latest_archive_version_drift_preserves_the_previous_package"
   ];
 
   env.OPENSSL_NO_VENDOR = 1;
 
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
