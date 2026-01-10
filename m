From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] treewide: rename all references to xorg.xmodmap to xmodmap
Date: Sat, 10 Jan 2026 21:51:48 +0000
Message-ID: <478832.patch.f7f0fe32e8b5@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/f7f0fe32e8b5f1e0405322906993dd670735567c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 nixos/modules/services/networking/x2goserver.nix | 2 +-
 pkgs/by-name/su/surf-display/package.nix         | 4 ++--
 pkgs/by-name/x2/x2goserver/package.nix           | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix              | 5 +++--
 pkgs/by-name/xs/xscast/package.nix               | 3 ++-
 5 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/x2goserver.nix b/nixos/modules/services/networking/x2goserver.nix
index 52bf7b25ea5f..1eaeddda4dc8 100644
--- a/nixos/modules/services/networking/x2goserver.nix
+++ b/nixos/modules/services/networking/x2goserver.nix
@@ -166,7 +166,7 @@ in
         "L+ /usr/local/bin/sed - - - - ${gnused}/bin/sed"
         "L+ /usr/local/bin/setsid - - - - ${util-linux}/bin/setsid"
         "L+ /usr/local/bin/xrandr - - - - ${xorg.xrandr}/bin/xrandr"
-        "L+ /usr/local/bin/xmodmap - - - - ${xorg.xmodmap}/bin/xmodmap"
+        "L+ /usr/local/bin/xmodmap - - - - ${xmodmap}/bin/xmodmap"
       ];
 
     systemd.services.x2goserver = {
diff --git a/pkgs/by-name/su/surf-display/package.nix b/pkgs/by-name/su/surf-display/package.nix
index a395d8a8519e..83aced3a52a7 100644
--- a/pkgs/by-name/su/surf-display/package.nix
+++ b/pkgs/by-name/su/surf-display/package.nix
@@ -8,7 +8,7 @@
   matchbox,
   xdotool,
   unclutter,
-  xorg,
+  xmodmap,
   xkbutils,
   pulseaudio,
   xprintidle-ng,
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     pulseaudio
     xprintidle-ng
     xdotool
-    xorg.xmodmap
+    xmodmap
     xkbutils
     unclutter
   ];
diff --git a/pkgs/by-name/x2/x2goserver/package.nix b/pkgs/by-name/x2/x2goserver/package.nix
index aa76aad286b0..11025444c5f0 100644
--- a/pkgs/by-name/x2/x2goserver/package.nix
+++ b/pkgs/by-name/x2/x2goserver/package.nix
@@ -15,6 +15,7 @@
   gnugrep,
   findutils,
   xorg,
+  xmodmap,
   xkbcomp,
   xinit,
   xauth,
@@ -93,7 +94,7 @@ let
     xauth
     xinit
     xorg.xrandr
-    xorg.xmodmap
+    xmodmap
     xorg.xwininfo
     xorg.fontutil
     xkbcomp
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 35c458192491..35399142783e 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xmodmap,
   xmessage,
   xlsclients,
   xlsatoms,
@@ -182,7 +183,7 @@ let
     xlsatoms
     xlsclients
     xmessage
-    xorg.xmodmap
+    xmodmap
     xorg.xpr
     xorg.xprop
     xorg.xrandr
@@ -243,7 +244,7 @@ stdenv.mkDerivation {
 
     substituteInPlace $out/etc/X11/xinit/xinitrc \
       --replace ${xinit} $out \
-      --replace xmodmap ${xorg.xmodmap}/bin/xmodmap \
+      --replace xmodmap ${xmodmap}/bin/xmodmap \
       --replace xrdb ${xorg.xrdb}/bin/xrdb
 
     mkdir -p $out/etc/X11/xinit/xinitrc.d
diff --git a/pkgs/by-name/xs/xscast/package.nix b/pkgs/by-name/xs/xscast/package.nix
index 2e73ac18521b..7de0c50a1435 100644
--- a/pkgs/by-name/xs/xscast/package.nix
+++ b/pkgs/by-name/xs/xscast/package.nix
@@ -7,6 +7,7 @@
   imagemagick,
   dzen2,
   xorg,
+  xmodmap,
   xinput,
 }:
 
@@ -37,7 +38,7 @@ stdenv.mkDerivation {
           dzen2
           xorg.xwininfo
           xinput
-          xorg.xmodmap
+          xmodmap
           imagemagick
         ]
       }
