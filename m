From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.odc-stac: adjust build-system
Date: Tue, 02 Sep 2025 17:40:45 +0000
Message-ID: <439657.patch.49900f4180e0@nixpkgs.nixlore.dev>
In-Reply-To: <439657@nixpkgs.nixlore.dev>
References: <439657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439657/commits/49900f4180e0135618e666b5430e5fef509a5dc0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add missing dependency
---
 pkgs/development/python-modules/odc-stac/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/odc-stac/default.nix b/pkgs/development/python-modules/odc-stac/default.nix
index 00ec04b1f674..99c06e80ed09 100644
--- a/pkgs/development/python-modules/odc-stac/default.nix
+++ b/pkgs/development/python-modules/odc-stac/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  hatchling,
+  flit-core,
 
   # dependencies
   affine,
@@ -16,6 +16,7 @@
   pystac,
   rasterio,
   toolz,
+  typing-extensions,
   xarray,
 
   # optional-dependencies
@@ -40,9 +41,7 @@ buildPythonPackage rec {
     hash = "sha256-Ekyavcin13B4DAxv0/XG5QTBuLE7PRospAXe40fHeX0=";
   };
 
-  build-system = [
-    hatchling
-  ];
+  build-system = [ flit-core ];
 
   dependencies = [
     affine
@@ -54,6 +53,7 @@ buildPythonPackage rec {
     pystac
     rasterio
     toolz
+    typing-extensions
     xarray
   ];
 
@@ -81,9 +81,7 @@ buildPythonPackage rec {
     "test_output_geobox"
   ];
 
-  pythonImportsCheck = [
-    "odc.stac"
-  ];
+  pythonImportsCheck = [ "odc.stac" ];
 
   meta = {
     description = "Load STAC items into xarray Datasets";
