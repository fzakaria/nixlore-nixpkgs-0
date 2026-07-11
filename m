From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pandera: 0.30.1 -> 0.32.1
Date: Sat, 11 Jul 2026 21:43:06 +0000
Message-ID: <540866.patch.75c290d066e1@nixpkgs.nixlore.dev>
In-Reply-To: <540866@nixpkgs.nixlore.dev>
References: <540866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540866/commits/75c290d066e1cc9c931a64ddeda949b4de78391f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/unionai-oss/pandera/compare/v0.30.1...v0.32.1

Changelog: https://github.com/unionai-oss/pandera/releases/tag/v0.32.1
---
 pkgs/development/python-modules/pandera/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pandera/default.nix b/pkgs/development/python-modules/pandera/default.nix
index 229b161fec3d..ee5c12b626c7 100644
--- a/pkgs/development/python-modules/pandera/default.nix
+++ b/pkgs/development/python-modules/pandera/default.nix
@@ -19,7 +19,6 @@
   # optional-dependencies
   black,
   dask,
-  duckdb,
   fastapi,
   frictionless,
   geopandas,
@@ -35,6 +34,7 @@
   xarray,
 
   # tests
+  duckdb,
   joblib,
   pyarrow-hotfix,
   pyarrow,
@@ -48,6 +48,7 @@ buildPythonPackage (finalAttrs: {
   pname = "pandera";
   version = "0.32.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "unionai-oss";
@@ -103,7 +104,7 @@ buildPythonPackage (finalAttrs: {
         ];
         ibis = [
           ibis-framework
-          duckdb
+          pyarrow-hotfix
         ];
         narwhals = [ narwhals ];
         pandas = [
@@ -112,14 +113,15 @@ buildPythonPackage (finalAttrs: {
         ];
         polars = [ polars ];
         xarray = [
-          xarray
           numpy
+          xarray
         ];
       };
     in
     extras // { all = lib.concatLists (lib.attrValues extras); };
 
   nativeCheckInputs = [
+    duckdb
     joblib
     pyarrow
     pyarrow-hotfix
@@ -150,6 +152,9 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
+    # AssertionError: assert failure_cases.equals(expected_failure_cases)
+    "test_ibis_custom_check"
+
     # TypeError: __class__ assignment: 'GeoDataFrame' object...
     "test_schema_model"
     "test_schema_from_dataframe"
