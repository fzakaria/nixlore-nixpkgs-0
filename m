From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.credsweeper: 1.16.0 -> 1.17.4
Date: Wed, 12 Aug 2026 12:12:10 +0000
Message-ID: <551863.patch.7c28ade9ce88@nixpkgs.nixlore.dev>
In-Reply-To: <551863@nixpkgs.nixlore.dev>
References: <551863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551863/commits/7c28ade9ce88bce642bc511e35878c875601817f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Samsung/CredSweeper/compare/v1.16.0...v1.17.4

Changelog: https://github.com/Samsung/CredSweeper/releases/tag/v1.17.4
---
 .../python-modules/credsweeper/default.nix    | 53 +++++++++++++++----
 1 file changed, 42 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/credsweeper/default.nix b/pkgs/development/python-modules/credsweeper/default.nix
index df3793d3da01..801ab22a0187 100644
--- a/pkgs/development/python-modules/credsweeper/default.nix
+++ b/pkgs/development/python-modules/credsweeper/default.nix
@@ -1,18 +1,23 @@
 {
   lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+
+  # dependencies
   base58,
   beautifulsoup4,
-  buildPythonPackage,
+  bech32,
+  brotli,
   colorama,
   cryptography,
-  deepdiff,
-  fetchFromGitHub,
   gitpython,
-  hatchling,
   humanfriendly,
-  hypothesis,
   lxml,
-  nix-update-script,
   numpy,
   odfpy,
   onnxruntime,
@@ -21,7 +26,7 @@
   pdfminer-six,
   pybase62,
   pyjks,
-  pytestCheckHook,
+  pysquashfsimage,
   python-dateutil,
   python-docx,
   python-pptx,
@@ -31,11 +36,20 @@
   striprtf,
   whatthepatch,
   xlrd,
+  # < python 3.14 only:
+  zstandard,
+
+  # tests
+  deepdiff,
+  hypothesis,
+  psutil,
+  pytestCheckHook,
+  versionCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "credsweeper";
-  version = "1.16.0";
+  version = "1.17.4";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -44,7 +58,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Samsung";
     repo = "CredSweeper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DiIT7DzH6ut/Ax2qgga5vKjeXocROGbHdARLWJijejY=";
+    hash = "sha256-JsKwmzC9kMF3dkYVFrLDxYsxOc5X13pFN9aealZEgqY=";
   };
 
   build-system = [ hatchling ];
@@ -52,6 +66,8 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     base58
     beautifulsoup4
+    bech32
+    brotli
     colorama
     cryptography
     gitpython
@@ -65,6 +81,7 @@ buildPythonPackage (finalAttrs: {
     pdfminer-six
     pybase62
     pyjks
+    pysquashfsimage
     python-dateutil
     python-docx
     python-pptx
@@ -74,12 +91,17 @@ buildPythonPackage (finalAttrs: {
     striprtf
     whatthepatch
     xlrd
+  ]
+  ++ lib.optionals (pythonOlder "3.14") [
+    zstandard
   ];
 
   nativeCheckInputs = [
     deepdiff
     hypothesis
+    psutil
     pytestCheckHook
+    versionCheckHook
   ];
 
   pythonImportsCheck = [ "credsweeper" ];
@@ -92,10 +114,19 @@ buildPythonPackage (finalAttrs: {
     "test_match_n"
     "test_multi_jobs_p"
     "test_rules_ml_p"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    # aarch64-linux fails cpuinfo test, because /sys/devices/system/cpu/ does not exist in the sandbox:
+    # RuntimeError: Failed to initialize cpuinfo!
+    "test_external_ml_n"
+    "test_external_ml_p"
+    "test_import_config_n"
+    "test_import_config_p"
+    "test_it_works_n"
+    "test_log_n"
+    "test_log_p"
   ];
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Tool to detect credentials in any directories or files";
     homepage = "https://github.com/Samsung/CredSweeper";
