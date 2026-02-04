From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] xcbutilrenderutil: rename references and deprecate alias
Date: Wed, 04 Feb 2026 17:47:17 +0000
Message-ID: <486994.patch.f7a087d8f267@nixpkgs.nixlore.dev>
In-Reply-To: <486994@nixpkgs.nixlore.dev>
References: <486994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486994/commits/f7a087d8f2676f4b290291575520a399dd82eac8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/android-studio/common.nix        | 4 ++--
 pkgs/applications/version-management/p4v/linux.nix         | 4 ++--
 pkgs/by-name/bi/binaryninja-free/package.nix               | 4 ++--
 pkgs/by-name/nx/nxwitness-client/package.nix               | 4 ++--
 pkgs/by-name/pi/picom/package.nix                          | 4 ++--
 pkgs/by-name/po/polybar/package.nix                        | 4 ++--
 pkgs/by-name/we/webex/package.nix                          | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix                     | 4 ++--
 pkgs/by-name/xv/xvfb/package.nix                           | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtbase.nix         | 4 ++--
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix | 4 ++--
 pkgs/top-level/aliases.nix                                 | 1 +
 pkgs/top-level/all-packages.nix                            | 1 -
 13 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 410b53b78741..ad14296dbe82 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -39,7 +39,7 @@
   libxkbcommon,
   mesa-demos,
   libxcb-wm,
-  xcbutilrenderutil,
+  libxcb-render-util,
   xcbutilkeysyms,
   xcbutilimage,
   libxcb-cursor,
@@ -172,7 +172,7 @@ let
             libxcb
             libxkbcommon
             libxcb-wm
-            xcbutilrenderutil
+            libxcb-render-util
             xcbutilkeysyms
             xcbutilimage
             libxcb-cursor
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index 4b46e0d75e43..146750114850 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -26,7 +26,7 @@
   qtwebview,
   xcbutilimage,
   xcbutilkeysyms,
-  xcbutilrenderutil,
+  libxcb-render-util,
   libxcb-wm,
 }:
 
@@ -68,7 +68,7 @@ let
       qtwebview
       xcbutilimage
       xcbutilkeysyms
-      xcbutilrenderutil
+      libxcb-render-util
       libxcb-wm
     ];
 
diff --git a/pkgs/by-name/bi/binaryninja-free/package.nix b/pkgs/by-name/bi/binaryninja-free/package.nix
index 9efd5ca13852..e56acc1dc319 100644
--- a/pkgs/by-name/bi/binaryninja-free/package.nix
+++ b/pkgs/by-name/bi/binaryninja-free/package.nix
@@ -14,7 +14,7 @@
   wayland,
   xcbutilimage,
   xcbutilkeysyms,
-  xcbutilrenderutil,
+  libxcb-render-util,
   libxcb-wm,
   libxml2,
 }:
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
     xcbutilimage
     xcbutilkeysyms
-    xcbutilrenderutil
+    libxcb-render-util
     libxcb-wm
   ];
 
diff --git a/pkgs/by-name/nx/nxwitness-client/package.nix b/pkgs/by-name/nx/nxwitness-client/package.nix
index a22eeb8a7277..c584733368f9 100644
--- a/pkgs/by-name/nx/nxwitness-client/package.nix
+++ b/pkgs/by-name/nx/nxwitness-client/package.nix
@@ -19,7 +19,7 @@
   wayland,
   xcbutilimage,
   xcbutilkeysyms,
-  xcbutilrenderutil,
+  libxcb-render-util,
   libxcb-wm,
 }:
 let
@@ -47,7 +47,7 @@ let
     wayland
     xcbutilimage
     xcbutilkeysyms
-    xcbutilrenderutil
+    libxcb-render-util
     libxcb-wm
   ];
 
diff --git a/pkgs/by-name/pi/picom/package.nix b/pkgs/by-name/pi/picom/package.nix
index f1a0b3076827..7900f7d92dea 100644
--- a/pkgs/by-name/pi/picom/package.nix
+++ b/pkgs/by-name/pi/picom/package.nix
@@ -26,7 +26,7 @@
   uthash,
   xcbutil,
   xcbutilimage,
-  xcbutilrenderutil,
+  libxcb-render-util,
   xorgproto,
   xwininfo,
   withDebug ? false,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     uthash
     xcbutil
     xcbutilimage
-    xcbutilrenderutil
+    libxcb-render-util
     xorgproto
   ];
 
diff --git a/pkgs/by-name/po/polybar/package.nix b/pkgs/by-name/po/polybar/package.nix
index 74ab0f5e4582..21c038968147 100644
--- a/pkgs/by-name/po/polybar/package.nix
+++ b/pkgs/by-name/po/polybar/package.nix
@@ -18,7 +18,7 @@
   xcbutil,
   libxcb-cursor,
   xcbutilimage,
