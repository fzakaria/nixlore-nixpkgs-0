From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] comic-neue: use installFonts hook
Date: Mon, 23 Mar 2026 18:51:44 +0000
Message-ID: <502765.patch.0b84fbbc359f@nixpkgs.nixlore.dev>
In-Reply-To: <502765@nixpkgs.nixlore.dev>
References: <502765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502765/commits/0b84fbbc359f06fbe1e932dc164ecf0d170f7038
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comic-neue/package.nix | 23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/co/comic-neue/package.nix b/pkgs/by-name/co/comic-neue/package.nix
index 659b5197c0cc..c57c3661b2a9 100644
--- a/pkgs/by-name/co/comic-neue/package.nix
+++ b/pkgs/by-name/co/comic-neue/package.nix
@@ -2,27 +2,32 @@
   lib,
   stdenv,
   fetchzip,
+  installFonts,
 }:
 
 stdenv.mkDerivation rec {
   pname = "comic-neue";
   version = "2.51";
 
+  outputs = [
+    "out"
+    "webfont"
+    "doc"
+  ];
+
   src = fetchzip {
     url = "https://github.com/crozynski/comicneue/releases/download/${version}/comicneue-master.zip";
     hash = "sha256-Xkw+Yd36ffptKsS8RSEP9BPX6eQI7TZn2NgU49rdo80=";
   };
 
+  nativeBuildInputs = [ installFonts ];
+
   installPhase = ''
-    mkdir -pv $out/share/{doc/${pname}-${version},fonts/{opentype,truetype,WOFF,WOFF2}}
-    cp -v {FONTLOG,OFL-FAQ,OFL}.txt $out/share/doc/
-    cp -v Booklet-ComicNeue.pdf $out/share/doc/
-    cp -v Fonts/OTF/ComicNeue-Angular/*.otf $out/share/fonts/opentype
-    cp -v Fonts/OTF/ComicNeue/*.otf $out/share/fonts/opentype
-    cp -v Fonts/TTF/ComicNeue-Angular/*.ttf $out/share/fonts/truetype
-    cp -v Fonts/TTF/ComicNeue/*.ttf $out/share/fonts/truetype
-    cp -v Fonts/WebFonts/*.woff $out/share/fonts/WOFF
-    cp -v Fonts/WebFonts/*.woff2 $out/share/fonts/WOFF2
+    runHook preInstall
+
+    install -m644 -Dt $doc/share/doc/ {FONTLOG,OFL-FAQ,OFL}.txt Booklet-ComicNeue.pdf
+
+    runHook postInstall
   '';
 
   meta = {
