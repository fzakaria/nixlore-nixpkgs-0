From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ngff-zarr: 0.41.1 -> 0.42.1
Date: Mon, 17 Aug 2026 09:46:02 +0000
Message-ID: <553588.patch.df22ad6f1e54@nixpkgs.nixlore.dev>
In-Reply-To: <553588@nixpkgs.nixlore.dev>
References: <553588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553588/commits/df22ad6f1e549adbd7fc12dc57df21bbfe466972
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fideus-labs/ngff-zarr/compare/py-v0.41.1...py-v0.42.1

Changelog: https://github.com/fideus-labs/ngff-zarr/releases/tag/py-v0.42.1
---
 .../python-modules/ngff-zarr/default.nix      | 50 ++++++++-----------
 1 file changed, 20 insertions(+), 30 deletions(-)

diff --git a/pkgs/development/python-modules/ngff-zarr/default.nix b/pkgs/development/python-modules/ngff-zarr/default.nix
index 805502023e80..27fd145ade98 100644
--- a/pkgs/development/python-modules/ngff-zarr/default.nix
+++ b/pkgs/development/python-modules/ngff-zarr/default.nix
@@ -1,57 +1,46 @@
 {
   lib,
   buildPythonPackage,
+  dask-image,
+  dask,
+  deepdiff,
   fetchFromGitHub,
-
-  # build-system
   hatchling,
-
-  # dependencies
-  dask,
-  importlib-resources,
-  itkwasm,
-  itkwasm-downsample,
-  numpy,
-  platformdirs,
-  psutil,
-  rich,
-  rich-argparse,
-  typing-extensions,
-  zarr,
-
-  # optional-dependencies
-  # dask-image:
-  dask-image,
-  # cli:
   imagecodecs,
   imageio,
+  importlib-resources,
   itk,
+  itkwasm-downsample,
   itkwasm-image-io,
-  nibabel,
-  tifffile,
-  # tensorstore:
-  tensorstore,
-  # validate:
+  itkwasm,
   jsonschema,
-
-  # tests
-  deepdiff,
+  nibabel,
+  numpy,
+  platformdirs,
   pooch,
+  psutil,
   pytestCheckHook,
+  rich-argparse,
+  rich,
+  tensorstore,
+  tifffile,
+  typing-extensions,
   writableTmpDirAsHomeHook,
+  zarr,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ngff-zarr";
-  version = "0.41.1";
+  version = "0.42.1";
   pyproject = true;
+
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fideus-labs";
     repo = "ngff-zarr";
     tag = "py-v${finalAttrs.version}";
-    hash = "sha256-ScSTvN1Pmsl/NCRZ8MtvdCZ9au1mLeUbNy/BhC/pj0A=";
+    hash = "sha256-gioxY26IPQr9f917wYm24ned1/iQyGbASlOFSwkYflE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/py/";
@@ -139,6 +128,7 @@ buildPythonPackage (finalAttrs: {
 
     # Missing dependencies
     "test/test_lif_to_ngff_image.py"
+    "test/test_itk_transform_resample_bounding_box.py"
   ];
 
   disabledTests = [
