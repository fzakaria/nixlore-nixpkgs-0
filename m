From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python3Packages.multiscale-spatial-image: update build-system
Date: Mon, 04 May 2026 10:38:14 +0000
Message-ID: <516443.patch.b8b85bf6e77a@nixpkgs.nixlore.dev>
In-Reply-To: <516443@nixpkgs.nixlore.dev>
References: <516443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516443/commits/b8b85bf6e77a404504ada366302f4f8649a17018
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add imssing inputs
---
 .../multiscale-spatial-image/default.nix      | 42 +++++++++----------
 1 file changed, 19 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/multiscale-spatial-image/default.nix b/pkgs/development/python-modules/multiscale-spatial-image/default.nix
index b946c4cfe038..4aa584e13df2 100644
--- a/pkgs/development/python-modules/multiscale-spatial-image/default.nix
+++ b/pkgs/development/python-modules/multiscale-spatial-image/default.nix
@@ -1,23 +1,20 @@
 {
   lib,
   buildPythonPackage,
+  dask-image,
+  dask,
   fetchFromGitHub,
+  fsspec,
+  hatch-vcs,
   hatchling,
-  dask,
+  ngff-zarr,
   numpy,
   python-dateutil,
   spatial-image,
-  xarray,
+  writableTmpDirAsHomeHook,
   xarray-dataclass,
+  xarray,
   zarr,
-  dask-image,
-  fsspec,
-  jsonschema,
-  nbmake,
-  pooch,
-  pytestCheckHook,
-  pytest-mypy,
-  urllib3,
 }:
 
 buildPythonPackage rec {
@@ -32,10 +29,20 @@ buildPythonPackage rec {
     hash = "sha256-uF9ZccLvP1ref6qn3l6EpedsoK29Q8lAdr68JjsYMis=";
   };
 
-  build-system = [ hatchling ];
+  pythonRelaxDeps = [
+    "dask"
+    "ngff-zarr"
+    "xarray"
+  ];
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
 
   dependencies = [
     dask
+    ngff-zarr
     numpy
     python-dateutil
     spatial-image
@@ -49,20 +56,9 @@ buildPythonPackage rec {
     #itk = [
     #  itk-filtering # not in nixpkgs yet
     #];
-    test = [
-      dask-image
-      fsspec
-      #ipfsspec # not in nixpkgs
-      #itk-filtering # not in nixpkgs
-      jsonschema
-      nbmake
-      pooch
-      pytest-mypy
-      urllib3
-    ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.test;
+  nativeBuildInputs = [ writableTmpDirAsHomeHook ];
 
   doCheck = false; # all test files try to download data
 
