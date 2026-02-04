From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] xcbutilkeysyms: rename references and deprecate alias
Date: Wed, 04 Feb 2026 17:47:18 +0000
Message-ID: <486994.patch.584757f3488f@nixpkgs.nixlore.dev>
In-Reply-To: <486994@nixpkgs.nixlore.dev>
References: <486994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486994/commits/584757f3488f2ce8cd27c994eac580f3ecbd2d98
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/android-studio/common.nix        | 4 ++--
 pkgs/applications/version-management/p4v/linux.nix         | 4 ++--
 pkgs/applications/window-managers/2bwm/default.nix         | 4 ++--
 pkgs/applications/window-managers/hyprwm/hypr/default.nix  | 4 ++--
 pkgs/applications/window-managers/i3/default.nix           | 4 ++--
 pkgs/applications/window-managers/i3/easyfocus.nix         | 4 ++--
 pkgs/applications/window-managers/i3/lock-color.nix        | 4 ++--
 pkgs/applications/window-managers/i3/lock.nix              | 4 ++--
 pkgs/by-name/an/animeko/package.nix                        | 4 ++--
 pkgs/by-name/be/bespokesynth/package.nix                   | 4 ++--
 pkgs/by-name/bi/binaryninja-free/package.nix               | 4 ++--
 pkgs/by-name/bs/bspwm/package.nix                          | 4 ++--
 pkgs/by-name/ch/chow-centaur/package.nix                   | 4 ++--
 pkgs/by-name/dk/dk/package.nix                             | 4 ++--
 pkgs/by-name/gf/gfxreconstruct/package.nix                 | 4 ++--
 pkgs/by-name/li/librearp-lv2/package.nix                   | 4 ++--
 pkgs/by-name/li/librearp/package.nix                       | 4 ++--
 pkgs/by-name/ma/mathematica/generic.nix                    | 4 ++--
 pkgs/by-name/nx/nxwitness-client/package.nix               | 4 ++--
 pkgs/by-name/ro/rofi-unwrapped/package.nix                 | 4 ++--
 pkgs/by-name/sp/spectrwm/package.nix                       | 4 ++--
 pkgs/by-name/su/surge/package.nix                          | 4 ++--
 pkgs/by-name/sx/sxhkd/package.nix                          | 4 ++--
 pkgs/by-name/uh/uhhyou-plugins/package.nix                 | 4 ++--
 pkgs/by-name/vl/vlc/package.nix                            | 4 ++--
 pkgs/by-name/vu/vulkan-tools-lunarg/package.nix            | 4 ++--
 pkgs/by-name/we/webex/package.nix                          | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix                     | 4 ++--
 pkgs/by-name/we/wezterm/package.nix                        | 4 ++--
 pkgs/by-name/wi/windowchef/package.nix                     | 4 ++--
 pkgs/by-name/xc/xcb-imdkit/package.nix                     | 4 ++--
 pkgs/by-name/xv/xvfb/package.nix                           | 4 ++--
 pkgs/by-name/ze/zeal/package.nix                           | 4 ++--
 pkgs/development/libraries/mesa/default.nix                | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtbase.nix         | 4 ++--
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix | 4 ++--
 pkgs/tools/inputmethods/fcitx5/default.nix                 | 4 ++--
 pkgs/top-level/aliases.nix                                 | 1 +
 pkgs/top-level/all-packages.nix                            | 1 -
 39 files changed, 75 insertions(+), 75 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index ad14296dbe82..938062b13455 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -40,7 +40,7 @@
   mesa-demos,
   libxcb-wm,
   libxcb-render-util,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   xcbutilimage,
   libxcb-cursor,
   libxkbfile,
@@ -173,7 +173,7 @@ let
             libxkbcommon
             libxcb-wm
             libxcb-render-util
-            xcbutilkeysyms
+            libxcb-keysyms
             xcbutilimage
             libxcb-cursor
             libice
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index 146750114850..51e4459ee7fc 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -25,7 +25,7 @@
   qtwebengine,
   qtwebview,
   xcbutilimage,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-render-util,
   libxcb-wm,
 }:
