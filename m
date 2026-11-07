From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.geopandas: 1.1.4 -> 1.2.0
Date: Sat, 07 Nov 2026 21:26:51 +0000
Message-ID: <584702.patch.707c8bba2f63@nixpkgs.nixlore.dev>
In-Reply-To: <584702@nixpkgs.nixlore.dev>
References: <584702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584702/commits/707c8bba2f63c1bb57cbeb5f14bc801988b32773
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/geopandas/geopandas/compare/v1.1.4...v1.2.0

Changelog: https://github.com/geopandas/geopandas/blob/v1.2.0/CHANGELOG.md
---
 .../python-modules/geopandas/default.nix      | 30 ++++++++++++++++---
 1 file changed, 26 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
index dd0ea0aa62f8..cac0241d03bc 100644
--- a/pkgs/development/python-modules/geopandas/default.nix
+++ b/pkgs/development/python-modules/geopandas/default.nix
@@ -4,9 +4,11 @@
   fetchFromGitHub,
 
   # build-system
-  setuptools,
+  hatch-vcs,
+  hatchling,
 
   # dependencies
+  numpy,
   packaging,
   pandas,
   pyogrio,
@@ -21,6 +23,7 @@
   matplotlib,
   psycopg,
   pyarrow,
+  scipy,
   sqlalchemy,
   xyzservices,
 
@@ -32,19 +35,23 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "geopandas";
-  version = "1.1.4";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "geopandas";
     repo = "geopandas";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7XWPPLuJjc6x+Vb16z0bEjYe1lX710vz5Rwjg/WFHH0=";
+    hash = "sha256-KXFNAsbeDLUupQSFnUSrvnSXqr5b8WUeDYaFbBvj9Xo=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
 
   dependencies = [
+    numpy
     packaging
     pandas
     pyogrio
@@ -67,6 +74,7 @@ buildPythonPackage (finalAttrs: {
       matplotlib
       psycopg
       pyarrow
+      scipy
       sqlalchemy
       xyzservices
     ];
@@ -82,6 +90,20 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # Requires network access
     "test_read_file_url"
+
+    # Require geodatasets (circular dependency)
+    "TestAxisLabels"
+    "TestStyleMapping"
+
+    # shapely.__version__ is "0+unknown" in nixpkgs, so pyogrio rejects `mask`:
+    # ValueError: 'mask' parameter requires Shapely >= 2.0
+    "test_read_file_crs_warning_messages"
+    "test_read_file_mask"
+    "test_read_file_multi_layer_with_layer_arg_no_warning"
+
+    # GDAL shares pyarrow's libarrow and leaves a `geoarrow.wkb` extension type registered,
+    # breaking the subsequent test_geoarrow.py tests
+    "test_write_parquet_2_0_gdal_readable"
   ];
 
   enabledTestPaths = [ "geopandas" ];
