From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] gnudatalanguage: permanently enable szip support
Date: Sat, 07 Nov 2026 00:43:54 +0000
Message-ID: <584219.patch.6f59536b3695@nixpkgs.nixlore.dev>
In-Reply-To: <584219@nixpkgs.nixlore.dev>
References: <584219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584219/commits/6f59536b36957e7ffcaf090159b568d6a70e98e1
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

szip's dropin replace libaec, has a BSD license.
---
 .../interpreters/gnudatalanguage/default.nix  | 20 ++++++-------------
 1 file changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
index d16c97bad0ae..a408bddb22e9 100644
--- a/pkgs/development/interpreters/gnudatalanguage/default.nix
+++ b/pkgs/development/interpreters/gnudatalanguage/default.nix
@@ -25,6 +25,7 @@
   libtiff,
   libgeotiff,
   libjpeg,
+  libaec,
   qhull,
   # eccodes is broken on darwin
   enableGRIB ? stdenv.hostPlatform.isLinux,
@@ -38,10 +39,7 @@
   enableMPI ? (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin),
   # Choose MPICH over OpenMPI because it currently builds on AArch and Darwin
   mpi,
-  # Unfree optional dependency for hdf4 and hdf5
-  enableSzip ? false,
-  szip,
-  libaec,
+  # optional dependency for hdf4 and hdf5
   enableHDF4 ? true,
   hdf4,
   hdf4-forced ? null,
@@ -73,8 +71,6 @@ let
     else
       hdf4.override {
         uselibtirpc = enableLibtirpc;
-        szipSupport = enableSzip;
-        inherit szip;
       };
   hdf5-custom =
     if hdf5-forced != null then
@@ -84,8 +80,6 @@ let
         {
           mpiSupport = enableMPI;
           inherit mpi;
-          szipSupport = enableSzip;
-          inherit libaec;
         }
         // lib.optionalAttrs enableMPI {
           cppSupport = false;
@@ -169,28 +163,27 @@ stdenv.mkDerivation (finalAttrs: {
     hdf5-custom
     netcdf-custom
     plplot-with-drivers
+    libaec
   ]
   ++ lib.optional enableXWin plplot-with-drivers.libx11
   ++ lib.optional enableGRIB eccodes
   ++ lib.optional enableGLPK glpk
   ++ lib.optional enableWX wxwidgets_3_2
   ++ lib.optional enableMPI mpi
-  ++ lib.optional enableLibtirpc hdf4-custom.libtirpc
-  ++ lib.optional enableSzip szip;
+  ++ lib.optional enableLibtirpc hdf4-custom.libtirpc;
 
   propagatedBuildInputs = [
     (python3.withPackages (ps: with ps; [ numpy ]))
   ];
 
-  cmakeFlags =
-    lib.optional (!enableHDF4) "-DHDF=OFF"
+  cmakeFlags = [ "-DSZIPDIR=${libaec}" ]
+    ++ lib.optional (!enableHDF4) "-DHDF=OFF"
     ++ [ (if enableHDF5 then "-DHDF5DIR=${hdf5-custom}" else "-DHDF5=OFF") ]
     ++ lib.optional (!enableNetCDF) "-DNETCDF=OFF"
     ++ lib.optional (!enablePlplotDrivers) "-DINTERACTIVE_GRAPHICS=OFF"
     ++ lib.optional (!enableGRIB) "-DGRIB=OFF"
     ++ lib.optional (!enableGLPK) "-DGLPK=OFF"
     ++ lib.optional (!enableWX) "-DWXWIDGETS=OFF"
-    ++ lib.optional enableSzip "-DSZIPDIR=${szip}"
     ++ lib.optionals enableXWin [
       "-DX11=ON"
       "-DX11DIR=${plplot-with-drivers.libx11}"
@@ -232,7 +225,6 @@ stdenv.mkDerivation (finalAttrs: {
       enableMPI
       mpi
       useHdf5v110Api
-      enableSzip
       enableWX
       enableXWin
       ;
