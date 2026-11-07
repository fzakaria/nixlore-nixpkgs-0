From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] hdf5: fortran -> gfortran
Date: Sat, 07 Nov 2026 20:29:00 +0000
Message-ID: <584675.patch.36e00ce24150@nixpkgs.nixlore.dev>
In-Reply-To: <584675@nixpkgs.nixlore.dev>
References: <584675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584675/commits/36e00ce2415021b4614110d74ab22a71aa872cb6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/petsc/package.nix |  2 +-
 pkgs/tools/misc/hdf5/default.nix  | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
index b07ff4f1d5ce..2aef049ff897 100644
--- a/pkgs/by-name/pe/petsc/package.nix
+++ b/pkgs/by-name/pe/petsc/package.nix
@@ -91,7 +91,7 @@ let
     blas = self.callPackage blas.override { };
     lapack = self.callPackage lapack.override { };
     hdf5 = self.callPackage hdf5.override {
-      fortran = gfortran;
+      inherit gfortran;
       cppSupport = !mpiSupport;
     };
     metis = self.callPackage metis.override { };
diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index d06bb9a33126..0e996cd0a4f3 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -8,7 +8,7 @@
   removeReferencesTo,
   cppSupport ? true,
   fortranSupport ? false,
-  fortran,
+  gfortran,
   zlibSupport ? true,
   zlib,
   szipSupport ? true,
@@ -56,7 +56,6 @@ stdenv.mkDerivation rec {
     inherit
       cppSupport
       fortranSupport
-      fortran
       zlibSupport
       zlib
       szipSupport
@@ -64,6 +63,7 @@ stdenv.mkDerivation rec {
       mpiSupport
       mpi
       ;
+    fortran = gfortran;
   };
 
   outputs = [
@@ -77,10 +77,10 @@ stdenv.mkDerivation rec {
     cmake
   ]
   ++ optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames
-  ++ optional fortranSupport fortran;
+  ++ optional fortranSupport gfortran;
 
   buildInputs =
-    optional fortranSupport fortran ++ optional szipSupport libaec ++ optional javaSupport jdk;
+    optional fortranSupport gfortran ++ optional szipSupport libaec ++ optional javaSupport jdk;
 
   propagatedBuildInputs = optional zlibSupport zlib ++ optional mpiSupport mpi;
 
@@ -122,7 +122,7 @@ stdenv.mkDerivation rec {
     mv $out/mod/shared $dev/include
     rm -r $out/mod
 
-    find "$out" -type f -exec remove-references-to -t ${fortran} '{}' +
+    find "$out" -type f -exec remove-references-to -t ${gfortran} '{}' +
   '';
 
   enableParallelBuilding = true;
