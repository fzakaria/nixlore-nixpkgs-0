From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.area: modernize
Date: Fri, 05 Jun 2026 04:47:12 +0000
Message-ID: <528216.patch.c166b2855b9e@nixpkgs.nixlore.dev>
In-Reply-To: <528216@nixpkgs.nixlore.dev>
References: <528216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528216/commits/c166b2855b9ea7b152ebc0d6b85cc8cdeac83f02
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/area/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/area/default.nix b/pkgs/development/python-modules/area/default.nix
index f46d5ecfb03f..b9fbb93227d2 100644
--- a/pkgs/development/python-modules/area/default.nix
+++ b/pkgs/development/python-modules/area/default.nix
@@ -5,14 +5,16 @@
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "area";
   version = "1.1.1";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
-    inherit pname version;
-    sha256 = "18k5hwmlxhajlq306zxndsglb11vv8vd4vpmwx8dpvfxd1kbksya";
+    inherit (finalAttrs) pname version;
+    hash = "sha256-yuu5Zmjd7dtQ5/Vu0jbaO4RFn262fwMGplLBTiuHZaI=";
   };
 
   build-system = [ setuptools ];
@@ -20,9 +22,11 @@ buildPythonPackage rec {
   # tests not working on the package from pypi
   doCheck = false;
 
+  pythonImportsCheck = [ "area" ];
+
   meta = {
     description = "Calculate the area inside of any GeoJSON geometry. This is a port of Mapbox’s geojson-area for Python";
     homepage = "https://github.com/scisco/area";
     license = lib.licenses.bsd2;
   };
-}
+})
