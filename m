From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.docling-core: 2.90.0 -> 2.105.0
Date: Tue, 27 Oct 2026 01:06:29 +0000
Message-ID: <579475.patch.f43320ba0999@nixpkgs.nixlore.dev>
In-Reply-To: <579475@nixpkgs.nixlore.dev>
References: <579475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579475/commits/f43320ba0999fc8555bb093d7ed67b5a7058663b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/docling-core/default.nix   | 21 +++++++++++--------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
index 483088d3c772..ff3e789c7cc9 100644
--- a/pkgs/development/python-modules/docling-core/default.nix
+++ b/pkgs/development/python-modules/docling-core/default.nix
@@ -18,6 +18,7 @@
   pydantic,
   pydantic-settings,
   pyyaml,
+  requests,
   semchunk,
   tabulate,
   transformers,
@@ -30,14 +31,13 @@
   jsondiff,
   opencv-python-headless,
   pytestCheckHook,
-  requests,
   saxonche,
   universal-pathlib,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-core";
-  version = "2.90.0";
+  version = "2.105.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     owner = "docling-project";
     repo = "docling-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-giPdZKVwR+Gvo4hpn/hUhACMuZwCEqhZwqph+wOrqgk=";
+    hash = "sha256-1e98ahll1NI6tklVmglTtbKzEFNQNqkniG5NhlcQ3d8=";
   };
 
   build-system = [
@@ -70,6 +70,7 @@ buildPythonPackage (finalAttrs: {
     pydantic
     pydantic-settings
     pyyaml
+    requests
     semchunk
     tabulate
     transformers
@@ -87,23 +88,25 @@ buildPythonPackage (finalAttrs: {
     # reference files are generated with it: https://github.com/docling-project/docling-core/pull/562
     opencv-python-headless
     pytestCheckHook
-    requests
     saxonche
     universal-pathlib
   ];
 
   disabledTestPaths = [
     # attempts to download models
-    "test/test_chunk_expander.py"
-    "test/test_code_chunker.py"
-    "test/test_code_chunking_strategy.py"
-    "test/test_hybrid_chunker.py"
-    "test/test_line_chunker.py"
+    "tests/test_chunk_expander.py"
+    "tests/test_code_chunker.py"
+    "tests/test_code_chunking_strategy.py"
+    "tests/test_hybrid_chunker.py"
+    "tests/test_line_chunker.py"
 
     # Requires unpackaged dclq
     "packages/dclq/tests/test_cli.py"
   ];
 
+  # test_connect_time_validation_connects_to_validated_address binds a local socket
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Python library to define and validate data types in Docling";
     homepage = "https://github.com/docling-project/docling-core";
