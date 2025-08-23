From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdal: 2.8.4 -> 2.9.2
Date: Sat, 23 Aug 2025 10:45:46 +0000
Message-ID: <436159.patch.b84ff064bed3@nixpkgs.nixlore.dev>
In-Reply-To: <436159@nixpkgs.nixlore.dev>
References: <436159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436159/commits/b84ff064bed3e0db875bda0b3b6b06fb9368d3aa
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdal/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pd/pdal/package.nix b/pkgs/by-name/pd/pdal/package.nix
index f10f21a4601b..79523475f213 100644
--- a/pkgs/by-name/pd/pdal/package.nix
+++ b/pkgs/by-name/pd/pdal/package.nix
@@ -11,15 +11,16 @@
   cmake,
   curl,
   gdal,
+  gtest,
   hdf5-cpp,
   laszip,
   libe57format,
   libgeotiff,
+  libpq,
   libtiff,
   libxml2,
   openscenegraph,
   pkg-config,
-  libpq,
   proj,
   sqlite,
   tiledb,
@@ -30,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdal";
-  version = "2.8.4";
+  version = "2.9.2";
 
   src = fetchFromGitHub {
     owner = "PDAL";
     repo = "PDAL";
-    rev = finalAttrs.version;
-    hash = "sha256-52v7oDmvq820mJ91XAZI1rQEwssWcHagcd2QNVV6zPA=";
+    tag = finalAttrs.version;
+    hash = "sha256-W3HTgdLHzETfmp/DZ5s9pWXQeBaic4/O55ckGzDDtxs=";
   };
 
   nativeBuildInputs = [
@@ -47,13 +48,14 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     curl
     gdal
+    gtest
     hdf5-cpp
     laszip
     libgeotiff
+    libpq
     libtiff
     libxml2
     openscenegraph
-    libpq
     proj
     sqlite
     tiledb
@@ -99,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
   disabledTests = [
     # Tests failing due to TileDB library implementation, disabled also
     # by upstream CI.
-    # See: https://github.com/PDAL/PDAL/blob/bc46bc77f595add4a6d568a1ff923d7fe20f7e74/.github/workflows/linux.yml#L81
+    # See: https://github.com/PDAL/PDAL/blob/2.9.2/.github/workflows/linux.yml#L81
     "pdal_io_tiledb_writer_test"
     "pdal_io_tiledb_reader_test"
     "pdal_io_tiledb_time_writer_test"
@@ -118,6 +120,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Removed in GDAL 3.11
     "pdal_io_gdal_writer_test"
+
+    # Require data to be downloaded from Internet
+    "pdal_io_copc_reader_test"
   ];
 
   nativeCheckInputs = [
