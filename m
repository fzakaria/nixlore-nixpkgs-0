From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.napari-npe2: 0.7.9 -> 0.8.0
Date: Mon, 09 Feb 2026 11:17:09 +0000
Message-ID: <488696.patch.ab90a00efa6d@nixpkgs.nixlore.dev>
In-Reply-To: <488696@nixpkgs.nixlore.dev>
References: <488696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488696/commits/ab90a00efa6def455b234b9c2d8e83a92fde167c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/napari/npe2/compare/v0.7.9...v0.8.0
---
 .../python-modules/napari-npe2/default.nix    | 69 +++++++++++++++----
 1 file changed, 56 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/napari-npe2/default.nix b/pkgs/development/python-modules/napari-npe2/default.nix
index 49cfb118008d..00a70ad03454 100644
--- a/pkgs/development/python-modules/napari-npe2/default.nix
+++ b/pkgs/development/python-modules/napari-npe2/default.nix
@@ -2,31 +2,48 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
   hatchling,
   hatch-vcs,
-  pythonOlder,
-  pyyaml,
-  platformdirs,
+
+  # dependencies
   build,
+  platformdirs,
   psygnal,
   pydantic,
-  tomli-w,
-  tomli,
+  pydantic-extra-types,
+  pyyaml,
   rich,
+  tomli-w,
   typer,
+  # python<3.11 only
+  tomli,
+
+  # tests
+  imagemagick,
+  jsonschema,
+  magicgui,
+  napari-plugin-engine,
+  numpy,
+  pytest-pretty,
+  pytestCheckHook,
+
+  # passthru
   napari, # reverse dependency, for tests
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "napari-npe2";
-  version = "0.7.9";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "napari";
     repo = "npe2";
-    tag = "v${version}";
-    hash = "sha256-q+vgzUuSSHFR64OajT/j/tLsNgSm3azQPCvDlrIvceM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aZOs9wTYcblt9EZftYHKFWI/GvpZcC2KqVTAis15+Iw=";
   };
 
   build-system = [
@@ -35,13 +52,14 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    pyyaml
-    platformdirs
     build
+    platformdirs
     psygnal
     pydantic
-    tomli-w
+    pydantic-extra-types
+    pyyaml
     rich
+    tomli-w
     typer
   ]
   ++ lib.optionals (pythonOlder "3.11") [
@@ -50,6 +68,30 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "npe2" ];
 
+  nativeCheckInputs = [
+    imagemagick
+    jsonschema
+    magicgui
+    napari-plugin-engine
+    numpy
+    pytest-pretty
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Require internet connection
+    "test_cli_fetch"
+    "test_fetch_npe1_manifest_dock_widget_as_attribute"
+    "test_fetch_npe1_manifest_with_sample_data"
+    "test_fetch_npe2_manifest"
+    "test_get_manifest_from_wheel"
+    "test_get_pypi_url"
+
+    # No package or entry point found with name 'svg'
+    "test_cli_convert_svg"
+    "test_conversion"
+  ];
+
   passthru.tests = {
     inherit napari;
   };
@@ -57,8 +99,9 @@ buildPythonPackage rec {
   meta = {
     description = "Plugin system for napari (the image visualizer)";
     homepage = "https://github.com/napari/npe2";
+    changelog = "https://github.com/napari/npe2/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ SomeoneSerge ];
     mainProgram = "npe2";
   };
-}
+})
