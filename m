From: "randomizedcoder dave.seddon.ca@gmail.com" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/36] rocmPackages.{hipsolver,rocsolver}: link openblas-backed LAPACK
Date: Wed, 14 Oct 2026 04:44:02 +0000
Message-ID: <573885.patch.62570cb7b6c6@nixpkgs.nixlore.dev>
In-Reply-To: <573885@nixpkgs.nixlore.dev>
References: <573885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573885/commits/62570cb7b6c6f0e7ab886a0c56c11bdf11abeca1
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ROCm 10 hipSOLVER/rocSOLVER link a CPU-side BLAS/LAPACK. Upstream
defaults to git-clone+build a static OpenBLAS at configure (blocked in
the sandbox), so set HIPSOLVER_INTERNAL_LAPACK_BUILD=OFF and provide the
openblas-backed 'blas'/'lapack' wrappers (LP64). Deliberately NOT
lapack-reference: its libblas.so.3 carries ILP64 (_64_) symbols that
collide with numpy's openblas in one process (e.g. 'import torch' ->
undefined symbol cherk_64_). Discover LAPACK in CMake MODULE mode, since
the openblas wrappers ship no LAPACKConfig.cmake.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Fable 5.1)
---
 .../rocm-modules/hipsolver/default.nix        | 32 +++++++++++++++----
 .../rocm-modules/rocsolver/default.nix        | 14 +++++---
 2 files changed, 34 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/rocm-modules/hipsolver/default.nix b/pkgs/development/rocm-modules/hipsolver/default.nix
index c0f548bf7d1e..094a2f55a1ac 100644
--- a/pkgs/development/rocm-modules/hipsolver/default.nix
+++ b/pkgs/development/rocm-modules/hipsolver/default.nix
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
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -39,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
     sparseCheckout = [
       "projects/hipsolver"
       "shared"
     ];
-    hash = "sha256-ts5wuXHoBFZ1WMAk8Ir5cucP75G0SMOWmn3FEH04ZEQ=";
+    hash = "sha256-Djncqth/JEH1ko0iVvx3WdvK2UeK/Ywuwca9y4q2Xvg=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hipsolver";
 
@@ -60,12 +61,19 @@ stdenv.mkDerivation (finalAttrs: {
     rocsolver
     rocsparse
     suitesparse
+    # hipSOLVER links a CPU-side LAPACK for geev (until rocSOLVER
+    # implements it). Upstream defaults to git-cloning+building a static OpenBLAS
+    # (HIPSOLVER_INTERNAL_LAPACK_BUILD=ON) — a network fetch the Nix sandbox blocks
+    # — so we set it OFF (below) and provide the openblas-backed system BLAS/LAPACK
+    # here instead. NB use the `lapack`/`blas` wrappers (openblas, LP64), NOT
+    # lapack-reference: reference-lapack ships its own libblas.so.3 carrying ILP64
+    # (`_64_`) symbols that collide with numpy's openblas libblas.so.3 in one
+    # process (e.g. `import torch`) → `undefined symbol: cherk_64_`.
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
@@ -76,6 +84,16 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
     "-DBUILD_WITH_SPARSE=OFF" # FIXME: broken - can't find suitesparse/cholmod, looks fixed in master
+    # Use system LAPACK for geev instead of the upstream default
+    # (git-clone + build a static OpenBLAS at configure — blocked in the sandbox).
+    "-DHIPSOLVER_INTERNAL_LAPACK_BUILD=OFF"
+    # Discover LAPACK in CMake MODULE mode (standard FindLAPACK) rather than
+    # CONFIG mode (default ON): the openblas-backed `lapack`/`blas` wrappers we
+    # link (see buildInputs) ship no LAPACKConfig.cmake, only liblapack.so, so
+    # CONFIG mode fails with "Could not find a package configuration file". Only
+    # lapack-reference ships that config file, and it is exactly what we are
+    # avoiding (its ILP64 libblas.so.3 collides with numpy's openblas at runtime).
+    "-DHIPSOLVER_FIND_PACKAGE_LAPACK_CONFIG=OFF"
   ]
   ++ lib.optionals buildTests [
     "-DBUILD_CLIENTS_TESTS=ON"
diff --git a/pkgs/development/rocm-modules/rocsolver/default.nix b/pkgs/development/rocm-modules/rocsolver/default.nix
index a70d06e30efc..2d347862be8d 100644
--- a/pkgs/development/rocm-modules/rocsolver/default.nix
+++ b/pkgs/development/rocm-modules/rocsolver/default.nix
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
+  version = "10.1.0";
 
   outputs = [
     "out"
@@ -52,12 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-libraries";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${lib.versions.majorMinor finalAttrs.version}";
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
