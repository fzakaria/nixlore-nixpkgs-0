From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] treewide: rename all references to xorg.setxkbmap to setxkbmap
Date: Sat, 10 Jan 2026 21:51:23 +0000
Message-ID: <478832.patch.dbba52eaf0d6@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/dbba52eaf0d664fc1caae9bd0c05b297cb2d975b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/window-managers/i3/default.nix      | 3 ++-
 pkgs/by-name/lu/lutris-unwrapped/package.nix          | 3 ++-
 pkgs/by-name/x2/x2goserver/package.nix                | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix                   | 3 ++-
 pkgs/development/python-modules/py3status/default.nix | 3 ++-
 5 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
index 16cf3b8c1a90..a414447554d6 100644
--- a/pkgs/applications/window-managers/i3/default.nix
+++ b/pkgs/applications/window-managers/i3/default.nix
@@ -26,6 +26,7 @@
   xvfb-run,
   xdotool,
   xorg,
+  setxkbmap,
   which,
   asciidoc,
   xmlto,
@@ -106,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorgserver
     xvfb-run
     xdotool
-    xorg.setxkbmap
+    setxkbmap
     xorg.xrandr
     which
   ];
diff --git a/pkgs/by-name/lu/lutris-unwrapped/package.nix b/pkgs/by-name/lu/lutris-unwrapped/package.nix
index a701967a14ae..4d50492de0c7 100644
--- a/pkgs/by-name/lu/lutris-unwrapped/package.nix
+++ b/pkgs/by-name/lu/lutris-unwrapped/package.nix
@@ -34,6 +34,7 @@
   fluidsynth,
   xorgserver,
   xorg,
+  setxkbmap,
   util-linux,
   pkg-config,
   desktop-file-utils,
@@ -54,7 +55,7 @@ let
     libstrangle
     fluidsynth
     xorgserver
-    xorg.setxkbmap
+    setxkbmap
     xorg.xkbcomp
     # bypass mount suid wrapper which does not work in fhsenv
     util-linux
diff --git a/pkgs/by-name/x2/x2goserver/package.nix b/pkgs/by-name/x2/x2goserver/package.nix
index 482303c7dafb..136c323c8afa 100644
--- a/pkgs/by-name/x2/x2goserver/package.nix
+++ b/pkgs/by-name/x2/x2goserver/package.nix
@@ -15,6 +15,7 @@
   gnugrep,
   findutils,
   xorg,
+  setxkbmap,
   net-tools,
   iproute2,
   bc,
@@ -93,7 +94,7 @@ let
     xorg.xwininfo
     xorg.fontutil
     xorg.xkbcomp
-    xorg.setxkbmap
+    setxkbmap
   ];
 in
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index d0646d383b8a..c937a0ba9b76 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  setxkbmap,
   sessreg,
   makedepend,
   luit,
@@ -132,7 +133,7 @@ let
     mkfontscale
     mkfontscale
     sessreg
-    xorg.setxkbmap
+    setxkbmap
     xorg.smproxy
     xorg.twm
     xorg.x11perf
diff --git a/pkgs/development/python-modules/py3status/default.nix b/pkgs/development/python-modules/py3status/default.nix
index ef45aadb72cf..0685291652a3 100644
--- a/pkgs/development/python-modules/py3status/default.nix
+++ b/pkgs/development/python-modules/py3status/default.nix
@@ -21,6 +21,7 @@
   tzlocal,
   wrapGAppsHook3,
   xorg,
+  setxkbmap,
   glib,
   gobject-introspection,
 }:
@@ -64,7 +65,7 @@ buildPythonPackage rec {
     sed -i -e "s|'i3-nagbar|'${i3}/bin/i3-nagbar|" py3status/modules/pomodoro.py
     sed -i -e "s|'free|'${procps}/bin/free|" py3status/modules/sysdata.py
     sed -i -e "s|'sensors|'${lm_sensors}/bin/sensors|" py3status/modules/sysdata.py
-    sed -i -e "s|'setxkbmap|'${xorg.setxkbmap}/bin/setxkbmap|" py3status/modules/keyboard_layout.py
+    sed -i -e "s|'setxkbmap|'${setxkbmap}/bin/setxkbmap|" py3status/modules/keyboard_layout.py
     sed -i -e "s|'xset|'${xorg.xset}/bin/xset|" py3status/modules/keyboard_layout.py
   '';
 