@@ -67,7 +67,7 @@ let
       qtwebengine
       qtwebview
       xcbutilimage
-      xcbutilkeysyms
+      libxcb-keysyms
       libxcb-render-util
       libxcb-wm
     ];
diff --git a/pkgs/applications/window-managers/2bwm/default.nix b/pkgs/applications/window-managers/2bwm/default.nix
index a9317c1bdedc..fa3d699b1bbb 100644
--- a/pkgs/applications/window-managers/2bwm/default.nix
+++ b/pkgs/applications/window-managers/2bwm/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   patches,
   libxcb,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-wm,
   libX11,
   xcbutil,
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libxcb
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-wm
     libX11
     xcbutil
diff --git a/pkgs/applications/window-managers/hyprwm/hypr/default.nix b/pkgs/applications/window-managers/hyprwm/hypr/default.nix
index 5e843f9212de..a5e525375c8a 100644
--- a/pkgs/applications/window-managers/hyprwm/hypr/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hypr/default.nix
@@ -14,7 +14,7 @@
   pcre2,
   pkg-config,
   libxcb-cursor,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-wm,
   xcbutil,
   xmodmap,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
     pcre2
     libxcb-cursor
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-wm
     xcbutil
   ];
diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
index 78594c879346..e4da7dcb25a5 100644
--- a/pkgs/applications/window-managers/i3/default.nix
+++ b/pkgs/applications/window-managers/i3/default.nix
@@ -8,7 +8,7 @@
   ninja,
   installShellFiles,
   libxcb,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   xcbutil,
   libxcb-wm,
   xcbutilxrm,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libxcb
-    xcbutilkeysyms
+    libxcb-keysyms
     xcbutil
     libxcb-wm
     xcbutilxrm
diff --git a/pkgs/applications/window-managers/i3/easyfocus.nix b/pkgs/applications/window-managers/i3/easyfocus.nix
index e1ba87a78404..7689be9806e0 100644
--- a/pkgs/applications/window-managers/i3/easyfocus.nix
+++ b/pkgs/applications/window-managers/i3/easyfocus.nix
@@ -5,7 +5,7 @@
   pkg-config,
   xorgproto,
   libxcb,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libx11,
   i3ipc-glib,
   glib,
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libxcb
-    xcbutilkeysyms
+    libxcb-keysyms
     xorgproto
     libx11.dev
     i3ipc-glib
diff --git a/pkgs/applications/window-managers/i3/lock-color.nix b/pkgs/applications/window-managers/i3/lock-color.nix
index 51d3af3ed4b3..e9404c33df79 100644
--- a/pkgs/applications/window-managers/i3/lock-color.nix
+++ b/pkgs/applications/window-managers/i3/lock-color.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   pkg-config,
   libxcb,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   xcbutilimage,
   pam,
   libX11,
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libxcb
-    xcbutilkeysyms
+    libxcb-keysyms
     xcbutilimage
     pam
     libX11
diff --git a/pkgs/applications/window-managers/i3/lock.nix b/pkgs/applications/window-managers/i3/lock.nix
index de64e19608cf..18f85689a89a 100644
--- a/pkgs/applications/window-managers/i3/lock.nix
+++ b/pkgs/applications/window-managers/i3/lock.nix
@@ -6,7 +6,7 @@
   ninja,
   pkg-config,
   libxcb,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   xcbutilimage,
   xcbutilxrm,
   pam,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libxcb
-    xcbutilkeysyms
+    libxcb-keysyms
     xcbutilimage
     xcbutilxrm
     pam
diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index 532ee5c64ebf..54e8bfe7965e 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -51,7 +51,7 @@
   libshout,
   ffmpeg_6,
   libmpeg2,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   lirc,
   lua5_2,
   taglib,
