From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yasashisa-gothic: use installFonts
Date: Tue, 08 Sep 2026 21:10:15 +0000
Message-ID: <561422.patch.53d45a3ce5ef@nixpkgs.nixlore.dev>
In-Reply-To: <561422@nixpkgs.nixlore.dev>
References: <561422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561422/commits/53d45a3ce5ef19a0f602f642881bc30aef37b7bb
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yasashisa-gothic/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ya/yasashisa-gothic/package.nix b/pkgs/by-name/ya/yasashisa-gothic/package.nix
index 81e3a2ea99e9..dfc2c2dfd2d4 100644
--- a/pkgs/by-name/ya/yasashisa-gothic/package.nix
+++ b/pkgs/by-name/ya/yasashisa-gothic/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   unzrip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -22,18 +23,11 @@ stdenvNoCC.mkDerivation {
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
-    homepage = "http://www.fontna.com/blog/379/";
+    homepage = "https://fontna.com/blog/379/";
     license = with lib.licenses; [
       ipa
       mplus
