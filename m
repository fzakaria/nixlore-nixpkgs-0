From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] unigine-sanctuary: modernize derivation
Date: Mon, 16 Mar 2026 16:09:13 +0000
Message-ID: <500442.patch.5d01ea9c8137@nixpkgs.nixlore.dev>
In-Reply-To: <500442@nixpkgs.nixlore.dev>
References: <500442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500442/commits/5d01ea9c81373b717ff30b92492c67144673909a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unigine-sanctuary/package.nix | 30 +++++++++----------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/un/unigine-sanctuary/package.nix b/pkgs/by-name/un/unigine-sanctuary/package.nix
index ce3eaecef54a..92ababdaffc7 100644
--- a/pkgs/by-name/un/unigine-sanctuary/package.nix
+++ b/pkgs/by-name/un/unigine-sanctuary/package.nix
@@ -4,13 +4,13 @@
   pkgsi686Linux,
 }:
 
-pkgsi686Linux.stdenv.mkDerivation rec {
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
   pname = "unigine-sanctuary";
   version = "2.3";
 
   src = fetchurl {
-    url = "https://assets.unigine.com/d/Unigine_Sanctuary-${version}.run";
-    sha256 = "sha256-KKi70ctkEm+tx0kjBMWVKMLDrJ1TsPH+CKLDMXA6OdU=";
+    url = "https://assets.unigine.com/d/Unigine_Sanctuary-${finalAttrs.version}.run";
+    hash = "sha256-KKi70ctkEm+tx0kjBMWVKMLDrJ1TsPH+CKLDMXA6OdU=";
   };
 
   libPath = lib.makeLibraryPath [
@@ -20,31 +20,31 @@ pkgsi686Linux.stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
-    bash $src --target ${pname}-${version}
+    bash $src --target unigine-sanctuary-${finalAttrs.version}
 
-    install -D -m 0755 ${pname}-${version}/bin/libUnigine_x86.so $out/lib/unigine/sanctuary/bin/libUnigine_x86.so
-    install -D -m 0755 ${pname}-${version}/bin/Sanctuary $out/lib/unigine/sanctuary/bin/Sanctuary
-    install -D -m 0755 ${pname}-${version}/1024x768_windowed.sh $out/bin/Sanctuary
+    install -D -m 0755 unigine-sanctuary-${finalAttrs.version}/bin/libUnigine_x86.so $out/lib/unigine/sanctuary/bin/libUnigine_x86.so
+    install -D -m 0755 unigine-sanctuary-${finalAttrs.version}/bin/Sanctuary $out/lib/unigine/sanctuary/bin/Sanctuary
+    install -D -m 0755 unigine-sanctuary-${finalAttrs.version}/1024x768_windowed.sh $out/bin/Sanctuary
 
-    cp -R ${pname}-${version}/data $out/lib/unigine/sanctuary
+    cp -R unigine-sanctuary-${finalAttrs.version}/data $out/lib/unigine/sanctuary
 
     wrapProgram $out/bin/Sanctuary \
-      --prefix LD_LIBRARY_PATH : ${libPath}:$out/lib/unigine/sanctuary/bin \
+      --prefix LD_LIBRARY_PATH : ${finalAttrs.libPath}:$out/lib/unigine/sanctuary/bin \
       --run "cd $out/lib/unigine/sanctuary"
 
     convert -size 256x256 xc:Transparent -define gradient:center="128,128" -define gradient:vector="128,128 128,128" \
       -define gradient:radii="128,128" -fill radial-gradient:'rgb(164,0,0)-rgb(67,1,3)' \
-      -draw "roundRectangle 0,0 256,256 50,50" ${pname}-${version}/icon.png
-    convert ${pname}-${version}/icon.png -size 181.991x181.991 -font ${pkgsi686Linux.liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf \
+      -draw "roundRectangle 0,0 256,256 50,50" unigine-sanctuary-${finalAttrs.version}/icon.png
+    convert unigine-sanctuary-${finalAttrs.version}/icon.png -size 181.991x181.991 -font ${pkgsi686Linux.liberation_ttf}/share/fonts/truetype/LiberationSans-Regular.ttf \
       -pointsize 181.991 -define gradient:center="128,128" -define gradient:vector="128,128 128,128" \
       -define gradient:radii="46.6974,46.6974" -fill radial-gradient:'rgb(249,197,46)-rgb(218,144,31)' \
-      -stroke none -strokewidth 4.54977 -draw 'text 69.3061,194.247 "S"' ${pname}-${version}/icon.png
+      -stroke none -strokewidth 4.54977 -draw 'text 69.3061,194.247 "S"' unigine-sanctuary-${finalAttrs.version}/icon.png
 
     for RES in 16 24 32 48 64 128 256; do
       mkdir -p $out/share/icons/hicolor/"$RES"x"$RES"/apps
-      convert ${pname}-${version}/icon.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/Sanctuary.png
+      convert unigine-sanctuary-${finalAttrs.version}/icon.png -resize "$RES"x"$RES" $out/share/icons/hicolor/"$RES"x"$RES"/apps/Sanctuary.png
     done
-    convert ${pname}-${version}/icon.png -resize 128x128 $out/share/icons/Sanctuary.png
+    convert unigine-sanctuary-${finalAttrs.version}/icon.png -resize 128x128 $out/share/icons/Sanctuary.png
 
     runHook postInstall
   '';
@@ -88,4 +88,4 @@ pkgsi686Linux.stdenv.mkDerivation rec {
     ];
     mainProgram = "Sanctuary";
   };
-}
+})
