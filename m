From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.geojson: use finalAttrs
Date: Fri, 16 Jan 2026 15:06:11 +0000
Message-ID: <480720.patch.a519179a9e59@nixpkgs.nixlore.dev>
In-Reply-To: <480720@nixpkgs.nixlore.dev>
References: <480720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480720/commits/a519179a9e59bcf246c1a606c6d2af37a5dfa7c0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geojson/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/geojson/default.nix b/pkgs/development/python-modules/geojson/default.nix
index 8730534514e1..2c04045558c5 100644
--- a/pkgs/development/python-modules/geojson/default.nix
+++ b/pkgs/development/python-modules/geojson/default.nix
@@ -7,7 +7,7 @@
   unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "geojson";
   version = "3.2.0";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "geojson";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-0p8FW9alcWCSdi66wanS/F9IgO714WIRQIXvg3f9op8=";
   };
 
@@ -35,10 +35,10 @@ buildPythonPackage rec {
 
   meta = {
     homepage = "https://github.com/jazzband/geojson";
-    changelog = "https://github.com/jazzband/geojson/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/jazzband/geojson/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     description = "Python bindings and utilities for GeoJSON";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ oxzi ];
     teams = [ lib.teams.geospatial ];
   };
-}
+})