@@ -203,7 +203,7 @@ stdenv.mkDerivation (finalAttrs: {
     srt
     libshout
     ffmpeg_6
-    xcbutilkeysyms
+    libxcb-keysyms
     lirc
     lua5_2
     taglib
diff --git a/pkgs/by-name/be/bespokesynth/package.nix b/pkgs/by-name/be/bespokesynth/package.nix
index 804deddef8ca..a0380336f05c 100644
--- a/pkgs/by-name/be/bespokesynth/package.nix
+++ b/pkgs/by-name/be/bespokesynth/package.nix
@@ -24,7 +24,7 @@
   vst2-sdk,
   xcbutil,
   libxkbcommon,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-cursor,
   gtk3,
   webkitgtk_4_1,
@@ -114,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
     xcbutil
     libxkbcommon
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-cursor
     mount
   ];
diff --git a/pkgs/by-name/bi/binaryninja-free/package.nix b/pkgs/by-name/bi/binaryninja-free/package.nix
index e56acc1dc319..1c0d98220a23 100644
--- a/pkgs/by-name/bi/binaryninja-free/package.nix
+++ b/pkgs/by-name/bi/binaryninja-free/package.nix
@@ -13,7 +13,7 @@
   unzip,
   wayland,
   xcbutilimage,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-render-util,
   libxcb-wm,
   libxml2,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.cc.cc.lib
     wayland
     xcbutilimage
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-render-util
     libxcb-wm
   ];
diff --git a/pkgs/by-name/bs/bspwm/package.nix b/pkgs/by-name/bs/bspwm/package.nix
index b881e71e08f0..b9111a267594 100644
--- a/pkgs/by-name/bs/bspwm/package.nix
+++ b/pkgs/by-name/bs/bspwm/package.nix
@@ -5,7 +5,7 @@
   libxcb,
   libXinerama,
   xcbutil,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-wm,
   nixosTests,
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
     libXinerama
     xcbutil
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-wm
   ];
 
diff --git a/pkgs/by-name/ch/chow-centaur/package.nix b/pkgs/by-name/ch/chow-centaur/package.nix
index 97fe2d31747e..1059b442642c 100644
--- a/pkgs/by-name/ch/chow-centaur/package.nix
+++ b/pkgs/by-name/ch/chow-centaur/package.nix
@@ -7,7 +7,7 @@
   cairo,
   libxkbcommon,
   libxcb-cursor,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   xcbutil,
   libXrandr,
   libXinerama,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     libxkbcommon
     libxcb-cursor
-    xcbutilkeysyms
+    libxcb-keysyms
     xcbutil
     libXrandr
     libXinerama
diff --git a/pkgs/by-name/dk/dk/package.nix b/pkgs/by-name/dk/dk/package.nix
index 88094a8d9f17..db7e14572425 100644
--- a/pkgs/by-name/dk/dk/package.nix
+++ b/pkgs/by-name/dk/dk/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromBitbucket,
   xcbutil,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-wm,
   libxcb-cursor,
 }:
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     xcbutil
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-wm
     libxcb-cursor
   ];
diff --git a/pkgs/by-name/gf/gfxreconstruct/package.nix b/pkgs/by-name/gf/gfxreconstruct/package.nix
index 93fe2235f906..67a11ffef607 100644
--- a/pkgs/by-name/gf/gfxreconstruct/package.nix
+++ b/pkgs/by-name/gf/gfxreconstruct/package.nix
@@ -11,7 +11,7 @@
   libxcb,
   lz4,
   vulkan-loader,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   zlib,
   zstd,
 }:
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     lz4
     python3
     wayland
-    xcbutilkeysyms
+    libxcb-keysyms
     zlib
     zstd
   ];
diff --git a/pkgs/by-name/li/librearp-lv2/package.nix b/pkgs/by-name/li/librearp-lv2/package.nix
index a5f920f5f7ed..ad84a9e10e0a 100644
--- a/pkgs/by-name/li/librearp-lv2/package.nix
+++ b/pkgs/by-name/li/librearp-lv2/package.nix
@@ -7,7 +7,7 @@
   cairo,
   libxkbcommon,
   libxcb-cursor,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   xcbutil,
   libXrandr,
   libXinerama,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     libxkbcommon
     libxcb-cursor
