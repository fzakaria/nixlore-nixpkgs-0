From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] hdf5_1_14: fortran -> gfortran
Date: Sat, 07 Nov 2026 00:43:49 +0000
Message-ID: <584219.patch.470abee88a5e@nixpkgs.nixlore.dev>
In-Reply-To: <584219@nixpkgs.nixlore.dev>
References: <584219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584219/commits/470abee88a5e341f5b39d88f787109bd1c2b3acd
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_1_14/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5_1_14/package.nix b/pkgs/by-name/hd/hdf5_1_14/package.nix
index d06bb9a33126..22dc996efda1 100644
--- a/pkgs/by-name/hd/hdf5_1_14/package.nix
+++ b/pkgs/by-name/hd/hdf5_1_14/package.nix
@@ -8,7 +8,7 @@
   removeReferencesTo,
   cppSupport ? true,
   fortranSupport ? false,
-  fortran,
+  gfortran,
   zlibSupport ? true,
   zlib,
   szipSupport ? true,
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     inherit
       cppSupport
       fortranSupport
-      fortran
+      gfortran
       zlibSupport
       zlib
       szipSupport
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
