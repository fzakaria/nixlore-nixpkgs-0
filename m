From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shapelib: modernize
Date: Tue, 10 Nov 2026 03:46:14 +0000
Message-ID: <585899.patch.6a29fab75330@nixpkgs.nixlore.dev>
In-Reply-To: <585899@nixpkgs.nixlore.dev>
References: <585899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585899/commits/6a29fab75330d56dca405d65e666c1024f8b3a15
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sh/shapelib/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sh/shapelib/package.nix b/pkgs/by-name/sh/shapelib/package.nix
index 547a4f7da724..b5b959683dbf 100644
--- a/pkgs/by-name/sh/shapelib/package.nix
+++ b/pkgs/by-name/sh/shapelib/package.nix
@@ -2,14 +2,18 @@
   lib,
   stdenv,
   fetchurl,
+  pkgConfigCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "shapelib";
   version = "1.6.3";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "https://download.osgeo.org/shapelib/shapelib-${version}.tar.gz";
+    url = "https://download.osgeo.org/shapelib/shapelib-${finalAttrs.version}.tar.gz";
     hash = "sha256-P/Xq0Yym0v4knw6As2HhrWeCFlEVJo7UpYx4CmDB4Os=";
   };
 
@@ -18,11 +22,19 @@ stdenv.mkDerivation rec {
     patchShebangs tests contrib/tests
   '';
 
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [ "shapelib" ];
+  doInstallCheck = true;
+
   meta = {
     description = "C Library for reading, writing and updating ESRI Shapefiles";
     homepage = "http://shapelib.maptools.org/";
-    license = lib.licenses.gpl2;
+    license = with lib.licenses; [
+      mit
+      lgpl2Plus
+    ];
     teams = [ lib.teams.geospatial ];
     changelog = "http://shapelib.maptools.org/release.html";
+    pkgConfigModules = [ "shapelib" ];
   };
-}
+})