-    xcbutilkeysyms
+    libxcb-keysyms
     xcbutil
     libXrandr
     libXinerama
diff --git a/pkgs/by-name/li/librearp/package.nix b/pkgs/by-name/li/librearp/package.nix
index 8c578d1d7f88..47de89d21fc9 100644
--- a/pkgs/by-name/li/librearp/package.nix
+++ b/pkgs/by-name/li/librearp/package.nix
@@ -7,7 +7,7 @@
   cairo,
   libxkbcommon,
   libxcb-cursor,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   xcbutil,
   libXrandr,
   libXinerama,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     libxkbcommon
     libxcb-cursor
-    xcbutilkeysyms
+    libxcb-keysyms
     xcbutil
     libXrandr
     libXinerama
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index 3c38de14a67f..531ead1a631e 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -43,7 +43,7 @@
   tre,
   unixODBC,
   xcbutilimage,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   xkeyboard_config,
   libxtst,
   libxscrnsaver,
@@ -128,7 +128,7 @@ stdenv.mkDerivation {
     tre
     unixODBC
     xcbutilimage
-    xcbutilkeysyms
+    libxcb-keysyms
     xkeyboard_config
     libice
     libsm
diff --git a/pkgs/by-name/nx/nxwitness-client/package.nix b/pkgs/by-name/nx/nxwitness-client/package.nix
index c584733368f9..e814ab534eb7 100644
--- a/pkgs/by-name/nx/nxwitness-client/package.nix
+++ b/pkgs/by-name/nx/nxwitness-client/package.nix
@@ -18,7 +18,7 @@
   qt6Packages,
   wayland,
   xcbutilimage,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-render-util,
   libxcb-wm,
 }:
@@ -46,7 +46,7 @@ let
     qt6Packages.qtwebview
     wayland
     xcbutilimage
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-render-util
     libxcb-wm
   ];
diff --git a/pkgs/by-name/ro/rofi-unwrapped/package.nix b/pkgs/by-name/ro/rofi-unwrapped/package.nix
index cd89ba9b40aa..71861ca603f8 100644
--- a/pkgs/by-name/ro/rofi-unwrapped/package.nix
+++ b/pkgs/by-name/ro/rofi-unwrapped/package.nix
@@ -26,7 +26,7 @@
   xcb-imdkit,
   xcbutil,
   libxcb-cursor,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-wm,
   xcbutilxrm,
   waylandSupport ? true,
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     xcb-imdkit
     xcbutil
     libxcb-cursor
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-wm
     xcbutilxrm
   ];
diff --git a/pkgs/by-name/sp/spectrwm/package.nix b/pkgs/by-name/sp/spectrwm/package.nix
index 34dcfbe96297..d72b6fc907fa 100644
--- a/pkgs/by-name/sp/spectrwm/package.nix
+++ b/pkgs/by-name/sp/spectrwm/package.nix
@@ -9,7 +9,7 @@
   libXft,
   libXt,
   xcbutil,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-wm,
   writeShellScript,
   curl,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXft
     libXt
     xcbutil
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-wm
     libbsd
   ];
diff --git a/pkgs/by-name/su/surge/package.nix b/pkgs/by-name/su/surge/package.nix
index cedae623458f..056c6549dfdf 100644
--- a/pkgs/by-name/su/surge/package.nix
+++ b/pkgs/by-name/su/surge/package.nix
@@ -14,7 +14,7 @@
   libxkbcommon,
   xcbutil,
   libxcb-cursor,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   zenity,
   curl,
   rsync,
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbcommon
     xcbutil
     libxcb-cursor
-    xcbutilkeysyms
+    libxcb-keysyms
     zenity
     curl
     rsync
diff --git a/pkgs/by-name/sx/sxhkd/package.nix b/pkgs/by-name/sx/sxhkd/package.nix
index b426d6866a89..57131509ae21 100644
--- a/pkgs/by-name/sx/sxhkd/package.nix
+++ b/pkgs/by-name/sx/sxhkd/package.nix
@@ -6,7 +6,7 @@
   asciidoc,
   libxcb,
   xcbutil,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-wm,
   nixosTests,
 }:
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libxcb
     xcbutil
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-wm
   ];
 
