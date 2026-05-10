From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.xgrammar: 0.1.33 -> 0.2.0
Date: Sun, 10 May 2026 00:22:04 +0000
Message-ID: <518530.patch.23146f4ab9f4@nixpkgs.nixlore.dev>
In-Reply-To: <518530@nixpkgs.nixlore.dev>
References: <518530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518530/commits/23146f4ab9f411f72ac52aa0eb2920d5cb3cd672
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mlc-ai/xgrammar/compare/v0.1.33...v0.2.0

Changelog: https://github.com/mlc-ai/xgrammar/releases/tag/v0.2.0
---
 pkgs/development/python-modules/xgrammar/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
index c71266467f1c..b70231b96d06 100644
--- a/pkgs/development/python-modules/xgrammar/default.nix
+++ b/pkgs/development/python-modules/xgrammar/default.nix
@@ -11,6 +11,7 @@
   scikit-build-core,
 
   # dependencies
+  apache-tvm-ffi,
   mlx-lm,
   numpy,
   pydantic,
@@ -27,7 +28,7 @@
 
 buildPythonPackage rec {
   pname = "xgrammar";
-  version = "0.1.33";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +36,7 @@ buildPythonPackage rec {
     repo = "xgrammar";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-mliAmFBY3eLnUP+2HCRGX36KPUjaxn0Eb+2aKyDwdaM=";
+    hash = "sha256-jjJfhUi+pCKT2TvDRIPT92cuFo5xBvCDKBsOfg5mnwQ=";
   };
 
   build-system = [
@@ -47,6 +48,7 @@ buildPythonPackage rec {
   dontUseCmakeConfigure = true;
 
   dependencies = [
+    apache-tvm-ffi
     numpy
     pydantic
     torch
@@ -82,6 +84,7 @@ buildPythonPackage rec {
     "test_grammar_matcher_json_schema"
     "test_grammar_matcher_tag_dispatch"
     "test_regex_converter"
+    "test_serialize_compiled_grammar"
     "test_serialize_compiled_grammar_with_hf_tokenizer"
     "test_tokenizer_info"
 
@@ -95,7 +98,7 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Requires internet access
     "tests/python/test_structural_tag_converter.py"
-    "tests/python/test_structural_tag_for_model.py"
+    "tests/python/test_builtin_structural_tag_alignment.py"
   ];
 
   pythonImportsCheck = [ "xgrammar" ];
