From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fonts/gdouros: fix source
Date: Thu, 26 Nov 2026 09:47:35 +0000
Message-ID: <593521.patch.d0a02942e736@nixpkgs.nixlore.dev>
In-Reply-To: <593521@nixpkgs.nixlore.dev>
References: <593521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593521/commits/d0a02942e736967917813d58dfa87b9b422df851
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[AD]: fixed typo "reBuild" ->  "preBuild"
---
 pkgs/data/fonts/gdouros/default.nix | 85 ++++++++++++-----------------
 1 file changed, 35 insertions(+), 50 deletions(-)

diff --git a/pkgs/data/fonts/gdouros/default.nix b/pkgs/data/fonts/gdouros/default.nix
index 2f369570312b..a3da7bec67ea 100644
--- a/pkgs/data/fonts/gdouros/default.nix
+++ b/pkgs/data/fonts/gdouros/default.nix
@@ -1,64 +1,46 @@
 {
   lib,
   stdenvNoCC,
-  fetchzip,
+  fetchurl,
   installFonts,
 }:
 
 let
   fonts = {
     aegan = {
-      version = "13.00";
-      file = "Aegean.zip";
-      hash = "sha256-3HmCqCMZLN6zF1N/EirQOPnHKTGHoc4aHKoZxFYTB34=";
+      pattern = "Aegean*";
       description = "Aegean";
     };
     aegyptus = {
-      version = "13.00";
-      file = "Aegyptus.zip";
-      hash = "sha256-SSAK707xhpsUTq8tSBcrzNGunCYad58amtCqAWuevnY=";
+      pattern = "Aegyptus*";
       description = "Egyptian Hieroglyphs, Coptic, Meroitic";
     };
     akkadian = {
-      version = "13.00";
-      file = "Akkadian.zip";
-      hash = "sha256-wXiDYyfujAs6fklOCqXq7Ms7wP5RbPlpNVwkUy7CV4k=";
+      pattern = "Akkadian*";
       description = "Sumero-Akkadian Cuneiform";
     };
     assyrian = {
-      version = "13.00";
-      file = "Assyrian.zip";
-      hash = "sha256-CZj1sc89OexQ0INb7pbEu5GfE/w2E5JmhjT8cosoLSg=";
-      description = "Neo-Assyrian in Unicode with OpenType";
+      pattern = "Assyrian*";
+      description = "Neo-Assyrian in Unicode";
     };
     eemusic = {
-      version = "13.00";
-      file = "EEMusic.zip";
-      hash = "sha256-LxOcQOPEImw0wosxJotbOJRbe0qlK5dR+kazuhm99Kg=";
+      pattern = "Musica*";
       description = "Byzantine Musical Notation in Unicode with OpenType";
     };
     maya = {
-      version = "13.00";
-      file = "Maya%20Hieroglyphs.zip";
-      hash = "sha256-PAwF1lGqm6XVf4NQCA8AFLGU40N0Xsn5Q8x9ikHJDhY=";
+      pattern = "Maya*";
       description = "Maya Hieroglyphs";
     };
     symbola = {
-      version = "13.00";
-      file = "Symbola.zip";
-      hash = "sha256-TsHWmzkEyMa8JOZDyjvk7PDhm239oH/FNllizNFf398=";
+      pattern = "Symbola*";
       description = "Basic Latin, Greek, Cyrillic and many Symbol blocks of Unicode";
     };
     textfonts = {
-      version = "13.00";
-      file = "Textfonts.zip";
-      hash = "sha256-7S3NiiyDvyYoDrLPt2z3P9bEEFOEZACv2sIHG1Tn6yI=";
+      pattern = "Aroania* Anaktoria* Alexander* Avdira* Asea*";
       description = "Aroania, Anaktoria, Alexander, Avdira and Asea";
     };
     unidings = {
-      version = "13.00";
-      file = "Unidings.zip";
-      hash = "sha256-WUY+Ylphep6WuzqLQ3Owv+vK5Yuu/aAkn4GOFXL0uQY=";
+      pattern = "Unidings*";
       description = "Glyphs and Icons for blocks of The Unicode Standard";
     };
   };
@@ -66,35 +48,38 @@ let
   mkpkg =
     pname:
     {
-      version,
-      file,
-      hash,
+      pattern,
       description,
     }:
-    stdenvNoCC.mkDerivation {
-      inherit pname version;
-
-      src = fetchzip {
-        url = "https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/${file}";
-        stripRoot = false;
-        inherit hash;
+    stdenvNoCC.mkDerivation (finalAttrs: {
+      inherit pname;
+      version = "2.60";
+      # The font author no longer makes these fonts readily available from their website. Instead, obtain a copy archived on Launchpad from when the fonts were available with a free license.
+      src = fetchurl {
+        url = "https://launchpad.net/ubuntu/+archive/primary/+files/ttf-ancient-fonts_${finalAttrs.version}.orig.tar.xz";
+        hash = "sha256-B3z/EUPwd/A4ZMC/aBz6+alKmR3bLVINqs/x+Sz2pUs=";
       };
 
-      nativeBuildInputs = [ installFonts ];
-
-      postInstall = ''
-        install -Dm644 *.{odt,ods,pdf,xlsx} -t "$out/share/doc/${pname}" || true  # install docs if any
+      # Remove all files except selected
+      buildPhase = ''
+        runHook preBuild
+        mkdir keep
+        cp ${pattern} keep
+        find . -type f -delete -maxdepth 1
+        ls keep
+        runHook postBuild
       '';
 
+      nativeBuildInputs = [ installFonts ];
+
       meta = {
         inherit description;
-        # see https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Docs/License.pdf
-        # quite draconian: non-commercial, no modifications,
-        # no redistribution, "a single instantiation and no
-        # network installation"
-        license = lib.licenses.unfree;
-        homepage = "https://web.archive.org/web/20221006174450/https://dn-works.com/ufas/";
+        license = lib.licenses.mkLicense {
+          shortName = "dourosFreeFont";
+          url = "https://metadata.ftp-master.debian.org/changelogs//main/t/ttf-ancient-fonts/ttf-ancient-fonts_2.60-5_copyright";
+        };
+        homepage = "https://dn-works.com/ufas/";
       };
-    };
+    });
 in
 lib.mapAttrs mkpkg fonts
