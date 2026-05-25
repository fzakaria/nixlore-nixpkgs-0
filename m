From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faiss: 1.14.1 -> 1.14.2
Date: Mon, 25 May 2026 18:13:51 +0000
Message-ID: <524120.patch.6dd5a5d1bc84@nixpkgs.nixlore.dev>
In-Reply-To: <524120@nixpkgs.nixlore.dev>
References: <524120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524120/commits/6dd5a5d1bc84e365d79bcef174d7f8610434b65d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebookresearch/faiss/compare/v1.14.1...v1.14.2

Changelog: https://github.com/facebookresearch/faiss/blob/v1.14.2/CHANGELOG.md
---
 pkgs/by-name/fa/faiss/package.nix                 | 11 +++++++----
 pkgs/development/python-modules/faiss/default.nix |  1 +
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
index 962d35ab0792..b4b74a815cfc 100644
--- a/pkgs/by-name/fa/faiss/package.nix
+++ b/pkgs/by-name/fa/faiss/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   capiSupport ? true,
   cmake,
+  swig,
   cudaPackages ? { },
   cudaSupport ? config.cudaSupport,
   pythonSupport ? true,
@@ -12,7 +13,6 @@
   sharedLibrarySupport ? false,
   llvmPackages,
   blas,
-  swig,
   autoAddDriverRunpath,
   optLevel ?
     let
@@ -42,7 +42,10 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "faiss";
-  version = "1.14.1";
+  version = "1.14.2";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   outputs = [ "out" ] ++ lib.optionals pythonSupport [ "dist" ];
 
@@ -50,11 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookresearch";
     repo = "faiss";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-p1YncYUUxld9iwFXXZ+lTxYgku8l+/K6dbxZx2EcJ6k=";
+    hash = "sha256-g8URLqh7VXlb5vvpkiUUfE6cgtkMwYNGzs26iUtg28A=";
   };
 
   nativeBuildInputs = [
     cmake
+    swig
   ]
   ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
@@ -68,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     blas
-    swig
   ]
   ++ lib.optionals pythonSupport [ python3Packages.numpy ]
   ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ]
diff --git a/pkgs/development/python-modules/faiss/default.nix b/pkgs/development/python-modules/faiss/default.nix
index 76bb135148f8..bf0f5dcdad32 100644
--- a/pkgs/development/python-modules/faiss/default.nix
+++ b/pkgs/development/python-modules/faiss/default.nix
@@ -12,6 +12,7 @@
 buildPythonPackage {
   inherit (faiss-build) pname version;
   pyproject = true;
+  __structuredAttrs = true;
 
   src = "${lib.getOutput "dist" faiss-build}";
 
