From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] python3Packages.odc-geo: 0.5.1 -> 0.5.2
Date: Sat, 13 Jun 2026 22:24:06 +0000
Message-ID: <531490.patch.753a02b33ae2@nixpkgs.nixlore.dev>
In-Reply-To: <531490@nixpkgs.nixlore.dev>
References: <531490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531490/commits/753a02b33ae2ddb733d84bea4a270ce8064b281b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opendatacube/odc-geo/compare/v0.5.1...v0.5.2

Changelog: https://github.com/opendatacube/odc-geo/releases/tag/v0.5.2
---
 .../python-modules/odc-geo/default.nix         | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/odc-geo/default.nix b/pkgs/development/python-modules/odc-geo/default.nix
index 9b8db05e749a..3f4f03848bd2 100644
--- a/pkgs/development/python-modules/odc-geo/default.nix
+++ b/pkgs/development/python-modules/odc-geo/default.nix
@@ -24,20 +24,22 @@
 
   # tests
   geopandas,
+  imagecodecs,
   matplotlib,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "odc-geo";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "opendatacube";
     repo = "odc-geo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rFhCY5rkZgVXM8aqsV0PoT8iPPpgNEQRI9MVqk6OQFQ=";
+    hash = "sha256-iubxn3ysx7aIMSrlrPPnfKYI8K7wSugM0/Zp2YIXeIg=";
   };
 
   build-system = [
@@ -77,6 +79,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     geopandas
+    imagecodecs
     matplotlib
     pytestCheckHook
   ]
@@ -85,19 +88,14 @@ buildPythonPackage (finalAttrs: {
   disabledTestMarks = [ "network" ];
 
   disabledTests = [
-    # AttributeError (fixes: https://github.com/opendatacube/odc-geo/pull/202)
-    "test_azure_multipart_upload"
-    # network access
-    "test_empty_cog"
-    # urllib url open error
+    # Require internet access
     "test_country_geom"
     "test_from_geopandas"
     "test_geoboxtiles_intersect"
     "test_warp_nan"
-    # requires imagecodecs package (currently not available on nixpkgs)
+
+    # imagecodecs.ImcdError: imcd_byteshuffle returned IMCD_VALUE_ERROR
     "test_cog_with_dask_smoke_test"
-    # xarray compat issue
-    "test_xr_reproject"
   ];
 
   pythonImportsCheck = [
