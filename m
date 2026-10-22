From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] arphic-ukai: use installFonts
Date: Thu, 22 Oct 2026 12:10:02 +0000
Message-ID: <577343.patch.57ec26f21de1@nixpkgs.nixlore.dev>
In-Reply-To: <577343@nixpkgs.nixlore.dev>
References: <577343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577343/commits/57ec26f21de147541d08a308bbdf976e14bbde34
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arphic-ukai/package.nix | 31 ++++++++-----------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ar/arphic-ukai/package.nix b/pkgs/by-name/ar/arphic-ukai/package.nix
index ec53366cda52..4c54548eab87 100644
--- a/pkgs/by-name/ar/arphic-ukai/package.nix
+++ b/pkgs/by-name/ar/arphic-ukai/package.nix
@@ -1,40 +1,29 @@
 {
   lib,
   stdenvNoCC,
-  fetchurl,
-  mkfontdir,
-  mkfontscale,
+  fetchzip,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "arphic-ukai";
   version = "0.2.20080216.2";
 
-  src = fetchurl {
-    url = "mirror://ubuntu/pool/main/f/fonts-arphic-ukai/fonts-arphic-ukai_${version}.orig.tar.bz2";
-    hash = "sha256-tJaNc1GfT4dH6FVI+4XSG2Zdob8bqQCnxJmXbmqK49I=";
+  src = fetchzip {
+    url = "mirror://ubuntu/pool/main/f/fonts-arphic-ukai/fonts-arphic-ukai_${finalAttrs.version}.orig.tar.bz2";
+    hash = "sha256-GS1ek0rmxykTfNZR3muieS5e4O7nWnwnhb7KJZ/8YT8=";
   };
 
   nativeBuildInputs = [
-    mkfontscale
-    mkfontdir
+    installFonts
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D -v ukai.ttc $out/share/fonts/truetype/arphic-ukai.ttc
-    cd $out/share/fonts
-    mkfontdir
-    mkfontscale
-
-    runHook postInstall
-  '';
+  strictDeps = true;
+  __structuredAttrs = true;
 
   meta = {
     description = "CJK Unicode font Kai style";
     homepage = "https://www.freedesktop.org/wiki/Software/CJKUnifonts/";
-
     license = lib.licenses.arphicpl;
     maintainers = with lib.maintainers; [
       changlinli
@@ -42,4 +31,4 @@ stdenvNoCC.mkDerivation rec {
     ];
     platforms = lib.platforms.all;
   };
-}
+})
