From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] xf86{videonouveau,input{evdev,libinput}}: rename references and deprecate aliases
Date: Wed, 04 Feb 2026 17:47:13 +0000
Message-ID: <486994.patch.07eefa930df5@nixpkgs.nixlore.dev>
In-Reply-To: <486994@nixpkgs.nixlore.dev>
References: <486994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486994/commits/07eefa930df51ded457c17813f0274d71f202491
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/bu/bumblebee/package.nix        | 4 ++--
 pkgs/by-name/pa/pa_applet/package.nix        | 4 ++--
 pkgs/by-name/xf/xf86-video-intel/package.nix | 2 +-
 pkgs/by-name/xf/xfce4-settings/package.nix   | 4 ++--
 pkgs/desktops/lxqt/lxqt-config/default.nix   | 6 +++---
 pkgs/top-level/aliases.nix                   | 3 +++
 pkgs/top-level/all-packages.nix              | 3 ---
 7 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/bu/bumblebee/package.nix b/pkgs/by-name/bu/bumblebee/package.nix
index 026b10a1b85d..26b401397b93 100644
--- a/pkgs/by-name/bu/bumblebee/package.nix
+++ b/pkgs/by-name/bu/bumblebee/package.nix
@@ -29,7 +29,7 @@
   libX11,
   xorg-server,
   kmod,
-  xf86videonouveau,
+  xf86-video-nouveau,
   nvidia_x11 ? linuxPackages.nvidia_x11,
   linuxPackages,
   pkgsi686Linux,
@@ -70,7 +70,7 @@ let
 
   xmodules = lib.concatStringsSep "," (
     map (x: "${x.out or x}/lib/xorg/modules") (
-      [ xorg-server ] ++ lib.optional (!useNvidia) xf86videonouveau
+      [ xorg-server ] ++ lib.optional (!useNvidia) xf86-video-nouveau
     )
   );
 
diff --git a/pkgs/by-name/pa/pa_applet/package.nix b/pkgs/by-name/pa/pa_applet/package.nix
index d6c801cee1fe..227f1bdd374b 100644
--- a/pkgs/by-name/pa/pa_applet/package.nix
+++ b/pkgs/by-name/pa/pa_applet/package.nix
@@ -10,7 +10,7 @@
   automake,
   libnotify,
   libX11,
-  xf86inputevdev,
+  xf86-input-evdev,
 }:
 
 stdenv.mkDerivation {
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
     glibc
     libnotify
     libX11
-    xf86inputevdev
+    xf86-input-evdev
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/xf/xf86-video-intel/package.nix b/pkgs/by-name/xf/xf86-video-intel/package.nix
index 27064ca6ea71..6ba5f0a24873 100644
--- a/pkgs/by-name/xf/xf86-video-intel/package.nix
+++ b/pkgs/by-name/xf/xf86-video-intel/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Comment from 037167ae17fefe6b5dc86dc05f0dd168031c3c68:
     #
-    # The i965 driver was removed in Mesa 22, but the xf86videointel driver
+    # The i965 driver was removed in Mesa 22, but the xf86-video-intel driver
     # hasn't been updated to reflect this. This leads to the following error
     # when used with the affected hardware:
     #
diff --git a/pkgs/by-name/xf/xfce4-settings/package.nix b/pkgs/by-name/xf/xfce4-settings/package.nix
index 9694bf28f248..5e87e9d0be48 100644
--- a/pkgs/by-name/xf/xfce4-settings/package.nix
+++ b/pkgs/by-name/xf/xfce4-settings/package.nix
@@ -26,7 +26,7 @@
   wlr-protocols,
   xapp,
   xfconf,
-  xf86inputlibinput,
+  xf86-input-libinput,
   colord,
   withColord ? true,
   gitUpdater,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxklavier
     wlr-protocols
     xapp # org.x.apps.portal
-    xf86inputlibinput
+    xf86-input-libinput
     xfconf
   ]
   ++ lib.optionals withUpower [ upower ]
diff --git a/pkgs/desktops/lxqt/lxqt-config/default.nix b/pkgs/desktops/lxqt/lxqt-config/default.nix
index d05fcf85d6a0..388febde0075 100644
--- a/pkgs/desktops/lxqt/lxqt-config/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-config/default.nix
@@ -21,7 +21,7 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  xf86inputlibinput,
+  xf86-input-libinput,
   xkeyboard_config,
   gitUpdater,
 }:
@@ -60,8 +60,8 @@ stdenv.mkDerivation rec {
     qtbase
     qtsvg
     qtwayland
-    xf86inputlibinput
-    xf86inputlibinput.dev
+    xf86-input-libinput
+    xf86-input-libinput.dev
   ];
 
   cmakeFlags = [ "-DCMAKE_CXX_STANDARD=20" ];
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4ad25d64d538..d0049e741696 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1911,8 +1911,10 @@ mapAliases {
   xf86_input_cmt = xf86-input-cmt; # Added 2025-12-12
   xf86_input_wacom = xf86-input-wacom; # Added 2025-12-12
   xf86_video_nested = xf86-video-nested; # added 2026-01-13
+  xf86inputevdev = xf86-input-evdev; # Added 2026-02-04
   xf86inputjoystick = xf86-input-joystick; # Added 2026-01-19
   xf86inputkeyboard = xf86-input-keyboard; # Added 2026-01-19
+  xf86inputlibinput = xf86-input-libinput; # Added 2026-02-04
   xf86inputmouse = xf86-input-mouse; # Added 2026-01-19
   xf86inputsynaptics = xf86-input-synaptics; # Added 2026-01-19
   xf86inputvmmouse = xf86-input-vmmouse; # Added 2026-01-19
@@ -1935,6 +1937,7 @@ mapAliases {
   xf86videomga = xf86-video-mga; # Added 2026-01-19
   xf86videoneomagic = xf86-video-neomagic; # Added 2026-01-19
   xf86videonewport = throw "The Xorg Newport video driver is broken and hasn't had a release since 2012"; # added 2025-12-13
+  xf86videonouveau = xf86-video-nouveau; # Added 2026-02-04
   xf86videonv = xf86-video-nv; # Added 2026-01-19
   xf86videoomap = xf86-video-omap; # Added 2026-01-19
   xf86videoopenchrome = xf86-video-openchrome; # Added 2026-01-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5940a80b157..d2daf430b512 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8865,9 +8865,6 @@ with pkgs;
   xcbutilkeysyms = libxcb-keysyms;
   xcbutilrenderutil = libxcb-render-util;
   xcbutilwm = libxcb-wm;
-  xf86inputevdev = xf86-input-evdev;
-  xf86inputlibinput = xf86-input-libinput;
-  xf86videonouveau = xf86-video-nouveau;
 
   zabbixFor = version: rec {
     agent = (callPackages ../servers/monitoring/zabbix/agent.nix { }).${version};
