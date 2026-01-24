From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] komika-fonts: use mkFont
Date: Sat, 24 Jan 2026 23:09:26 +0000
Message-ID: <483493.patch.ff0840c79967@nixpkgs.nixlore.dev>
In-Reply-To: <483493@nixpkgs.nixlore.dev>
References: <483493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483493/commits/ff0840c799677c9a6e91e79fd9430cf92eabc1c1
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komika-fonts/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ko/komika-fonts/package.nix b/pkgs/by-name/ko/komika-fonts/package.nix
index 76b47f9d258b..e63d16f66b2e 100644
--- a/pkgs/by-name/ko/komika-fonts/package.nix
+++ b/pkgs/by-name/ko/komika-fonts/package.nix
@@ -1,5 +1,5 @@
 {
-  stdenvNoCC,
+  mkFont,
   lib,
   fetchzip,
   variants ? [
@@ -68,17 +68,10 @@ let
         variants;
 
 in
-stdenvNoCC.mkDerivation {
+mkFont {
   pname = "komika-fonts";
   version = "0-unstable-2001-06-16";
-  sourceRoot = ".";
-
   srcs = map (variant: fetchFont fontMap.${variant}) selectedFonts;
-  installPhase = ''
-    runHook preInstall
-    install -Dm444 **/*.ttf -t $out/share/fonts/ttf
-    runHook postInstall
-  '';
 
   meta = {
     homepage = "https://pedroreina.net/apostrophiclab/";
