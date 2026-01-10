From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] treewide: rename all references to xorg.fontbhlucidatypewriter75dpi to font-bh-lucidatypewriter-75dpi
Date: Sat, 10 Jan 2026 21:52:09 +0000
Message-ID: <478832.patch.ec73e6134aec@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/ec73e6134aecc38a4c3bd901955bd0efd348809d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xd/xdummy/package.nix  | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 pkgs/top-level/all-packages.nix     | 2 +-
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdummy/package.nix b/pkgs/by-name/xd/xdummy/package.nix
index 0a0f75d59b8e..d1d5148e0fc4 100644
--- a/pkgs/by-name/xd/xdummy/package.nix
+++ b/pkgs/by-name/xd/xdummy/package.nix
@@ -2,6 +2,7 @@
   writeText,
   writeScriptBin,
   xorg,
+  font-bh-lucidatypewriter-75dpi,
   font-bh-lucidatypewriter-100dpi,
   font-bh-100dpi,
   font-adobe-75dpi,
@@ -38,7 +39,7 @@ let
       FontPath "${xorg.fontmiscmisc}/share/fonts/X11/misc"
       FontPath "${xorg.fontcursormisc}/share/fonts/X11/misc"
     ${lib.optionalString unfreeFonts ''
-      FontPath "${xorg.fontbhlucidatypewriter75dpi}/share/fonts/X11/75dpi"
+      FontPath "${font-bh-lucidatypewriter-75dpi}/share/fonts/X11/75dpi"
       FontPath "${font-bh-lucidatypewriter-100dpi}/share/fonts/X11/100dpi"
       FontPath "${font-bh-100dpi}/share/fonts/X11/100dpi"
     ''}
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 44b7f784ae9d..7beeaf6e3d7a 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  font-bh-lucidatypewriter-75dpi,
   font-bh-lucidatypewriter-100dpi,
   font-bh-100dpi,
   xwud,
@@ -134,7 +135,7 @@ let
   ]
   ++ lib.optionals unfreeFonts [
     font-bh-lucidatypewriter-100dpi
-    xorg.fontbhlucidatypewriter75dpi
+    font-bh-lucidatypewriter-75dpi
     font-bh-100dpi
   ]
   ++ extraFontDirs;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9626d5874299..ec29b1708e6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3937,7 +3937,7 @@ with pkgs;
   truecrack-cuda = truecrack.override { cudaSupport = true; };
 
   turbovnc = callPackage ../tools/admin/turbovnc {
-    # fontDirectories = [ font-adobe-75dpi xorg.fontmiscmisc xorg.fontcursormisc xorg.fontbhlucidatypewriter75dpi ];
+    # fontDirectories = [ font-adobe-75dpi xorg.fontmiscmisc xorg.fontcursormisc font-bh-lucidatypewriter-75dpi ];
     libjpeg_turbo = libjpeg_turbo.override { enableJava = true; };
   };
 
