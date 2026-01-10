From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] treewide: rename all references to xorg.fontcursormisc to font-cursor-misc
Date: Sat, 10 Jan 2026 21:52:11 +0000
Message-ID: <478832.patch.79112d4455e6@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/79112d4455e60b77da69ba19427171815cec5361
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
index d1d5148e0fc4..ed66aa5fff72 100644
--- a/pkgs/by-name/xd/xdummy/package.nix
+++ b/pkgs/by-name/xd/xdummy/package.nix
@@ -2,6 +2,7 @@
   writeText,
   writeScriptBin,
   xorg,
+  font-cursor-misc,
   font-bh-lucidatypewriter-75dpi,
   font-bh-lucidatypewriter-100dpi,
   font-bh-100dpi,
@@ -37,7 +38,7 @@ let
       FontPath "${font-adobe-75dpi}/share/fonts/X11/75dpi"
       FontPath "${font-adobe-100dpi}/share/fonts/X11/100dpi"
       FontPath "${xorg.fontmiscmisc}/share/fonts/X11/misc"
-      FontPath "${xorg.fontcursormisc}/share/fonts/X11/misc"
+      FontPath "${font-cursor-misc}/share/fonts/X11/misc"
     ${lib.optionalString unfreeFonts ''
       FontPath "${font-bh-lucidatypewriter-75dpi}/share/fonts/X11/75dpi"
       FontPath "${font-bh-lucidatypewriter-100dpi}/share/fonts/X11/100dpi"
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 7beeaf6e3d7a..d5abedc90933 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  font-cursor-misc,
   font-bh-lucidatypewriter-75dpi,
   font-bh-lucidatypewriter-100dpi,
   font-bh-100dpi,
@@ -131,7 +132,7 @@ let
     freefont_ttf
     liberation_ttf
     xorg.fontmiscmisc
-    xorg.fontcursormisc
+    font-cursor-misc
   ]
   ++ lib.optionals unfreeFonts [
     font-bh-lucidatypewriter-100dpi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec29b1708e6f..320a824d6286 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3937,7 +3937,7 @@ with pkgs;
   truecrack-cuda = truecrack.override { cudaSupport = true; };
 
   turbovnc = callPackage ../tools/admin/turbovnc {
-    # fontDirectories = [ font-adobe-75dpi xorg.fontmiscmisc xorg.fontcursormisc font-bh-lucidatypewriter-75dpi ];
+    # fontDirectories = [ font-adobe-75dpi xorg.fontmiscmisc font-cursor-misc font-bh-lucidatypewriter-75dpi ];
     libjpeg_turbo = libjpeg_turbo.override { enableJava = true; };
   };
 
