From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] scalapack: remove cmakeFlag BUILD_STATIC_LIBS
Date: Tue, 23 Sep 2025 07:18:25 +0000
Message-ID: <445431.patch.9daf298676d1@nixpkgs.nixlore.dev>
In-Reply-To: <445431@nixpkgs.nixlore.dev>
References: <445431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445431/commits/9daf298676d17e43784bf6f365f189525106031d
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BUILD_SHARED_LIBS and BUILD_STATIC_LIBS are mutually exclusive.
Only one needs to be specified.

See:
https://github.com/Reference-ScaLAPACK/scalapack/blob/25935e1a7e022ede9fd71bd86dcbaa7a3f1846b7/CMakeLists.txt#L113
---
 pkgs/by-name/sc/scalapack/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/sc/scalapack/package.nix b/pkgs/by-name/sc/scalapack/package.nix
index d8ccfedb3bdd..d5305f78703e 100644
--- a/pkgs/by-name/sc/scalapack/package.nix
+++ b/pkgs/by-name/sc/scalapack/package.nix
@@ -67,7 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlagsArray = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
-    (lib.cmakeBool "BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)
     (lib.cmakeFeature "LAPACK_LIBRARIES" "-llapack")
     (lib.cmakeFeature "BLAS_LIBRARIES" "-lblas")
     (lib.cmakeFeature "CMAKE_Fortran_COMPILER" "${lib.getDev mpi}/bin/mpif90")
