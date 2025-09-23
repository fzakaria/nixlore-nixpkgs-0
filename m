From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] scalapack: add gfortran to nativeBuildInputs
Date: Tue, 23 Sep 2025 07:18:29 +0000
Message-ID: <445431.patch.e2861dce5913@nixpkgs.nixlore.dev>
In-Reply-To: <445431@nixpkgs.nixlore.dev>
References: <445431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445431/commits/e2861dce59130b356171e6b85661e636afe69d24
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scalapack/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scalapack/package.nix b/pkgs/by-name/sc/scalapack/package.nix
index 9954463fe830..4842b78f734a 100644
--- a/pkgs/by-name/sc/scalapack/package.nix
+++ b/pkgs/by-name/sc/scalapack/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  gfortran,
   mpiCheckPhaseHook,
   mpi,
   blas,
@@ -56,7 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    gfortran
+  ];
 
   nativeCheckInputs = [ mpiCheckPhaseHook ];
 
@@ -74,7 +78,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeFeature "LAPACK_LIBRARIES" "-llapack")
     (lib.cmakeFeature "BLAS_LIBRARIES" "-lblas")
-    (lib.cmakeFeature "CMAKE_Fortran_COMPILER" "${lib.getDev mpi}/bin/mpif90")
     (lib.cmakeFeature "CMAKE_C_FLAGS" "${lib.concatStringsSep " " [
       "-Wno-implicit-function-declaration"
       (lib.optionalString finalAttrs.passthru.isILP64 "-DInt=long")
