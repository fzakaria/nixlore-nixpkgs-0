From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.kml2geojson: 5.1.0 -> 5.1.1
Date: Sun, 15 Mar 2026 14:15:58 +0000
Message-ID: <500087.patch.8ae0882039ee@nixpkgs.nixlore.dev>
In-Reply-To: <500087@nixpkgs.nixlore.dev>
References: <500087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500087/commits/8ae0882039eeb25e4062bcb3aede487eb22de4ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kml2geojson/default.nix         | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/kml2geojson/default.nix b/pkgs/development/python-modules/kml2geojson/default.nix
index 07f88a41176e..bc7f6882c264 100644
--- a/pkgs/development/python-modules/kml2geojson/default.nix
+++ b/pkgs/development/python-modules/kml2geojson/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  poetry-core,
+  hatchling,
   fetchFromGitHub,
   pytestCheckHook,
   click,
@@ -9,19 +9,19 @@
 
 buildPythonPackage rec {
   pname = "kml2geojson";
-  version = "5.1.0";
+  version = "5.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mrcagney";
     repo = "kml2geojson";
-    rev = version;
-    hash = "sha256-iJEcXpvy+Y3MkxAF2Q1Tkcx8GxUVjeVzv6gl134zdiI=";
+    tag = version;
+    hash = "sha256-50hKosd4tgTV5GUXHAdTsz4S5QFtM7FTqUHy5TGcq0c=";
   };
 
-  nativeBuildInputs = [ poetry-core ];
+  build-system = [ hatchling ];
 
-  propagatedBuildInputs = [ click ];
+  dependencies = [ click ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -29,9 +29,9 @@ buildPythonPackage rec {
 
   meta = {
     description = "Library to convert KML to GeoJSON";
-    mainProgram = "k2g";
     homepage = "https://github.com/mrcagney/kml2geojson";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "k2g";
   };
 }
