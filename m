From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geopandas: 1.1.4 -> 1.2.0
Date: Sat, 07 Nov 2026 18:19:59 +0000
Message-ID: <584622.patch.b5ecfe96d6ad@nixpkgs.nixlore.dev>
In-Reply-To: <584622@nixpkgs.nixlore.dev>
References: <584622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584622/commits/b5ecfe96d6addb3778d75524233cbc7c48a46757
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/geopandas/default.nix      | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/geopandas/default.nix b/pkgs/development/python-modules/geopandas/default.nix
index dd0ea0aa62f8..d17501cc60fc 100644
--- a/pkgs/development/python-modules/geopandas/default.nix
+++ b/pkgs/development/python-modules/geopandas/default.nix
@@ -4,7 +4,8 @@
   fetchFromGitHub,
 
   # build-system
-  setuptools,
+  hatchling,
+  hatch-vcs,
 
   # dependencies
   packaging,
@@ -32,17 +33,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "geopandas";
-  version = "1.1.4";
+  version = "1.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "geopandas";
     repo = "geopandas";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7XWPPLuJjc6x+Vb16z0bEjYe1lX710vz5Rwjg/WFHH0=";
+    hash = "sha256-KXFNAsbeDLUupQSFnUSrvnSXqr5b8WUeDYaFbBvj9Xo=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
   dependencies = [
     packaging
@@ -84,6 +88,15 @@ buildPythonPackage (finalAttrs: {
     "test_read_file_url"
   ];
 
+  disabledTestPaths = [
+    # ValueError: 'mask' parameter requires Shapely >= 2.0
+    "geopandas/io/tests/test_file.py"
+    # ValueError: No geometry column found in the Arrow table.
+    "geopandas/io/tests/test_geoarrow.py"
+    # requires geodatasets, causing infinite recursion
+    "geopandas/tests/test_plotting.py"
+  ];
+
   enabledTestPaths = [ "geopandas" ];
 
   pythonImportsCheck = [ "geopandas" ];
