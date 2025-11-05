From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] komika-fonts: correct meta/version, remove incorrect fonts
Date: Wed, 05 Nov 2025 04:24:28 +0000
Message-ID: <458716.patch.e10036994b83@nixpkgs.nixlore.dev>
In-Reply-To: <458716@nixpkgs.nixlore.dev>
References: <458716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458716/commits/e10036994b83d17052660fe79921973b6e5a8946
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komika-fonts/package.nix | 33 +++---------------------
 1 file changed, 3 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ko/komika-fonts/package.nix b/pkgs/by-name/ko/komika-fonts/package.nix
index c6473d2c8445..76b47f9d258b 100644
--- a/pkgs/by-name/ko/komika-fonts/package.nix
+++ b/pkgs/by-name/ko/komika-fonts/package.nix
@@ -8,11 +8,6 @@
     "poster"
     "text"
     "title"
-    "komikahuna"
-    "komikandy"
-    "komikazba"
-    "komikaze"
-    "komikazoom"
   ],
 }:
 
@@ -57,26 +52,6 @@ let
         "Referer: https://www.1001freefonts.com/komika-title.font"
       ];
     };
-    "komikahuna" = {
-      url = "https://www.1001fonts.com/download/komikahuna.zip";
-      hash = "sha256-TjGxQA3ZyIOyJUNP+MVkYiSDk9WDIDPy3d2ttWC1aoc=";
-    };
-    "komikandy" = {
-      url = "https://www.1001fonts.com/download/komikandy.zip";
-      hash = "sha256-NqpR+gM2giTHGUBYoJlO8vkzOD0ep7LzAry3nIagjLY=";
-    };
-    "komikazba" = {
-      url = "https://www.1001fonts.com/download/komikazba.zip";
-      hash = "sha256-SGJMP0OdZ/AEImN5S3QshCbWSLXO4qTjHnSQYqoy3Pc=";
-    };
-    "komikaze" = {
-      url = "https://www.1001fonts.com/download/komikaze.zip";
-      hash = "sha256-daJRwgkzL5v224KwkaGMK2FqVnfin8+8WvMTvXTkCGE=";
-    };
-    "komikazoom" = {
-      url = "https://www.1001fonts.com/download/komikazoom.zip";
-      hash = "sha256-/o2QPPPiQBkNU0XRxJyI0+5CKFEv4FKU3A5ku1zyVX4=";
-    };
 
   };
   knownFonts = lib.attrNames fontMap;
@@ -95,20 +70,18 @@ let
 in
 stdenvNoCC.mkDerivation {
   pname = "komika-fonts";
-  version = "0-unstable-2024-08-12";
+  version = "0-unstable-2001-06-16";
   sourceRoot = ".";
 
   srcs = map (variant: fetchFont fontMap.${variant}) selectedFonts;
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/share/fonts/ttf
-    mv **/*.ttf $out/share/fonts/ttf
+    install -Dm444 **/*.ttf -t $out/share/fonts/ttf
     runHook postInstall
   '';
 
   meta = {
-    homepage = "https://moorstation.org/typoasis/designers/lab/index.htm";
-    # description from archive here: http://web.archive.org/web/20030422173903fw_/http://www.hardcovermedia.com/lab/Pages/Fontpages/komikahands.html
+    homepage = "https://pedroreina.net/apostrophiclab/";
     description = "First ever comic lettering super family";
     longDescription = ''
       50 fonts, covering everything the comic artist needs when it comes to lettering. 10 text faces, 10 display faces, 10 tiling faces, 10 hand variations, 9 poster faces, and 20 balloons in a font.
