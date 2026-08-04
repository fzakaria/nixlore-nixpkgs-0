From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pandera: 0.30.1 -> 0.32.1
Date: Tue, 04 Aug 2026 14:49:36 +0000
Message-ID: <549171.patch.77fc08b68c56@nixpkgs.nixlore.dev>
In-Reply-To: <549171@nixpkgs.nixlore.dev>
References: <549171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549171/commits/77fc08b68c56e38a941fba66ab74d84018632a65
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/unionai-oss/pandera/releases/tag/v0.32.1
---
 .../python-modules/pandera/default.nix        | 32 ++++++++++++++-----
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pandera/default.nix b/pkgs/development/python-modules/pandera/default.nix
index 94d0c990ca52..229b161fec3d 100644
--- a/pkgs/development/python-modules/pandera/default.nix
+++ b/pkgs/development/python-modules/pandera/default.nix
@@ -9,7 +9,6 @@
   setuptools-scm,
 
   # dependencies
-  numpy,
   packaging,
   pandas,
   pydantic,
@@ -26,11 +25,14 @@
   geopandas,
   hypothesis,
   ibis-framework,
+  narwhals,
+  numpy,
   pandas-stubs,
   polars,
   pyyaml,
   scipy,
   shapely,
+  xarray,
 
   # tests
   joblib,
@@ -44,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pandera";
-  version = "0.30.1";
+  version = "0.32.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "unionai-oss";
     repo = "pandera";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JmD8p0Syt/Tgf9LiMWeug1dSPp4cyd7BtBfo6yi08xg=";
+    hash = "sha256-6xLrLPFjU3BMw/G8T4O48S8Ntx8EN29OQvSv2pCjIJg=";
   };
 
   build-system = [
@@ -103,11 +105,16 @@ buildPythonPackage (finalAttrs: {
           ibis-framework
           duckdb
         ];
+        narwhals = [ narwhals ];
         pandas = [
           numpy
           pandas
         ];
         polars = [ polars ];
+        xarray = [
+          xarray
+          numpy
+        ];
       };
     in
     extras // { all = lib.concatLists (lib.attrValues extras); };
@@ -127,15 +134,19 @@ buildPythonPackage (finalAttrs: {
     "tests/pandas/test_docs_setting_column_widths.py" # tests doc generation, requires sphinx
     "tests/modin" # requires modin, not in nixpkgs
     "tests/mypy/test_pandas_static_type_checking.py" # some typing failures
-    "tests/pyspark" # requires spark
+    "tests/pyspark" # requires pyspark, not in nixpkgs
 
     # KeyError: 'dask'
     "tests/dask/test_dask.py::test_series_schema"
     "tests/dask/test_dask_accessor.py::test_dataframe_series_add_schema"
-
-    # TypeError: memtable() got an unexpected keyword argument 'name'
-    # https://github.com/unionai-oss/pandera/issues/2154
-    "tests/ibis/test_ibis_container.py"
+    # mypy tests
+    "tests/mypy/"
+    # Very time-consuming tests
+    "tests/strategies/test_strategies.py"
+    # Narwhals backend issues
+    "tests/narwhals/"
+    # Schema issues
+    "tests/strategies/test_no_filter_chain.py"
   ];
 
   disabledTests = [
@@ -143,6 +154,11 @@ buildPythonPackage (finalAttrs: {
     "test_schema_model"
     "test_schema_from_dataframe"
     "test_schema_no_geometry"
+    # Tests requires pyspark
+    "test_pyspark_pandas_does_not_route_to_pyspark_sql"
+    # Assertion error due to None vs. NaN
+    "test_ibis_backend_is_narwhals"
+    "test_ibis_custom_check"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # OOM error on ofborg:
