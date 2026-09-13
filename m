From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yasashisa-gothic: use installFonts
Date: Sun, 13 Sep 2026 01:35:37 +0000
Message-ID: <562735.patch.57e824919004@nixpkgs.nixlore.dev>
In-Reply-To: <562735@nixpkgs.nixlore.dev>
References: <562735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562735/commits/57e824919004402f0e310f9322f951495a7588f5
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yasashisa-gothic/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ya/yasashisa-gothic/package.nix b/pkgs/by-name/ya/yasashisa-gothic/package.nix
index 81e3a2ea99e9..72781554b6dd 100644
--- a/pkgs/by-name/ya/yasashisa-gothic/package.nix
+++ b/pkgs/by-name/ya/yasashisa-gothic/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   unzrip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -18,18 +19,12 @@ stdenvNoCC.mkDerivation {
     runHook preUnpack
 
     ${lib.getExe unzrip} -O SHIFT_JIS "$src"
+    rm 07Yasashisa/IPAfont00303/ipag.ttf
 
     runHook postUnpack
   '';
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 "07Yasashisa/07やさしさゴシック.ttf" -t "$out/share/fonts/truetype"
-    install -Dm444 "07Yasashisa/その他-サポート外/OpenType/YasashisaGothic.otf" -t "$out/share/fonts/opentype"
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Free gothic style font by Fontna";
