From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kml2geojson: 5.1.1 -> 6.0.0
Date: Sat, 10 Oct 2026 12:02:59 +0000
Message-ID: <572464.patch.882e4ed160d8@nixpkgs.nixlore.dev>
In-Reply-To: <572464@nixpkgs.nixlore.dev>
References: <572464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572464/commits/882e4ed160d8f63835da25434acc1cc66eb4da8d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/araichev/kml2geojson/compare/v5.1.1...v6.0.0
---
 .../python-modules/kml2geojson/default.nix         | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/kml2geojson/default.nix b/pkgs/development/python-modules/kml2geojson/default.nix
index 948c910b96fe..ef1f8d0210db 100644
--- a/pkgs/development/python-modules/kml2geojson/default.nix
+++ b/pkgs/development/python-modules/kml2geojson/default.nix
@@ -2,21 +2,21 @@
   lib,
   buildPythonPackage,
   click,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   hatchling,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "kml2geojson";
-  version = "5.1.1";
+  version = "6.0.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "mrcagney";
+  src = fetchFromCodeberg {
+    owner = "araichev";
     repo = "kml2geojson";
-    tag = finalAttrs.version;
-    hash = "sha256-50hKosd4tgTV5GUXHAdTsz4S5QFtM7FTqUHy5TGcq0c=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zNvV42dRSQLZnOr65SuJIVOjOKmlF1fQZkCs7SXSokI=";
   };
 
   build-system = [ hatchling ];
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Library to convert KML to GeoJSON";
-    homepage = "https://github.com/mrcagney/kml2geojson";
+    homepage = "https://codeberg.org/araichev/kml2geojson";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "k2g";
