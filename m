From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libbluray: use finalAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 22:04:08 +0000
Message-ID: <593880.patch.892166b2c0ba@nixpkgs.nixlore.dev>
In-Reply-To: <593880@nixpkgs.nixlore.dev>
References: <593880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593880/commits/892166b2c0baa915155eb4c5121d8f81cc4ad21e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbluray/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
index cc3e1da48ca4..07abce872d2c 100644
--- a/pkgs/by-name/li/libbluray/package.nix
+++ b/pkgs/by-name/li/libbluray/package.nix
@@ -20,6 +20,7 @@
   withFonts ? true,
   freetype,
   libbluray-full, # Used for tests
+  testers,
 }:
 
 let
@@ -34,12 +35,12 @@ let
     jdk = jdk21;
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libbluray";
   version = "1.4.1";
 
   src = fetchurl {
-    url = "https://get.videolan.org/libbluray/${version}/libbluray-${version}.tar.xz";
+    url = "https://get.videolan.org/libbluray/${finalAttrs.version}/libbluray-${finalAttrs.version}.tar.xz";
     hash = "sha256-drXcQAl/KNyk67AJyY7VEyGyknRT91zHLPdKzQm59Ek=";
   };
 
@@ -86,6 +87,7 @@ stdenv.mkDerivation rec {
     tests = {
       # Verify the "full" package when verifying changes to this package
       inherit libbluray-full;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
   };
 
@@ -98,5 +100,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl21;
     maintainers = [ lib.maintainers.amarshall ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libbluray" ];
   };
-}
+})
