From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] arphic-uming: use installFonts
Date: Thu, 22 Oct 2026 12:10:03 +0000
Message-ID: <577343.patch.3a35cbacce61@nixpkgs.nixlore.dev>
In-Reply-To: <577343@nixpkgs.nixlore.dev>
References: <577343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577343/commits/3a35cbacce6119e0b1609f4a4bdb1e345617b1e3
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arphic-uming/package.nix | 31 ++++++++----------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ar/arphic-uming/package.nix b/pkgs/by-name/ar/arphic-uming/package.nix
index c9df26bd895a..2f406908d58f 100644
--- a/pkgs/by-name/ar/arphic-uming/package.nix
+++ b/pkgs/by-name/ar/arphic-uming/package.nix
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
   pname = "arphic-uming";
   version = "0.2.20080216.2";
 
-  src = fetchurl {
-    url = "mirror://ubuntu/pool/main/f/fonts-arphic-uming/fonts-arphic-uming_${version}.orig.tar.bz2";
-    hash = "sha256-48GeBOp6VltKz/bx5CSAhNLhB1LjBb991sdugIYNwds=";
+  src = fetchzip {
+    url = "mirror://ubuntu/pool/main/f/fonts-arphic-uming/fonts-arphic-uming_${finalAttrs.version}.orig.tar.bz2";
+    hash = "sha256-icAofajFV1WcgxG+cHu5y8IF5vTtJ8ryx74SYsIVw4I=";
   };
 
   nativeBuildInputs = [
-    mkfontscale
-    mkfontdir
+    installFonts
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D -v uming.ttc $out/share/fonts/truetype/arphic-uming.ttc
-    cd $out/share/fonts
-    mkfontdir
-    mkfontscale
-
-    runHook postInstall
-  '';
+  strictDeps = true;
+  __structuredAttrs = true;
 
   meta = {
     description = "CJK Unicode font Ming style";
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
