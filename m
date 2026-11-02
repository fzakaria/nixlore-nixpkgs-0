From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.kernels: cleanup
Date: Mon, 02 Nov 2026 07:54:26 +0000
Message-ID: <582127.patch.27a25354be7c@nixpkgs.nixlore.dev>
In-Reply-To: <582127@nixpkgs.nixlore.dev>
References: <582127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582127/commits/27a25354be7cf7feba3e0508c5148f7e7cc93d38
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kernels/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/kernels/default.nix b/pkgs/development/python-modules/kernels/default.nix
index 4c43deaf8157..d361b502d8d2 100644
--- a/pkgs/development/python-modules/kernels/default.nix
+++ b/pkgs/development/python-modules/kernels/default.nix
@@ -12,6 +12,7 @@
   tomlkit,
 
   # tests
+  addBinToPathHook,
   apache-tvm-ffi,
   mktestdocs,
   pytest-benchmark,
@@ -24,7 +25,6 @@ buildPythonPackage (finalAttrs: {
   pname = "kernels";
   version = "0.17.2";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
@@ -51,7 +51,7 @@ buildPythonPackage (finalAttrs: {
     CARGO_TARGET_DIR = "./target";
   };
 
-  build-system = [
+  nativeBuildInputs = [
     rustPlatform.cargoSetupHook
     rustPlatform.maturinBuildHook
   ];
@@ -67,6 +67,8 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "kernels" ];
 
   nativeCheckInputs = [
+    # test_cli_cache calls the `kernels` executable
+    addBinToPathHook
     apache-tvm-ffi
     mktestdocs
     pytest-benchmark
@@ -75,11 +77,6 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  # test_cli_cache calls the `kernels` executable
-  preCheck = ''
-    export PATH="$out/bin:$PATH"
-  '';
-
   disabledTestPaths = [
     # Require internet access
     "tests/test_basic.py::test_version"
