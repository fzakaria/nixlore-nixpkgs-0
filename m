From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.gtfs-realtime-bindings: 1.0.0 -> 2.0.0
Date: Thu, 11 Dec 2025 13:51:09 +0000
Message-ID: <469901.patch.014f7468b9be@nixpkgs.nixlore.dev>
In-Reply-To: <469901@nixpkgs.nixlore.dev>
References: <469901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469901/commits/014f7468b9be6173fc645e3569e3f66fb080bb73
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gtfs-realtime-bindings/default.nix        | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix b/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
index 3e829f12fedf..011fac611106 100644
--- a/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
+++ b/pkgs/development/python-modules/gtfs-realtime-bindings/default.nix
@@ -3,22 +3,23 @@
   buildPythonPackage,
   fetchPypi,
   protobuf,
-  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "gtfs-realtime-bindings";
-  version = "1.0.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.6";
+  version = "2.0.0";
+  pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-LoztiQRADMk6t+hSCttpNM+mAe2sxvWT/Cy0RIZiu0c=";
+    pname = "gtfs_realtime_bindings";
+    inherit version;
+    hash = "sha256-hhqdz0xA+aWVIARNhw4zawCJStVji88sSpuZiSNUO0I=";
   };
 
-  propagatedBuildInputs = [ protobuf ];
+  build-system = [ setuptools ];
+
+  dependencies = [ protobuf ];
 
   # Tests are not shipped, only a tarball for Java is present
   doCheck = false;
@@ -28,7 +29,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python bindings generated from the GTFS Realtime protocol buffer spec";
     homepage = "https://github.com/MobilityData/gtfs-realtime-bindings";
-    license = with lib.licenses; [ asl20 ];
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
 }