diff --git a/pkgs/by-name/uh/uhhyou-plugins/package.nix b/pkgs/by-name/uh/uhhyou-plugins/package.nix
index f24ffa197b58..0335ed4cb315 100644
--- a/pkgs/by-name/uh/uhhyou-plugins/package.nix
+++ b/pkgs/by-name/uh/uhhyou-plugins/package.nix
@@ -11,7 +11,7 @@
   libxcb,
   xcbutil,
   libxcb-cursor,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxkbcommon,
   libX11,
   libXrandr,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
     xcbutil
     libxcb-cursor
-    xcbutilkeysyms
+    libxcb-keysyms
     libxkbcommon
     libX11
     libXrandr
diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 94af6b973cc7..0b2710129526 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -83,7 +83,7 @@
   wayland-scanner,
   wrapGAppsHook3,
   writeShellScript,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   zlib,
 
   chromecastSupport ? true,
@@ -193,7 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
     srt
     systemdLibs
     taglib_1
-    xcbutilkeysyms
+    libxcb-keysyms
     zlib
   ]
   ++ optionals (!onlyLibVLC) [ live555 ]
diff --git a/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix b/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix
index 125e63ab5e5a..9e37fe8a0099 100644
--- a/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix
@@ -15,7 +15,7 @@
   pkg-config,
   wayland,
   which,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-wm,
   valijson,
   vulkan-headers,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-loader
     vulkan-utility-libraries
     wayland
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-wm
     qt6.qtbase
     qt6.qtwayland
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 10a004d9679f..bf81b9f5383a 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -46,7 +46,7 @@
   libxshmfence,
   xcbutil,
   xcbutilimage,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-render-util,
   libxcb-wm,
   p7zip,
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
     xcbutil
     xcbutilimage
     libXScrnSaver
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-render-util
     libxcb-wm
     onetbb
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index fff5963a0101..a61d7bda1dcc 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -30,7 +30,7 @@
   libxkbcommon,
   libxcb-wm,
   xcbutilimage,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-render-util,
   libgbm,
   alsa-lib,
@@ -86,7 +86,7 @@ let
     zlib
     libxcb-wm
     xcbutilimage
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-render-util
     libx11
     libxt
diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 6cbdb1fdcbe1..04574e2162e7 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -21,7 +21,7 @@
   wezterm,
   xcbutil,
   xcbutilimage,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-wm,
   zlib,
 }:
@@ -80,7 +80,7 @@ rustPlatform.buildRustPackage rec {
     wayland
     xcbutil
     xcbutilimage
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-wm # contains xcb-ewmh among others
   ];
 
diff --git a/pkgs/by-name/wi/windowchef/package.nix b/pkgs/by-name/wi/windowchef/package.nix
index ec5ee9cf6471..2f20320890d2 100644
--- a/pkgs/by-name/wi/windowchef/package.nix
+++ b/pkgs/by-name/wi/windowchef/package.nix
@@ -5,7 +5,7 @@
   libxcb,
   libXrandr,
   xcbutil,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-wm,
   xcbproto,
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
     libXrandr
     xcbutil
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-wm
     xcbproto
   ];
