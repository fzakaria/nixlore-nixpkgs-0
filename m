From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python3Packages.docling-core: 2.73.0 -> 2.90.0
Date: Tue, 04 Aug 2026 09:36:25 +0000
Message-ID: <549079.patch.146b8a04f6c5@nixpkgs.nixlore.dev>
In-Reply-To: <549079@nixpkgs.nixlore.dev>
References: <549079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549079/commits/146b8a04f6c5e77a0009d321dd684add82b1cecc
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/docling-project/docling-core/compare/v2.73.0...v2.90.0

Changelog: https://github.com/docling-project/docling-core/blob/v2.90.0/CHANGELOG.md
---
 .../python-modules/docling-core/default.nix   | 24 ++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
index a5386e11148b..483088d3c772 100644
--- a/pkgs/development/python-modules/docling-core/default.nix
+++ b/pkgs/development/python-modules/docling-core/default.nix
@@ -9,12 +9,14 @@
 
   # dependencies
   defusedxml,
+  doclang,
   jsonref,
   jsonschema,
   latex2mathml,
   pandas,
   pillow,
   pydantic,
+  pydantic-settings,
   pyyaml,
   semchunk,
   tabulate,
@@ -26,20 +28,24 @@
   # tests
   gitpython,
   jsondiff,
+  opencv-python-headless,
   pytestCheckHook,
   requests,
+  saxonche,
+  universal-pathlib,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-core";
-  version = "2.73.0";
+  version = "2.90.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aK+XHZjKsmFPgRv0oDed1CdBwZags/zcALumgcfQjjY=";
+    hash = "sha256-giPdZKVwR+Gvo4hpn/hUhACMuZwCEqhZwqph+wOrqgk=";
   };
 
   build-system = [
@@ -50,16 +56,19 @@ buildPythonPackage (finalAttrs: {
   pythonRelaxDeps = [
     "defusedxml"
     "pillow"
+    "pydantic-settings"
     "typer"
   ];
   dependencies = [
     defusedxml
+    doclang
     jsonref
     jsonschema
     latex2mathml
     pandas
     pillow
     pydantic
+    pydantic-settings
     pyyaml
     semchunk
     tabulate
@@ -74,22 +83,31 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     gitpython
     jsondiff
+    # `ImageRef.from_pil` encodes PNGs with OpenCV when available, and the test
+    # reference files are generated with it: https://github.com/docling-project/docling-core/pull/562
+    opencv-python-headless
     pytestCheckHook
     requests
+    saxonche
+    universal-pathlib
   ];
 
   disabledTestPaths = [
     # attempts to download models
+    "test/test_chunk_expander.py"
     "test/test_code_chunker.py"
     "test/test_code_chunking_strategy.py"
     "test/test_hybrid_chunker.py"
     "test/test_line_chunker.py"
+
+    # Requires unpackaged dclq
+    "packages/dclq/tests/test_cli.py"
   ];
 
   meta = {
-    changelog = "https://github.com/docling-project/docling-core/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Python library to define and validate data types in Docling";
     homepage = "https://github.com/docling-project/docling-core";
+    changelog = "https://github.com/docling-project/docling-core/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
