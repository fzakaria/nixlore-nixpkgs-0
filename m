From: "randomizedcoder" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/67] rocmPackages_10.rocsolver: init at 10.1
Date: Tue, 27 Oct 2026 04:26:51 +0000
Message-ID: <579526.patch.e8e97e2b978f@nixpkgs.nixlore.dev>
In-Reply-To: <579526@nixpkgs.nixlore.dev>
References: <579526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579526/commits/e8e97e2b978ffee85436e89d4e40e9139fec6acb
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the rocmPackages.rocsolver copy from the previous commit to ROCm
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
 pkgs/development/rocm-modules/10/default.nix       |  2 ++
 .../rocm-modules/10/rocsolver/default.nix          | 14 +++++++++-----
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 62e738541711..827b01578b63 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -140,6 +140,8 @@ let
       rocblas_base = self.callPackage ./rocblas/base.nix { };
       rocblas = self.callPackage ./rocblas { };
 
+      rocsolver = self.callPackage ./rocsolver { };
+
       hipblas-common = self.callPackage ./hipblas-common { };
 
       hipblaslt = self.callPackage ./hipblaslt { };
diff --git a/pkgs/development/rocm-modules/10/rocsolver/default.nix b/pkgs/development/rocm-modules/10/rocsolver/default.nix
index a70d06e30efc..d9c3a00ad339 100644
--- a/pkgs/development/rocm-modules/10/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/10/rocsolver/default.nix
@@ -12,7 +12,8 @@
   fmt,
   gtest,
   gfortran,
-  lapack-reference,
+  blas,
+  lapack,
   buildTests ? false,
   buildBenchmarks ? false,
   gpuTargets ? (
@@ -37,7 +38,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocsolver${clr.gpuArchSuffix}";
-  version = "7.2.4";
+  version = "10.1";
 
   outputs = [
     "out"
@@ -52,12 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/rocsolver"
       "shared"
     ];
-    hash = "sha256-n+Y8RheA0UYeSfpvOw5zfwe4VAW5hsKjlCXtBceGhf0=";
+    hash = "sha256-hqCOQ5frigvHc21MBnjPJff6pQNm+JjzelwO8NR9dXo=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/rocsolver";
 
@@ -84,7 +85,10 @@ stdenv.mkDerivation (finalAttrs: {
     gtest
   ]
   ++ lib.optionals (buildTests || buildBenchmarks) [
-    lapack-reference
+    # openblas-backed wrappers, not lapack-reference (avoids the ILP64 libblas.so.3
+    # soname collision — see hipsolver).
+    blas
+    lapack
   ];
 
   cmakeFlags = [