-  xcbutilrenderutil,
+  libxcb-render-util,
   libxcb-wm,
   xcbutilxrm,
   makeWrapper,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     xcbutil
     libxcb-cursor
     xcbutilimage
-    xcbutilrenderutil
+    libxcb-render-util
     libxcb-wm
     xcbutilxrm
   ]
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 0a5f55f571ac..10a004d9679f 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -47,7 +47,7 @@
   xcbutil,
   xcbutilimage,
   xcbutilkeysyms,
-  xcbutilrenderutil,
+  libxcb-render-util,
   libxcb-wm,
   p7zip,
   onetbb,
@@ -114,7 +114,7 @@ stdenv.mkDerivation rec {
     xcbutilimage
     libXScrnSaver
     xcbutilkeysyms
-    xcbutilrenderutil
+    libxcb-render-util
     libxcb-wm
     onetbb
     wayland
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index fdf62e3ee6af..fff5963a0101 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -31,7 +31,7 @@
   libxcb-wm,
   xcbutilimage,
   xcbutilkeysyms,
-  xcbutilrenderutil,
+  libxcb-render-util,
   libgbm,
   alsa-lib,
   wayland,
@@ -87,7 +87,7 @@ let
     libxcb-wm
     xcbutilimage
     xcbutilkeysyms
-    xcbutilrenderutil
+    libxcb-render-util
     libx11
     libxt
     libxext
diff --git a/pkgs/by-name/xv/xvfb/package.nix b/pkgs/by-name/xv/xvfb/package.nix
index bc3aff578674..b0214ca679d9 100644
--- a/pkgs/by-name/xv/xvfb/package.nix
+++ b/pkgs/by-name/xv/xvfb/package.nix
@@ -23,7 +23,7 @@
   xcbutil,
   xcbutilimage,
   xcbutilkeysyms,
-  xcbutilrenderutil,
+  libxcb-render-util,
   libxcb-wm,
   xkbcomp,
   xkeyboard-config,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     xcbutil
     xcbutilimage
     xcbutilkeysyms
-    xcbutilrenderutil
+    libxcb-render-util
     libxcb-wm
     xorgproto
     xtrans
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 4a218f751697..d343261eabfa 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -45,7 +45,7 @@
   xcbutil,
   xcbutilimage,
   xcbutilkeysyms,
-  xcbutilrenderutil,
+  libxcb-render-util,
   libxcb-wm,
   zlib,
   at-spi2-core,
@@ -134,7 +134,7 @@ stdenv.mkDerivation (
           xcbutil
           xcbutilimage
           xcbutilkeysyms
-          xcbutilrenderutil
+          libxcb-render-util
           libxcb-wm
         ]
         ++ lib.optional libGLSupported libGL
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 26370795cbd2..695ca373e1f9 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -59,7 +59,7 @@
   xcbutil,
   xcbutilimage,
   xcbutilkeysyms,
-  xcbutilrenderutil,
+  libxcb-render-util,
   libxcb-wm,
   zlib,
   at-spi2-core,
@@ -156,7 +156,7 @@ stdenv.mkDerivation rec {
     xcbutil
     xcbutilimage
     xcbutilkeysyms
-    xcbutilrenderutil
+    libxcb-render-util
     libxcb-wm
     libxdmcp
     libxtst
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 42a1b4c30d2f..bc01da2811d6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1909,6 +1909,7 @@ mapAliases {
   xcb-util-cursor = libxcb-cursor; # Added 2026-02-04
   xcb-util-cursor-HEAD = warnAlias "'xcb-util-cursor-HEAD' has been removed; use 'libxcb-cursor' instead" libxcb-cursor; # added 2026-01-12
   xcbutilcursor = libxcb-cursor; # Added 2026-02-04
+  xcbutilrenderutil = libxcb-render-util; # Added 2026-02-04
   xcbutilwm = libxcb-wm; # Added 2026-02-04
   xcursorthemes = xcursor-themes; # Added 2026-01-19
   xdragon = throw "'xdragon' has been renamed to/replaced by 'dragon-drop'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09149d73317d..aec160b45382 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8859,7 +8859,6 @@ with pkgs;
   xcbutilerrors = libxcb-errors;
   xcbutilimage = libxcb-image;
   xcbutilkeysyms = libxcb-keysyms;
-  xcbutilrenderutil = libxcb-render-util;
 
   zabbixFor = version: rec {
     agent = (callPackages ../servers/monitoring/zabbix/agent.nix { }).${version};
