From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vtk: use gdalMinimal
Date: Fri, 09 Jan 2026 03:06:03 +0000
Message-ID: <478275.patch.66c0becebcc5@nixpkgs.nixlore.dev>
In-Reply-To: <478275@nixpkgs.nixlore.dev>
References: <478275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478275/commits/66c0becebcc5fe29f59eca1aacb082b7b2160fc6
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/generic.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 587984f4768b..3593e438f794 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -111,6 +111,8 @@ let
     adios2 = self.callPackage adios2.override { };
     cgns = self.callPackage cgns.override { };
     viskores = self.callPackage viskores.override { };
+    gdal = self.callPackage gdal.override { useMinimalFeatures = true; };
+    pdal = self.callPackage pdal.override { };
   });
   vtkBool = feature: bool: lib.cmakeFeature feature "${if bool then "YES" else "NO"}";
 in
@@ -137,8 +139,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libLAS
-    gdal
-    pdal
     alembic
     imath
     c-blosc
@@ -152,6 +152,8 @@ stdenv.mkDerivation (finalAttrs: {
     libarchive
     libGL
     openvdb
+    vtkPackages.gdal
+    vtkPackages.pdal
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libXfixes
