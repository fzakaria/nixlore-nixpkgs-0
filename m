From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.morecantile: cleanup
Date: Tue, 21 Oct 2025 07:26:31 +0000
Message-ID: <454113.patch.525a729d80ae@nixpkgs.nixlore.dev>
In-Reply-To: <454113@nixpkgs.nixlore.dev>
References: <454113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454113/commits/525a729d80ae34b62e91b94dc7913a45a4077c95
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/morecantile/default.nix    | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/morecantile/default.nix b/pkgs/development/python-modules/morecantile/default.nix
index c5e29eecfd02..8d0fd9ef7373 100644
--- a/pkgs/development/python-modules/morecantile/default.nix
+++ b/pkgs/development/python-modules/morecantile/default.nix
@@ -3,23 +3,26 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
-  pythonOlder,
 
+  # build-system
+  flit,
+
+  # dependencies
   attrs,
   click,
-  flit,
-  mercantile,
   pydantic,
   pyproj,
+
+  # tests
+  mercantile,
   rasterio,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "morecantile";
   version = "6.2.0";
   pyproject = true;
-  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "developmentseed";
@@ -28,9 +31,9 @@ buildPythonPackage rec {
     hash = "sha256-ohTSgkjgaANS/Pli4fao+THA4ltts6svj5CdJEgorz0=";
   };
 
-  nativeBuildInputs = [ flit ];
+  build-system = [ flit ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     attrs
     click
     pydantic
@@ -52,7 +55,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Construct and use map tile grids in different projection";
-    homepage = "https://developmentseed.org/morecantile/";
+    homepage = "https://developmentseed.org/morecantile";
+    downloadPage = "https://github.com/developmentseed/morecantile";
+    changelog = "https://github.com/developmentseed/morecantile/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     teams = [ lib.teams.geospatial ];
     mainProgram = "morecantile";
