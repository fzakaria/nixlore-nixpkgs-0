From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] folium: fix tests
Date: Tue, 02 Sep 2025 12:32:53 +0000
Message-ID: <439528.patch.3fc9b782ef7f@nixpkgs.nixlore.dev>
In-Reply-To: <439528@nixpkgs.nixlore.dev>
References: <439528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439528/commits/3fc9b782ef7f0ab9adeaa3c87a1cb21b13a05180
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/folium/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/folium/default.nix b/pkgs/development/python-modules/folium/default.nix
index a63d9626fb87..0527ca262007 100644
--- a/pkgs/development/python-modules/folium/default.nix
+++ b/pkgs/development/python-modules/folium/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
-  branca,
   buildPythonPackage,
+  branca,
   fetchFromGitHub,
   geodatasets,
   geopandas,
@@ -10,6 +10,7 @@
   numpy,
   pandas,
   pillow,
+  pixelmatch,
   pytestCheckHook,
   pythonOlder,
   requests,
@@ -52,16 +53,16 @@ buildPythonPackage rec {
     nbconvert
     pandas
     pillow
+    pixelmatch
     pytestCheckHook
+    selenium
   ];
 
   disabledTests = [
     # Tests require internet connection
-    "test__repr_png_is_bytes"
-    "test_geojson"
-    "test_heat_map_with_weights"
     "test_json_request"
-    "test_notebook"
+    # no selenium driver
+    "test__repr_png_is_bytes"
     "test_valid_png_size"
     "test_valid_png"
     # pooch tries to write somewhere it can, and geodatasets does not give us an env var to customize this.
@@ -69,7 +70,8 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = [
-    # Import issue with selenium.webdriver.common.fedcm
+    # Selenium cannot find chrome driver, even with chromedriver package
+    "tests/snapshots/test_snapshots.py"
     "tests/selenium"
   ];
 
