From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.kml2geojson: migrate to finalAttrs
Date: Sun, 15 Mar 2026 14:15:59 +0000
Message-ID: <500087.patch.dd725542e332@nixpkgs.nixlore.dev>
In-Reply-To: <500087@nixpkgs.nixlore.dev>
References: <500087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500087/commits/dd725542e3329f7c2d1eedd3562e70acf5d104d1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/kml2geojson/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/kml2geojson/default.nix b/pkgs/development/python-modules/kml2geojson/default.nix
index bc7f6882c264..948c910b96fe 100644
--- a/pkgs/development/python-modules/kml2geojson/default.nix
+++ b/pkgs/development/python-modules/kml2geojson/default.nix
@@ -1,13 +1,13 @@
 {
   lib,
   buildPythonPackage,
-  hatchling,
+  click,
   fetchFromGitHub,
+  hatchling,
   pytestCheckHook,
-  click,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "kml2geojson";
   version = "5.1.1";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mrcagney";
     repo = "kml2geojson";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-50hKosd4tgTV5GUXHAdTsz4S5QFtM7FTqUHy5TGcq0c=";
   };
 
@@ -34,4 +34,4 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "k2g";
   };
-}
+})
