From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.geoarrow-pyarrow: cleanup, fix
Date: Sun, 06 Sep 2026 09:34:57 +0000
Message-ID: <560480.patch.23bb119e6996@nixpkgs.nixlore.dev>
In-Reply-To: <560480@nixpkgs.nixlore.dev>
References: <560480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560480/commits/23bb119e6996ee1d64d67518d7db1acdf511198e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../geoarrow-pyarrow/default.nix              | 68 +++++++++++--------
 1 file changed, 38 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/geoarrow-pyarrow/default.nix b/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
index e3017464cafe..d77398ec5d0e 100644
--- a/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
+++ b/pkgs/development/python-modules/geoarrow-pyarrow/default.nix
@@ -2,69 +2,77 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
   geoarrow-c,
+  geoarrow-types,
   pyarrow,
   pyarrow-hotfix,
+
+  # tests
+  geopandas,
   numpy,
   pandas,
-  geoarrow-types,
-  geopandas,
   pyogrio,
   pyproj,
-  setuptools-scm,
+  pytestCheckHook,
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "geoarrow-pyarrow";
   version = "0.3.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     repo = "geoarrow-python";
     owner = "geoarrow";
-    tag = "geoarrow-types-${version}";
+    tag = "geoarrow-types-${finalAttrs.version}";
     hash = "sha256-ciElwh94ukFyFdOBuQWyOUVpn4jBM1RKfxiBCcM+nmE=";
   };
 
-  sourceRoot = "${src.name}/geoarrow-pyarrow";
-
-  build-system = [ setuptools-scm ];
+  sourceRoot = "${finalAttrs.src.name}/geoarrow-pyarrow";
 
-  disabledTests = [
-    # these tests are incompatible with arrow 17
-    "test_make_point"
-    "test_point_with_offset"
-    "test_linestring_with_offset"
-    "test_polygon_with_offset"
-    "test_multipoint_with_offset"
-    "test_multilinestring_with_offset"
-    "test_multipolygon_with_offset"
-    "test_multipolygon_with_offset_nonempty_inner_lists"
-    "test_interleaved_multipolygon_with_offset"
-    "test_readpyogrio_table_gpkg"
-    "test_geometry_type_basic"
+  build-system = [
+    setuptools
+    setuptools-scm
   ];
 
   dependencies = [
     geoarrow-c
+    geoarrow-types
     pyarrow
     pyarrow-hotfix
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  pythonImportsCheck = [ "geoarrow.pyarrow" ];
 
-  checkInputs = [
-    geoarrow-types
+  nativeCheckInputs = [
+    geopandas
     numpy
     pandas
-    geopandas
     pyogrio
     pyproj
+    pytestCheckHook
   ];
 
-  pythonImportsCheck = [ "geoarrow.pyarrow" ];
+  disabledTests = [
+    # these tests are incompatible with arrow 17
+    "test_make_point"
+    "test_point_with_offset"
+    "test_linestring_with_offset"
+    "test_polygon_with_offset"
+    "test_multipoint_with_offset"
+    "test_multilinestring_with_offset"
+    "test_multipolygon_with_offset"
+    "test_multipolygon_with_offset_nonempty_inner_lists"
+    "test_interleaved_multipolygon_with_offset"
+    "test_readpyogrio_table_gpkg"
+    "test_geometry_type_basic"
+  ];
 
   meta = {
     description = "PyArrow implementation of geospatial data types";
@@ -75,4 +83,4 @@ buildPythonPackage rec {
     ];
     teams = [ lib.teams.geospatial ];
   };
-}
+})
