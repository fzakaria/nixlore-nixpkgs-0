From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyhanko: 0.31.0 -> 0.32.0
Date: Tue, 25 Nov 2025 11:26:14 +0000
Message-ID: <464901.patch.24dc7c33dd0a@nixpkgs.nixlore.dev>
In-Reply-To: <464901@nixpkgs.nixlore.dev>
References: <464901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464901/commits/24dc7c33dd0a78d7e78f8086e597dc5909f1a2ed
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests/cli_tests doesn't exist anymore, the other tests no longer need to
be manually disabled.
---
 .../python-modules/pyhanko/default.nix        | 23 +++++++++++--------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyhanko/default.nix b/pkgs/development/python-modules/pyhanko/default.nix
index 9e7aaadbfe34..0507ad600759 100644
--- a/pkgs/development/python-modules/pyhanko/default.nix
+++ b/pkgs/development/python-modules/pyhanko/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage rec {
   pname = "pyhanko";
-  version = "0.31.0";
+  version = "0.32.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MatthiasValvekens";
     repo = "pyHanko";
     tag = "v${version}";
-    hash = "sha256-ZDHAcI2yoiVifYt05V85lz8mJmoyi10g4XoLQ+LhLHE=";
+    hash = "sha256-UyJ9odchy63CcCkJVtBgraRQuD2fxqCciwLuhN4+8aw=";
   };
 
   sourceRoot = "${src.name}/pkgs/pyhanko";
@@ -104,10 +104,6 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # ModuleNotFoundError: No module named 'csc_dummy'
     "tests/test_csc.py"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # OSError: One or more parameters passed to a function were not valid.
-    "tests/cli_tests"
   ];
 
   disabledTests = [
@@ -134,10 +130,6 @@ buildPythonPackage rec {
     "test_ocsp_embed"
     "test_ts_fetch_aiohttp"
     "test_ts_fetch_requests"
-
-    # https://github.com/MatthiasValvekens/pyHanko/pull/595
-    "test_simple_text_stamp_on_page_with_leaky_graphics_state"
-    "test_simple_text_stamp_on_page_with_leaky_graphics_state_without_coord_correction"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # OSError: One or more parameters passed to a function were not valid.
@@ -147,6 +139,17 @@ buildPythonPackage rec {
     "test_diff_analysis_update_indirect_extensions_not_all_path"
     "test_no_certificates"
     "test_ocsp_without_nextupdate_embed"
+    "test_dangerous_xml_metadata_manipulation"
+    "test_pades_dss_content"
+
+    # PermissionError: [Errno 1] Operation not permitted
+    "test_bootstrap_signers"
+    "test_bootstrap_signers_with_populated_cache"
+    "test_bootstrap_signers_request_retry"
+    "test_bootstrap_signers_request_fail"
+    "test_bootstrap_signers_request_outage"
+    "test_parse_services_from_real_tl_via_lotl"
+    "test_parse_services_from_real_tl_via_selective_lotl"
   ];
 
   pythonImportsCheck = [ "pyhanko" ];
