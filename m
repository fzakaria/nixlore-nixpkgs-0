From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.trafilatura: 2.0.0 -> 2.1.0
Date: Fri, 14 Aug 2026 13:04:22 +0000
Message-ID: <552645.patch.0f377af78607@nixpkgs.nixlore.dev>
In-Reply-To: <552645@nixpkgs.nixlore.dev>
References: <552645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552645/commits/0f377af786076383b9752f7bf6365fb1eb50ce46
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adbar/trafilatura/compare/v2.0.0...v2.1.0

Changelog: https://github.com/adbar/trafilatura/blob/v2.1.0/HISTORY.md
(cherry picked from commit 7a45c363d5e5007dc09ae6071957e6c59c433f16)
---
 .../python-modules/trafilatura/default.nix    | 42 ++++++++-----------
 1 file changed, 18 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/trafilatura/default.nix b/pkgs/development/python-modules/trafilatura/default.nix
index d730a54ab051..aeeb4332b0fd 100644
--- a/pkgs/development/python-modules/trafilatura/default.nix
+++ b/pkgs/development/python-modules/trafilatura/default.nix
@@ -19,27 +19,34 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "trafilatura";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "adbar";
     repo = "trafilatura";
-    tag = "v${version}";
-    hash = "sha256-Cf1W3JEGSMkVmRZVTXYsXzZK/Nt/aDG890Sf0/0OZAA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hSeJH+8JX8QC3zHMZ3+M2H0C3xI+BCvLnSo/Ih1wUQw=";
   };
 
-  postPatch = ''
+  postPatch =
     # nixify path to the trafilatura binary in the test suite
-    substituteInPlace tests/cli_tests.py \
-      --replace-fail 'trafilatura_bin = "trafilatura"' \
-                     'trafilatura_bin = "${placeholder "out"}/bin/trafilatura"'
-  '';
+    ''
+      substituteInPlace tests/cli_tests.py \
+        --replace-fail \
+          'trafilatura_bin = "trafilatura"' \
+          'trafilatura_bin = "${placeholder "out"}/bin/trafilatura"'
+    '';
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "htmldate"
+    "lxml"
+  ];
   dependencies = [
     certifi
     charset-normalizer
@@ -53,15 +60,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   disabledTests = [
-    # TypeError: argument of type 'NoneType' is not iterable
-    # https://github.com/adbar/trafilatura/issues/805
-    "test_external"
-    "test_extract"
-
-    # AttributeError: 'NoneType' object has no attribute 'find'
-    # https://github.com/adbar/trafilatura/issues/805
-    "test_table_processing"
-
     # Disable tests that require an internet connection
     "test_cli_pipeline"
     "test_crawl_page"
@@ -75,10 +73,6 @@ buildPythonPackage rec {
     "test_queue"
     "test_redirection"
     "test_whole"
-
-    # AssertionError: assert ['deflate', 'gzip', 'zstd'] == ['deflate', 'gzip']
-    # https://github.com/adbar/trafilatura/issues/823
-    "test_config"
   ];
 
   pythonImportsCheck = [ "trafilatura" ];
@@ -86,10 +80,10 @@ buildPythonPackage rec {
   meta = {
     description = "Python package and command-line tool designed to gather text on the Web";
     homepage = "https://trafilatura.readthedocs.io";
-    changelog = "https://github.com/adbar/trafilatura/blob/v${version}/HISTORY.md";
+    changelog = "https://github.com/adbar/trafilatura/blob/${finalAttrs.src.tag}/HISTORY.md";
     downloadPage = "https://github.com/adbar/trafilatura";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jokatzke ];
     mainProgram = "trafilatura";
   };
-}
+})
