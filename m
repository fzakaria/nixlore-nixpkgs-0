From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vtk: set CMAKE_INSTALL_RPATH_USE_LINK_PATH true
Date: Sun, 28 Sep 2025 06:54:58 +0000
Message-ID: <446840.patch.7083534554f3@nixpkgs.nixlore.dev>
In-Reply-To: <446840@nixpkgs.nixlore.dev>
References: <446840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446840/commits/7083534554f3f4ed957269ec2e1c64ce51cf289b
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RPATH of libmysqlclient/libgeotiff/liblaszip come from imported target
and did not get propagated into install RPATH.
Setting CMAKE_INSTALL_RPATH_USE_LINK_PATH to true avoid stripping these
RPATH during cmake installPhase.
---
 pkgs/development/libraries/vtk/generic.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 6d2335974df9..587984f4768b 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -44,8 +44,6 @@
   cgns,
   adios2,
   libLAS,
-  libgeotiff,
-  laszip_2,
   gdal,
   pdal,
   alembic,
@@ -139,8 +137,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libLAS
-    libgeotiff
-    laszip_2
     gdal
     pdal
     alembic
@@ -223,11 +219,10 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  env = {
-    NIX_LDFLAGS = "-L${lib.getLib libmysqlclient}/lib/mariadb";
-  };
-
   cmakeFlags = [
+    # During installPhase, keep rpath that came from target_link_libraries() of imported targets.
+    # Typically libgeotiff,liblaszip propagated from liblas and libmariadb found by pkg-config.
+    (lib.cmakeBool "CMAKE_INSTALL_RPATH_USE_LINK_PATH" true)
     # Required for locating the findOpenVDB.cmake module
     # TODO: Add a setup hook in openvdb to append CMAKE_MODULE_PATH to cmakeFlagsArray
     (lib.cmakeFeature "CMAKE_MODULE_PATH" "${lib.getDev openvdb}/lib/cmake/OpenVDB")
