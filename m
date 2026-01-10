From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] treewide: rename all references to xorg.fontmiscmisc to font-misc-misc
Date: Sat, 10 Jan 2026 21:52:12 +0000
Message-ID: <478832.patch.bd7e1f949b71@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/bd7e1f949b71441a5e27c520221024cf75017044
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
index ed66aa5fff72..39180e02ae9a 100644
--- a/pkgs/by-name/xd/xdummy/package.nix
+++ b/pkgs/by-name/xd/xdummy/package.nix
@@ -2,6 +2,7 @@
   writeText,
   writeScriptBin,
   xorg,
+  font-misc-misc,
   font-cursor-misc,
   font-bh-lucidatypewriter-75dpi,
   font-bh-lucidatypewriter-100dpi,
@@ -37,7 +38,7 @@ let
       XkbDir "${xkeyboard_config}/share/X11/xkb"
       FontPath "${font-adobe-75dpi}/share/fonts/X11/75dpi"
       FontPath "${font-adobe-100dpi}/share/fonts/X11/100dpi"
-      FontPath "${xorg.fontmiscmisc}/share/fonts/X11/misc"
+      FontPath "${font-misc-misc}/share/fonts/X11/misc"
       FontPath "${font-cursor-misc}/share/fonts/X11/misc"
     ${lib.optionalString unfreeFonts ''
       FontPath "${font-bh-lucidatypewriter-75dpi}/share/fonts/X11/75dpi"
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index d5abedc90933..e89650065ab5 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  font-misc-misc,
   font-cursor-misc,
   font-bh-lucidatypewriter-75dpi,
   font-bh-lucidatypewriter-100dpi,
@@ -131,7 +132,7 @@ let
     ttf_bitstream_vera
     freefont_ttf
     liberation_ttf
-    xorg.fontmiscmisc
+    font-misc-misc
     font-cursor-misc
   ]
   ++ lib.optionals unfreeFonts [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 320a824d6286..bbf3f1252d8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3937,7 +3937,7 @@ with pkgs;
   truecrack-cuda = truecrack.override { cudaSupport = true; };
 
   turbovnc = callPackage ../tools/admin/turbovnc {
-    # fontDirectories = [ font-adobe-75dpi xorg.fontmiscmisc font-cursor-misc font-bh-lucidatypewriter-75dpi ];
+    # fontDirectories = [ font-adobe-75dpi font-misc-misc font-cursor-misc font-bh-lucidatypewriter-75dpi ];
     libjpeg_turbo = libjpeg_turbo.override { enableJava = true; };
   };
 
