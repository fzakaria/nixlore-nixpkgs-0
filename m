From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.coffea: 2025.11.0 -> 2026.9.0
Date: Mon, 15 Dec 2025 21:18:47 +0000
Message-ID: <471154.patch.6447f8f9096f@nixpkgs.nixlore.dev>
In-Reply-To: <471154@nixpkgs.nixlore.dev>
References: <471154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471154/commits/6447f8f9096f5f1d70564188b15213ee72cd0147
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/CoffeaTeam/coffea/compare/v2025.11.0...v2026.9.0

Changelog: https://github.com/CoffeaTeam/coffea/releases/tag/v2026.9.0
---
 .../python-modules/coffea/default.nix         | 32 ++++++++-----------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index 0e3dd7f0f294..56afeb0ef84f 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -13,12 +13,10 @@
   cachetools,
   cloudpickle,
   correctionlib,
-  dask,
-  dask-awkward,
-  dask-histogram,
   fsspec,
   hist,
   ipywidgets,
+  loky,
   lz4,
   matplotlib,
   mplhep,
@@ -27,6 +25,8 @@
   packaging,
   pandas,
   pyarrow,
+  pydantic,
+  pyyaml,
   requests,
   rich,
   scipy,
@@ -42,16 +42,17 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "coffea";
-  version = "2025.12.0";
+  version = "2026.9.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "CoffeaTeam";
     repo = "coffea";
-    tag = "v${version}";
-    hash = "sha256-+Qfb5NHJTlSBUqyv+n3zebEwAZPB9+UMV5KiQhOxJSY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zVcTAlL4Wl6oUm2VOmX0zBgsHbEyI93RNQwf4NBhE9s=";
   };
 
   build-system = [
@@ -59,22 +60,16 @@ buildPythonPackage rec {
     hatch-vcs
   ];
 
-  pythonRelaxDeps = [
-    "dask"
-  ];
-
   dependencies = [
     aiohttp
     awkward
     cachetools
     cloudpickle
     correctionlib
-    dask
-    dask-awkward
-    dask-histogram
     fsspec
     hist
     ipywidgets
+    loky
     lz4
     matplotlib
     mplhep
@@ -83,6 +78,8 @@ buildPythonPackage rec {
     packaging
     pandas
     pyarrow
+    pydantic
+    pyyaml
     requests
     rich
     scipy
@@ -90,8 +87,7 @@ buildPythonPackage rec {
     tqdm
     uproot
     vector
-  ]
-  ++ dask.optional-dependencies.array;
+  ];
 
   nativeCheckInputs = [
     distributed
@@ -118,8 +114,8 @@ buildPythonPackage rec {
   meta = {
     description = "Basic tools and wrappers for enabling not-too-alien syntax when running columnar Collider HEP analysis";
     homepage = "https://github.com/CoffeaTeam/coffea";
-    changelog = "https://github.com/CoffeaTeam/coffea/releases/tag/${src.tag}";
+    changelog = "https://github.com/CoffeaTeam/coffea/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ veprbl ];
   };
-}
+})
