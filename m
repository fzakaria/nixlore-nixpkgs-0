From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio-bionic: use finalAttrs
Date: Wed, 18 Nov 2026 20:49:35 +0000
Message-ID: <590065.patch.70427225856a@nixpkgs.nixlore.dev>
In-Reply-To: <590065@nixpkgs.nixlore.dev>
References: <590065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590065/commits/70427225856a7200523f95ddc681f3b34bf56455
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio-bionic/linux.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio-bionic/linux.nix b/pkgs/by-name/lm/lmstudio-bionic/linux.nix
index 6c65f16813c4..48847abb998d 100644
--- a/pkgs/by-name/lm/lmstudio-bionic/linux.nix
+++ b/pkgs/by-name/lm/lmstudio-bionic/linux.nix
@@ -7,16 +7,14 @@
   pname,
   meta,
   stdenv,
-  lib,
   passthru,
   graphicsmagick,
 }:
 let
   src = fetchurl { inherit url hash; };
 
-  appimageContents = appimageTools.extract { inherit pname version src; };
 in
-appimageTools.wrapType2 {
+appimageTools.wrapType2 (finalAttrs: {
   inherit
     meta
     pname
@@ -33,14 +31,14 @@ appimageTools.wrapType2 {
     mkdir -p $out/share/applications
 
     # setup icons (see https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=lmstudio#n55 for how Arch solved this; approach adapted to here)
-    src_icon="${appimageContents}/bionic.png"
+    src_icon="${finalAttrs.contents}/bionic.png"
     sizes=("16x16" "32x32" "48x48" "64x64" "128x128" "256x256")
     for size in "''${sizes[@]}"; do
       install -dm755 "$out/share/icons/hicolor/$size/apps"
       gm convert "$src_icon" -resize "$size" "$out/share/icons/hicolor/$size/apps/bionic.png"
     done
 
-    install -m 444 -D ${appimageContents}/ai.elementlabs.bionic.desktop $out/share/applications/bionic.desktop
+    install -m 444 -D ${finalAttrs.contents}/ai.elementlabs.bionic.desktop $out/share/applications/bionic.desktop
 
     # Rename the main executable from lmstudio-bionic to bionic
     mv $out/bin/lmstudio-bionic $out/bin/bionic
@@ -49,8 +47,8 @@ appimageTools.wrapType2 {
       --replace-fail 'Exec=AppRun %U' 'Exec=bionic'
 
     # lms cli tool
-    install -m 755 ${appimageContents}/resources/app/.webpack-bionic/lms $out/bin/
+    install -m 755 ${finalAttrs.contents}/resources/app/.webpack-bionic/lms $out/bin/
 
     patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/bin/lms
   '';
-}
+})
