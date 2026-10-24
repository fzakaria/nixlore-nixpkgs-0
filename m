From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dnsight: rework tests
Date: Sat, 24 Oct 2026 17:21:07 +0000
Message-ID: <578394.patch.ea95a11116cb@nixpkgs.nixlore.dev>
In-Reply-To: <578394@nixpkgs.nixlore.dev>
References: <578394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578394/commits/ea95a11116cbf8fc0e24e769e80988a902ca60f2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dnsight/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/dnsight/default.nix b/pkgs/development/python-modules/dnsight/default.nix
index 0dbaa3de94b5..ec8d0654a963 100644
--- a/pkgs/development/python-modules/dnsight/default.nix
+++ b/pkgs/development/python-modules/dnsight/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  click,
   cryptography,
   dnspython,
   fetchFromGitHub,
@@ -54,6 +55,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    click
     hypothesis
     pytest-asyncio
     pytest-cov-stub
@@ -84,6 +86,16 @@ buildPythonPackage (finalAttrs: {
     "test_run_check_sync_dmarc"
     "test_run_check_sync_programmatic_config_no_file"
     "test_run_check_sync_yaml_plus_overlay_merge"
+    # CLI tests
+    "test_caa_overlay_and_generate"
+    "test_dmarc_check_with_overlay_and_generate_subcommand"
+    "test_headers_check_overlay_and_generate_hsts_csp"
+    "test_headers_generate_csp_invalid_json_exits_3"
+    "test_main_writes_cli_index"
+    "test_make_check_typer_dispatches_named_subcommand_before_variadic_domains"
+    "test_mx_generate_invalid_rows_exits_3"
+    "test_mx_overlay_and_generate"
+    "test_spf_overlay_flatten_and_generate"
   ];
 
   meta = {
