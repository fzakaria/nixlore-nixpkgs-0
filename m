From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.geopandas: modernize
Date: Sat, 14 Mar 2026 16:05:38 +0000
Message-ID: <499860.patch.b0627c345a68@nixpkgs.nixlore.dev>
In-Reply-To: <499860@nixpkgs.nixlore.dev>
References: <499860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499860/commits/b0627c345a6881091f4880632133ced13c82dd57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geopandas/default.nix         | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
index 5bef6833785f..622a87d4e8c0 100644
--- a/pkgs/development/python-modules/geopandas/default.nix
+++ b/pkgs/development/python-modules/geopandas/default.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   pytestCheckHook,
   setuptools,
+  writableTmpDirAsHomeHook,
 
   packaging,
   pandas,
@@ -25,7 +26,7 @@
   xyzservices,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "geopandas";
   version = "1.1.3";
   pyproject = true;
@@ -33,7 +34,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "geopandas";
     repo = "geopandas";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-66FbHNewpSEVZ9RwngK7E4bcELa9Z2OQ9xVP9+fgeHQ=";
   };
 
@@ -70,12 +71,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     rtree
+    writableTmpDirAsHomeHook
   ]
-  ++ optional-dependencies.all;
-
-  preCheck = ''
-    export HOME=$(mktemp -d);
-  '';
+  ++ finalAttrs.passthru.optional-dependencies.all;
 
   disabledTests = [
     # Requires network access
@@ -89,8 +87,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python geospatial data analysis framework";
     homepage = "https://geopandas.org";
-    changelog = "https://github.com/geopandas/geopandas/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/geopandas/geopandas/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.geospatial ];
   };
-}
+})
