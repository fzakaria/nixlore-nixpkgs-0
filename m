From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rio-tiler: add optional-dependencies
Date: Mon, 09 Mar 2026 11:01:40 +0000
Message-ID: <498189.patch.30fccb8f7a86@nixpkgs.nixlore.dev>
In-Reply-To: <498189@nixpkgs.nixlore.dev>
References: <498189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498189/commits/30fccb8f7a861ea6542934cedc7f39ea0078563c
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rio-tiler/default.nix      | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/rio-tiler/default.nix b/pkgs/development/python-modules/rio-tiler/default.nix
index c475020c3168..91dc919876ca 100644
--- a/pkgs/development/python-modules/rio-tiler/default.nix
+++ b/pkgs/development/python-modules/rio-tiler/default.nix
@@ -14,13 +14,15 @@
   morecantile,
   numexpr,
   numpy,
+  obstore,
   pydantic,
   pystac,
   rasterio,
   rioxarray,
+  zarr,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "rio-tiler";
   version = "8.0.5";
   pyproject = true;
@@ -28,7 +30,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "cogeotiff";
     repo = "rio-tiler";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-FOTwP4iTLfWl81KKarLOQQyp4gpi6Q+pjUXfZrXXsfo=";
   };
 
@@ -47,19 +49,26 @@ buildPythonPackage rec {
     rasterio
   ];
 
+  optional-dependencies = {
+    s3 = [ boto3 ];
+    xarray = [ rioxarray ];
+    zarr = [
+      obstore
+      zarr
+    ];
+  };
+
   nativeCheckInputs = [
-    boto3
     h5netcdf
     pytestCheckHook
-    rioxarray
-  ];
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   pythonImportsCheck = [ "rio_tiler" ];
 
   disabledTests = [
-    # Requires obstore
+    # Requires network access
     "test_dataset_reader"
-    "test_dataset_reader_variable"
   ];
 
   meta = {
@@ -68,4 +77,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     teams = [ lib.teams.geospatial ];
   };
-}
+})