diff --git a/pkgs/by-name/xc/xcb-imdkit/package.nix b/pkgs/by-name/xc/xcb-imdkit/package.nix
index f5e3528d2d93..21bb44498918 100644
--- a/pkgs/by-name/xc/xcb-imdkit/package.nix
+++ b/pkgs/by-name/xc/xcb-imdkit/package.nix
@@ -6,7 +6,7 @@
   extra-cmake-modules,
   uthash,
   xcbutil,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   xorgproto,
 }:
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     xcbutil
-    xcbutilkeysyms
+    libxcb-keysyms
   ];
 
   meta = {
diff --git a/pkgs/by-name/xv/xvfb/package.nix b/pkgs/by-name/xv/xvfb/package.nix
index b0214ca679d9..d1ba08962e9c 100644
--- a/pkgs/by-name/xv/xvfb/package.nix
+++ b/pkgs/by-name/xv/xvfb/package.nix
@@ -22,7 +22,7 @@
   pixman,
   xcbutil,
   xcbutilimage,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-render-util,
   libxcb-wm,
   xkbcomp,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     pixman
     xcbutil
     xcbutilimage
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-render-util
     libxcb-wm
     xorgproto
diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
index ab65873822c8..4d66050d23a4 100644
--- a/pkgs/by-name/ze/zeal/package.nix
+++ b/pkgs/by-name/ze/zeal/package.nix
@@ -9,7 +9,7 @@
   libarchive,
   libXdmcp,
   libpthreadstubs,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   qt6,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
     qt6.qtimageformats
     qt6.qtwebengine
-    xcbutilkeysyms
+    libxcb-keysyms
   ];
 
   cmakeFlags = [
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 9bab63c9a711..13944f58ff5d 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -38,7 +38,7 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxxf86vm,
   libxrandr,
   libxfixes,
@@ -291,7 +291,7 @@ stdenv.mkDerivation {
     vulkan-loader
     wayland
     wayland-protocols
-    xcbutilkeysyms
+    libxcb-keysyms
     xorgproto
     zstd
   ]
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index d343261eabfa..7474b188b13f 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -44,7 +44,7 @@
   udev,
   xcbutil,
   xcbutilimage,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-render-util,
   libxcb-wm,
   zlib,
@@ -133,7 +133,7 @@ stdenv.mkDerivation (
           libxkbcommon
           xcbutil
           xcbutilimage
-          xcbutilkeysyms
+          libxcb-keysyms
           libxcb-render-util
           libxcb-wm
         ]
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 695ca373e1f9..5fd6462af26b 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -58,7 +58,7 @@
   udev,
   xcbutil,
   xcbutilimage,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   libxcb-render-util,
   libxcb-wm,
   zlib,
@@ -155,7 +155,7 @@ stdenv.mkDerivation rec {
     libxkbcommon
     xcbutil
     xcbutilimage
-    xcbutilkeysyms
+    libxcb-keysyms
     libxcb-render-util
     libxcb-wm
     libxdmcp
diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
index de02a1038ddc..c66a7f080916 100644
--- a/pkgs/tools/inputmethods/fcitx5/default.nix
+++ b/pkgs/tools/inputmethods/fcitx5/default.nix
@@ -28,7 +28,7 @@
   libxkbcommon,
   libthai,
   libdatrie,
-  xcbutilkeysyms,
+  libxcb-keysyms,
   xcbutil,
   libxcb-wm,
   xcb-imdkit,
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     libxkbcommon
     xcbutil
     libxcb-wm
-    xcbutilkeysyms
+    libxcb-keysyms
     xcb-imdkit
     xkeyboard_config
     libxkbfile
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bc01da2811d6..96864d022f12 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1909,6 +1909,7 @@ mapAliases {
   xcb-util-cursor = libxcb-cursor; # Added 2026-02-04
   xcb-util-cursor-HEAD = warnAlias "'xcb-util-cursor-HEAD' has been removed; use 'libxcb-cursor' instead" libxcb-cursor; # added 2026-01-12
   xcbutilcursor = libxcb-cursor; # Added 2026-02-04
+  xcbutilkeysyms = libxcb-keysyms; # Added 2026-02-04
   xcbutilrenderutil = libxcb-render-util; # Added 2026-02-04
   xcbutilwm = libxcb-wm; # Added 2026-02-04
   xcursorthemes = xcursor-themes; # Added 2026-01-19
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aec160b45382..7bea20b7525c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8858,7 +8858,6 @@ with pkgs;
   xcbutil = libxcb-util;
   xcbutilerrors = libxcb-errors;
   xcbutilimage = libxcb-image;
-  xcbutilkeysyms = libxcb-keysyms;
 
   zabbixFor = version: rec {
     agent = (callPackages ../servers/monitoring/zabbix/agent.nix { }).${version};
