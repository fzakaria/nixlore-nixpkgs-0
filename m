From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.aiofile: 3.8.6 -> 3.12.3
Date: Mon, 17 Aug 2026 23:15:13 +0000
Message-ID: <553746.patch.468860e0b0de@nixpkgs.nixlore.dev>
In-Reply-To: <553746@nixpkgs.nixlore.dev>
References: <553746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553746/commits/468860e0b0de9f1f91dab3d2997aae5a4bea7ebc
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mosquito/aiofile/compare/3.8.6...3.12.3

Assisted-by: OpenAI Codex (GPT-5)
---
 .../python-modules/aiofile/default.nix        | 44 ++++++++++++-------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/aiofile/default.nix b/pkgs/development/python-modules/aiofile/default.nix
index cab97b24e166..f411ba9b5842 100644
--- a/pkgs/development/python-modules/aiofile/default.nix
+++ b/pkgs/development/python-modules/aiofile/default.nix
@@ -1,33 +1,47 @@
 {
   lib,
-  aiomisc,
-  aiomisc-pytest,
-  caio,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  caio,
+
+  # tests
+  aiomisc,
+  aiomisc-pytest,
   pytestCheckHook,
-  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiofile";
-  version = "3.8.6";
+  version = "3.12.3";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "aiofile";
-    tag = version;
-    hash = "sha256-KBly/aeHHZh7mL8MJ9gmxbqS7PmR4sedtBY/2HCXt54=";
+    tag = finalAttrs.version;
+    hash = "sha256-Y79LGiPsaPxQLOCmH+MGXBcPUL+XWGje0RgYljKW11U=";
   };
 
-  build-system = [ setuptools ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        'version = "3.9.0"' \
+        'version = "${finalAttrs.version}"'
+  '';
 
-  pythonRelaxDeps = [
-    "caio"
+  build-system = [
+    hatchling
   ];
 
-  dependencies = [ caio ];
+  dependencies = [
+    caio
+  ];
 
   nativeCheckInputs = [
     aiomisc
@@ -39,6 +53,7 @@ buildPythonPackage rec {
 
   disabledTests = [
     # Tests (SystemError) fails randomly during nixpkgs-review
+    "test_async_open"
     "test_async_open_fp"
     "test_async_open_iter_chunked"
     "test_async_open_iter_chunked"
@@ -46,7 +61,6 @@ buildPythonPackage rec {
     "test_async_open_line_iter"
     "test_async_open_readline"
     "test_async_open_unicode"
-    "test_async_open"
     "test_binary_io_wrapper"
     "test_line_reader_one_line"
     "test_modes"
@@ -61,8 +75,8 @@ buildPythonPackage rec {
   meta = {
     description = "File operations with asyncio support";
     homepage = "https://github.com/mosquito/aiofile";
-    changelog = "https://github.com/aiokitchen/aiomisc/blob/master/CHANGELOG.md";
+    changelog = "https://github.com/mosquito/aiofile/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
