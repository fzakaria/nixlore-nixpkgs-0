From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] comic-neue: use installFonts hook
Date: Sun, 07 Jun 2026 18:49:43 +0000
Message-ID: <529223.patch.c4fb05f2cac0@nixpkgs.nixlore.dev>
In-Reply-To: <529223@nixpkgs.nixlore.dev>
References: <529223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529223/commits/c4fb05f2cac0d1b3213576d308df4b61db40df1d
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comic-neue/package.nix | 29 +++++++++++++-------------
 1 file changed, 15 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/co/comic-neue/package.nix b/pkgs/by-name/co/comic-neue/package.nix
index 659b5197c0cc..419e268d0443 100644
--- a/pkgs/by-name/co/comic-neue/package.nix
+++ b/pkgs/by-name/co/comic-neue/package.nix
@@ -2,27 +2,28 @@
   lib,
   stdenv,
   fetchzip,
+  installFonts,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "comic-neue";
   version = "2.51";
 
+  outputs = [
+    "out"
+    "webfont"
+    "doc"
+  ];
+
   src = fetchzip {
-    url = "https://github.com/crozynski/comicneue/releases/download/${version}/comicneue-master.zip";
+    url = "https://github.com/crozynski/comicneue/releases/download/${finalAttrs.version}/comicneue-master.zip";
     hash = "sha256-Xkw+Yd36ffptKsS8RSEP9BPX6eQI7TZn2NgU49rdo80=";
   };
 
-  installPhase = ''
-    mkdir -pv $out/share/{doc/${pname}-${version},fonts/{opentype,truetype,WOFF,WOFF2}}
-    cp -v {FONTLOG,OFL-FAQ,OFL}.txt $out/share/doc/
-    cp -v Booklet-ComicNeue.pdf $out/share/doc/
-    cp -v Fonts/OTF/ComicNeue-Angular/*.otf $out/share/fonts/opentype
-    cp -v Fonts/OTF/ComicNeue/*.otf $out/share/fonts/opentype
-    cp -v Fonts/TTF/ComicNeue-Angular/*.ttf $out/share/fonts/truetype
-    cp -v Fonts/TTF/ComicNeue/*.ttf $out/share/fonts/truetype
-    cp -v Fonts/WebFonts/*.woff $out/share/fonts/WOFF
-    cp -v Fonts/WebFonts/*.woff2 $out/share/fonts/WOFF2
+  nativeBuildInputs = [ installFonts ];
+
+  postInstall = ''
+    install -m644 -Dt $doc/share/doc/${finalAttrs.pname}-${finalAttrs.version} {FONTLOG,OFL-FAQ,OFL}.txt Booklet-ComicNeue.pdf
   '';
 
   meta = {
@@ -37,6 +38,6 @@ stdenv.mkDerivation rec {
     '';
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ pancaek ];
   };
-}
+})
