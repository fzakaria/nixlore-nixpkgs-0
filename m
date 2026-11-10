From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nono: 0.80.0 -> 0.81.0
Date: Tue, 10 Nov 2026 01:32:49 +0000
Message-ID: <585837.patch.c2f4d5a8edf4@nixpkgs.nixlore.dev>
In-Reply-To: <585837@nixpkgs.nixlore.dev>
References: <585837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585837/commits/c2f4d5a8edf4c111f5806df94bf4b60674986417
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/no/nono/package.nix | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
index 58409f5afff4..3521eae081da 100644
--- a/pkgs/by-name/no/nono/package.nix
+++ b/pkgs/by-name/no/nono/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nono";
-  version = "0.80.0";
+  version = "0.81.0";
 
   __darwinAllowLocalNetworking = true; # required for tests
 
@@ -24,9 +24,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nolabs-ai";
     repo = "nono";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VaHeLMUZOxPjIeBSf37vWfm9fChskJYJgD4I9pKbgyo=";
+    hash = "sha256-0difjQr5qWP82ydktjBvWIvwqt4ndNuxj3WkWQj1Y+k=";
   };
-  cargoHash = "sha256-c8PL9lA0Jocse+rir5kTt5I6yGq5z7XN0pcWPrk2DGE=";
+  cargoHash = "sha256-GNcVJFAjZKPk0T14g0gL7FVj+HVAkjB4oTYf1naRRTk=";
 
   nativeBuildInputs = [
     pkg-config
@@ -105,6 +105,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "bypass_protection_glob_requires_paired_allow"
       "read_glob_grants_read_not_write"
 
+      # namespace_isolation_run
+      # need /bin/cat
+      "isolated_network_namespace_has_only_loopback"
+      "isolated_workload_holds_no_capabilities"
+
       # symlink_hop_run_linux
       # need /bin/cat
       "multi_hop_symlinked_leaf_resolves_through_symlinked_directory"
@@ -114,6 +119,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "outer_exec_gate_does_not_break_same_fs_rename_from_child_dir"
       # needs /usr/bin/env
       "outer_exec_gate_rejects_an_env_shebang_target_writable_by_outer_caps"
+      # needs /bin/true
+      "outer_exec_gate_includes_wrapper_target_after_env_assignment"
 
       # tool_sandbox::policy::intercept_tests
       # needs /usr/bin/touch
@@ -123,6 +130,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       # needs /usr/bin/touch
       "open_url_in_browser_skips_trojan_in_writable_path_dir"
 
+      # migration
+      # the build's stdout is a pty, so `colored` emits ANSI codes the
+      # assertion does not expect
+      "migration::tests::install_prompt_omits_legacy_first_time_guidance"
+
       # wiring
       # cannot set the setuid bit in the build sandbox
       "write_file_atomic_strips_setuid_bit"
@@ -138,6 +150,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "server::tests::test_route_diagnostics_summarises_each_route"
       "tls_intercept::bundle::tests::bundle_contains_ephemeral_and_system_roots"
       "tls_intercept::bundle::tests::bundle_file_has_restrictive_permissions"
+      "server::tests::aws_intercept_falls_back_to_http1_and_signs_request"
       # fail due to credential capture not configured
       "proxy_runtime::tests::capture_helper_with_interaction_stdin_true_inherits_terminal_stdin"
       "proxy_runtime::tests::capture_helper_with_stdio_true_receives_null_not_terminal_stdin"
@@ -150,6 +163,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "proxy_runtime::tests::proxy_credential_capture_backend_runs_provider_protocol"
       # needs /usr/bin/touch
       "proxy_runtime::tests::load_command_credential_source_skips_trojan_in_writable_path_dir"
+      # needs /bin/sleep
+      "proxy_runtime::tests::proxy_credential_capture_timeout_collects_and_unregisters_helper"
+      "proxy_runtime::tests::supervisor_credential_source_timeout_collects_and_unregisters_helper"
       # panic
       "server::tests::reactive_proxy_auth_retry_answered_after_407"
       "server::tests::test_oauth_capture_routes_activate_intercept"
