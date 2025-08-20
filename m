From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyproj: 3.7.1 -> 3.7.2
Date: Wed, 20 Aug 2025 18:28:21 +0000
Message-ID: <435347.patch.34174803217b@nixpkgs.nixlore.dev>
In-Reply-To: <435347@nixpkgs.nixlore.dev>
References: <435347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435347/commits/34174803217b4415512832ee7d1bcc0153d8bcc3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyproj4/pyproj/compare/3.7.1...3.7.2

Changelog: https://github.com/pyproj4/pyproj/blob/refs/tags/3.7.2/docs/history.rst
---
 .../python-modules/pyproj/default.nix         | 33 +++++++------------
 1 file changed, 12 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/pyproj/default.nix b/pkgs/development/python-modules/pyproj/default.nix
index 577197aa371b..a991be205b01 100644
--- a/pkgs/development/python-modules/pyproj/default.nix
+++ b/pkgs/development/python-modules/pyproj/default.nix
@@ -8,25 +8,26 @@
 
   certifi,
   cython,
-  mock,
   numpy,
   pandas,
   proj,
+  setuptools,
   shapely,
   xarray,
 }:
 
 buildPythonPackage rec {
   pname = "pyproj";
-  version = "3.7.1";
-  format = "setuptools";
-  disabled = pythonOlder "3.9";
+  version = "3.7.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "pyproj4";
     repo = "pyproj";
     tag = version;
-    hash = "sha256-tVzifc+Y5u9Try5FHt67rj/+zaok0JNn3M8plMqX90g=";
+    hash = "sha256-WV344gxcmq08sIUVevn6uD50FSy4JvLt4aret5ZakYQ=";
   };
 
   # force pyproj to use ${proj}
@@ -37,13 +38,16 @@ buildPythonPackage rec {
     })
   ];
 
-  nativeBuildInputs = [ cython ];
+  build-system = [
+    cython
+    setuptools
+  ];
+
   buildInputs = [ proj ];
 
-  propagatedBuildInputs = [ certifi ];
+  dependencies = [ certifi ];
 
   nativeCheckInputs = [
-    mock
     numpy
     pandas
     pytestCheckHook
@@ -57,7 +61,6 @@ buildPythonPackage rec {
   '';
 
   disabledTestPaths = [
-    "test/test_doctest_wrapper.py"
     "test/test_datadir.py"
   ];
 
@@ -65,25 +68,13 @@ buildPythonPackage rec {
     # The following tests try to access network and end up with a URLError
     "test__load_grid_geojson_old_file"
     "test_get_transform_grid_list"
-    "test_get_transform_grid_list__area_of_use"
-    "test_get_transform_grid_list__bbox__antimeridian"
-    "test_get_transform_grid_list__bbox__out_of_bounds"
-    "test_get_transform_grid_list__contains"
-    "test_get_transform_grid_list__file"
-    "test_get_transform_grid_list__source_id"
     "test_sync__area_of_use__list"
     "test_sync__bbox__list"
-    "test_sync__bbox__list__exclude_world_coverage"
     "test_sync__download_grids"
     "test_sync__file__list"
     "test_sync__source_id__list"
     "test_sync_download"
-    "test_sync_download__directory"
-    "test_sync_download__system_directory"
     "test_transformer_group__download_grids"
-
-    # proj-data grid required
-    "test_azimuthal_equidistant"
   ];
 
   pythonImportsCheck = [
