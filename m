From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/61] rocmPackages_10.hipsolver: init at 10.1
Date: Tue, 27 Oct 2026 04:26:46 +0000
Message-ID: <579524.patch.2d6431e10520@nixpkgs.nixlore.dev>
In-Reply-To: <579524@nixpkgs.nixlore.dev>
References: <579524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579524/commits/2d6431e1052059746a3d99416689f73289a620dd
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.hipsolver copy from the previous commit to ROCm
10.1 and add it to the rocmPackages_10 scope.

From "rocmPackages.{hipsolver,rocsolver}: link openblas-backed LAPACK":

ROCm 10 hipSOLVER/rocSOLVER link a CPU-side BLAS/LAPACK. Upstream
defaults to git-clone+build a static OpenBLAS at configure (blocked in
the sandbox), so set HIPSOLVER_INTERNAL_LAPACK_BUILD=OFF and provide the
openblas-backed 'blas'/'lapack' wrappers (LP64). Deliberately NOT
lapack-reference: its libblas.so.3 carries ILP64 (_64_) symbols that
collide with numpy's openblas in one process (e.g. 'import torch' ->
undefined symbol cherk_64_). Discover LAPACK in CMake MODULE mode, since
the openblas wrappers ship no LAPACKConfig.cmake.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/default.nix  |  2 ++
 .../rocm-modules/10/hipsolver/default.nix     | 20 ++++++++++++-------
 2 files changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 636d8fd1935d..440c12459bac 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -142,6 +142,8 @@ let
 
       rocsolver = self.callPackage ./rocsolver { };
 
+      hipsolver = self.callPackage ./hipsolver { };
+
       hipblas-common = self.callPackage ./hipblas-common { };
 
       hipblas = self.callPackage ./hipblas { };
diff --git a/pkgs/development/rocm-modules/10/hipsolver/default.nix b/pkgs/development/rocm-modules/10/hipsolver/default.nix
index c0f548bf7d1e..cfc00ed7b406 100644
--- a/pkgs/development/rocm-modules/10/hipsolver/default.nix
+++ b/pkgs/development/rocm-modules/10/hipsolver/default.nix
@@ -12,7 +12,8 @@
   rocsparse,
   suitesparse,
   gtest,
-  lapack-reference,
+  blas,
+  lapack,
   buildTests ? false,
   buildBenchmarks ? false,
   buildSamples ? false,
@@ -21,7 +22,7 @@
 # Can also use cuSOLVER
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipsolver";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -39,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hipsolver"
       "shared"
     ];
-    hash = "sha256-ts5wuXHoBFZ1WMAk8Ir5cucP75G0SMOWmn3FEH04ZEQ=";
+    hash = "sha256-Djncqth/JEH1ko0iVvx3WdvK2UeK/Ywuwca9y4q2Xvg=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipsolver";
 
@@ -60,12 +61,13 @@ stdenv.mkDerivation (finalAttrs: {
     rocsolver
     rocsparse
     suitesparse
+    # CPU LAPACK for geev. Not lapack-reference: its ILP64 libblas.so.3 breaks
+    # `import torch` ("undefined symbol: cherk_64_").
+    blas
+    lapack
   ]
   ++ lib.optionals buildTests [
     gtest
-  ]
-  ++ lib.optionals (buildTests || buildBenchmarks) [
-    lapack-reference
   ];
 
   cmakeFlags = [
@@ -76,6 +78,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
     "-DBUILD_WITH_SPARSE=OFF" # FIXME: broken - can't find suitesparse/cholmod, looks fixed in master
+    # Don't clone and build OpenBLAS at configure time.
+    "-DHIPSOLVER_INTERNAL_LAPACK_BUILD=OFF"
+    # The openblas-backed wrappers ship no LAPACKConfig.cmake.
+    "-DHIPSOLVER_FIND_PACKAGE_LAPACK_CONFIG=OFF"
   ]
   ++ lib.optionals buildTests [
     "-DBUILD_CLIENTS_TESTS=ON"
