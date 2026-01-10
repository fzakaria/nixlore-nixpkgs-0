From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] treewide: rename all references to xorg.fontbh100dpi to font-bh-100dpi
Date: Sat, 10 Jan 2026 21:52:07 +0000
Message-ID: <478832.patch.187935bab3d8@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/187935bab3d87ad45cb40cba25439920c8d7b250
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/x3/x3270/package.nix   | 4 ++--
 pkgs/by-name/xd/xdummy/package.nix  | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index d31fe102272f..6b64428b11e7 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -13,7 +13,7 @@
   mkfontscale,
   font-adobe-100dpi,
   font-adobe-utopia-100dpi,
-  fontbh100dpi,
+  font-bh-100dpi,
   fontbhlucidatypewriter100dpi,
   fontbitstream100dpi,
   tcl,
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkfontscale
     font-adobe-100dpi
     font-adobe-utopia-100dpi
-    fontbh100dpi
+    font-bh-100dpi
     fontbhlucidatypewriter100dpi
     fontbitstream100dpi
     tcl
diff --git a/pkgs/by-name/xd/xdummy/package.nix b/pkgs/by-name/xd/xdummy/package.nix
index 71d2f029c953..d36b46a15963 100644
--- a/pkgs/by-name/xd/xdummy/package.nix
+++ b/pkgs/by-name/xd/xdummy/package.nix
@@ -2,6 +2,7 @@
   writeText,
   writeScriptBin,
   xorg,
+  font-bh-100dpi,
   font-adobe-75dpi,
   font-adobe-100dpi,
   xkeyboard_config,
@@ -38,7 +39,7 @@ let
     ${lib.optionalString unfreeFonts ''
       FontPath "${xorg.fontbhlucidatypewriter75dpi}/share/fonts/X11/75dpi"
       FontPath "${xorg.fontbhlucidatypewriter100dpi}/share/fonts/X11/100dpi"
-      FontPath "${xorg.fontbh100dpi}/share/fonts/X11/100dpi"
+      FontPath "${font-bh-100dpi}/share/fonts/X11/100dpi"
     ''}
     EndSection
 
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 80dd9d9e7abe..57a0104a47f8 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  font-bh-100dpi,
   xwud,
   xwininfo,
   xwd,
@@ -133,7 +134,7 @@ let
   ++ lib.optionals unfreeFonts [
     xorg.fontbhlucidatypewriter100dpi
     xorg.fontbhlucidatypewriter75dpi
-    xorg.fontbh100dpi
+    font-bh-100dpi
   ]
   ++ extraFontDirs;
   fontsConf = makeFontsConf {
