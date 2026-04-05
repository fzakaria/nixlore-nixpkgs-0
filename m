From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/34] hdf5_2: remove option zlibSupport/szipSupport
Date: Sun, 05 Apr 2026 00:29:26 +0000
Message-ID: <506802.patch.1c0855f4d5ae@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/1c0855f4d5ae63194924b57f380757a777339ab0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 40 +++++++++++++-----------------
 1 file changed, 17 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
index 6343e55d896d..f84f69381c89 100644
--- a/pkgs/by-name/hd/hdf5_2/package.nix
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -7,9 +7,7 @@
   cppSupport ? true,
   fortranSupport ? false,
   gfortran,
-  zlibSupport ? true,
   zlib,
-  szipSupport ? true,
   libaec,
   mpiSupport ? false,
   mpi,
@@ -52,19 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vhsBjOQgzvz6+RbPrR6rRFBXFGkWJNCFjdzWFbu1/ik=";
   };
 
-  passthru = {
-    inherit
-      cppSupport
-      fortranSupport
-      gfortran
-      zlibSupport
-      zlib
-      szipSupport
-      mpiSupport
-      mpi
-      ;
-  };
-
   outputs = [
     "out"
     "dev"
@@ -77,13 +62,12 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional fortranSupport gfortran;
 
-  buildInputs =
-    lib.optionals szipSupport [
-      libaec
-    ]
-    ++ lib.optional javaSupport jdk;
+  buildInputs = [
+    libaec
+  ]
+  ++ lib.optional javaSupport jdk;
 
-  propagatedBuildInputs = lib.optional zlibSupport zlib ++ lib.optional mpiSupport mpi;
+  propagatedBuildInputs = [ zlib ] ++ lib.optional mpiSupport mpi;
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_STATIC_LIBS" enableStatic)
@@ -92,8 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "HDF5_BUILD_CPP_LIB" cppSupport)
     (lib.cmakeBool "HDF5_BUILD_JAVA" javaSupport)
     (lib.cmakeBool "HDF5_ENABLE_FORTRAN" fortranSupport)
-    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" szipSupport)
-    (lib.cmakeBool "HDF5_ENABLE_ZLIB_SUPPORT" zlibSupport)
+    (lib.cmakeBool "HDF5_ENABLE_SZIP_SUPPORT" true)
+    (lib.cmakeBool "HDF5_ENABLE_ZLIB_SUPPORT" true)
     (lib.cmakeBool "HDF5_ENABLE_PARALLEL" mpiSupport)
     (lib.cmakeBool "HDF5_ENABLE_THREADSAFE" threadsafe)
     (lib.cmakeFeature "DEFAULT_API_VERSION" apiVersion)
@@ -122,6 +106,16 @@ stdenv.mkDerivation (finalAttrs: {
         popd
       '';
 
+  passthru = {
+    inherit
+      cppSupport
+      fortranSupport
+      gfortran
+      mpiSupport
+      mpi
+      ;
+  };
+
   meta = {
     description = "Data model, library, and file format for storing and managing data";
     longDescription = ''
