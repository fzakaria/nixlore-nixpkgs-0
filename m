From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] hdf5: use a general name for api version expression argument
Date: Tue, 14 Apr 2026 07:02:41 +0000
Message-ID: <509836.patch.be49150ba8ce@nixpkgs.nixlore.dev>
In-Reply-To: <509836@nixpkgs.nixlore.dev>
References: <509836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509836/commits/be49150ba8ce8c30881ac29d9a9f89389a733f08
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/gnudatalanguage/default.nix | 6 ++++--
 pkgs/tools/misc/hdf5/default.nix                          | 4 ++--
 pkgs/top-level/all-packages.nix                           | 6 +++---
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
index 2b0d720c7df7..7c22a9f50efb 100644
--- a/pkgs/development/interpreters/gnudatalanguage/default.nix
+++ b/pkgs/development/interpreters/gnudatalanguage/default.nix
@@ -47,7 +47,7 @@
   enableHDF5 ? true,
   # HDF5 format version (API version) 1.10 and 1.12 is not fully compatible
   # Specify if the API version should default to 1.10
-  # netcdf currently depends on hdf5 with `usev110Api=true`
+  # netcdf currently depends on hdf5 with `apiVersion = "v110"`
   # If you wish to use HDF5 API version 1.12 (`useHdf5v110Api=false`),
   # you will need to turn NetCDF off.
   useHdf5v110Api ? true,
@@ -81,7 +81,6 @@ let
     else
       hdf5.override (
         {
-          usev110Api = useHdf5v110Api;
           mpiSupport = enableMPI;
           inherit mpi;
           szipSupport = enableSzip;
@@ -90,6 +89,9 @@ let
         // lib.optionalAttrs enableMPI {
           cppSupport = false;
         }
+        // lib.optionalAttrs useHdf5v110Api {
+          apiVersion = "v110";
+        }
       );
   netcdf-custom =
     if netcdf-forced != null then
diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 0507bab15ca4..b94b19c7fdde 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -18,7 +18,7 @@
   enableStatic ? stdenv.hostPlatform.isStatic,
   javaSupport ? false,
   jdk,
-  usev110Api ? false,
+  apiVersion ? null,
   threadsafe ? false,
   python3,
 }:
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals mpiSupport [ "-DHDF5_ENABLE_PARALLEL=ON" ]
   ++ lib.optional enableShared "-DBUILD_SHARED_LIBS=ON"
   ++ lib.optional javaSupport "-DHDF5_BUILD_JAVA=ON"
-  ++ lib.optional usev110Api "-DDEFAULT_API_VERSION=v110"
+  ++ lib.optional (apiVersion != null) (lib.cmakeFeature "HDF5_DEFAULT_API_VERSION" apiVersion)
   ++ lib.optionals threadsafe [
     "-DHDF5_ENABLE_THREADSAFE:BOOL=ON"
     "-DHDF5_BUILD_HL_LIB=OFF"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1512afee0474..5f69798f2368 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2731,7 +2731,7 @@ with pkgs;
   };
 
   medfile = callPackage ../development/libraries/medfile {
-    hdf5 = hdf5.override { usev110Api = true; };
+    hdf5 = hdf5.override { apiVersion = "v110"; };
   };
 
   mhonarc = perlPackages.MHonArc;
@@ -2945,7 +2945,7 @@ with pkgs;
   maple-mono = recurseIntoAttrs (callPackage ../data/fonts/maple-font { });
 
   netcdf-mpi = netcdf.override {
-    hdf5 = hdf5-mpi.override { usev110Api = true; };
+    hdf5 = hdf5-mpi.override { apiVersion = "v110"; };
   };
 
   ioskeley-mono = recurseIntoAttrs (callPackage ../data/fonts/ioskeley-mono { });
@@ -7511,7 +7511,7 @@ with pkgs;
   };
 
   vigra = callPackage ../development/libraries/vigra {
-    hdf5 = hdf5.override { usev110Api = true; };
+    hdf5 = hdf5.override { apiVersion = "v110"; };
   };
 
   vte-gtk4 = vte.override {
