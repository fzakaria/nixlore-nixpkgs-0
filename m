From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ffado: enable structuredAttrs, modernize
Date: Thu, 10 Dec 2026 11:43:48 +0000
Message-ID: <600305.patch.d2145fdf0880@nixpkgs.nixlore.dev>
In-Reply-To: <600305@nixpkgs.nixlore.dev>
References: <600305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600305/commits/d2145fdf08806b3840e3c16842be3492431f64cf
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ff/ffado/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ff/ffado/package.nix b/pkgs/by-name/ff/ffado/package.nix
index 3f2c8adfb0ca..5510ce51ad94 100644
--- a/pkgs/by-name/ff/ffado/package.nix
+++ b/pkgs/by-name/ff/ffado/package.nix
@@ -17,6 +17,7 @@
   withMixer ? false,
   qt5,
   udevCheckHook,
+  testers,
 }:
 
 let
@@ -34,7 +35,7 @@ let
     )
   );
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "ffado";
   version = "2.5.0";
 
@@ -45,13 +46,13 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "https://www.ffado.org/files/libffado-${version}.tgz";
+    url = "https://www.ffado.org/files/libffado-${finalAttrs.version}.tgz";
     hash = "sha256-JcEtk9U5iPPK+ZZSNu03nxZ6vePqTMYzsTTuYlTYfKE=";
   };
 
   prePatch = ''
     substituteInPlace ./support/tools/ffado-diag.in \
-      --replace /lib/modules/ "/run/booted-system/kernel-modules/lib/modules/"
+      --replace-fail /lib/modules/ "/run/booted-system/kernel-modules/lib/modules/"
 
     # prevent build tools from leaking into closure
     substituteInPlace support/tools/SConscript --replace-fail \
@@ -117,11 +118,14 @@ stdenv.mkDerivation rec {
   dontWrapQtApps = true;
   strictDeps = true;
   doInstallCheck = true;
+  __structuredAttrs = true;
 
   preFixup = lib.optionalString withMixer ''
     wrapQtApp "$bin/bin/ffado-mixer"
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     homepage = "http://www.ffado.org";
     description = "FireWire audio drivers";
@@ -130,5 +134,6 @@ stdenv.mkDerivation rec {
       michojel
     ];
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "libffado" ];
   };
-}
+})
