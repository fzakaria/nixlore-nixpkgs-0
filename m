From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] treewide: rename all references to xorg.libxkbfile to libxkbfile
Date: Sat, 10 Jan 2026 21:51:15 +0000
Message-ID: <478832.patch.83e15555e093@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/83e15555e093df75e132f6e307b2d1dcdc2ab071
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/vscode/generic.nix                 | 3 ++-
 pkgs/by-name/an/anki-bin/package.nix                         | 2 +-
 pkgs/by-name/an/anydesk/package.nix                          | 3 ++-
 pkgs/by-name/ap/appgate-sdp/package.nix                      | 3 ++-
 pkgs/by-name/az/azuredatastudio/package.nix                  | 3 ++-
 pkgs/by-name/bl/bloodhound/package.nix                       | 3 ++-
 pkgs/by-name/ci/cinnamon-desktop/package.nix                 | 3 ++-
 pkgs/by-name/cl/clickup/package.nix                          | 2 +-
 pkgs/by-name/ho/houdini/package.nix                          | 2 +-
 pkgs/by-name/li/libuiohook/package.nix                       | 3 ++-
 pkgs/by-name/li/libxklavier/package.nix                      | 3 ++-
 pkgs/by-name/ma/mailspring/linux.nix                         | 3 ++-
 pkgs/by-name/ma/marktext/package.nix                         | 3 ++-
 pkgs/by-name/mo/mongodb-compass/package.nix                  | 3 ++-
 pkgs/by-name/om/omnissa-horizon-client/package.nix           | 2 +-
 pkgs/by-name/on/onboard/package.nix                          | 3 ++-
 pkgs/by-name/op/openvscode-server/package.nix                | 3 ++-
 pkgs/by-name/pi/pixinsight/package.nix                       | 3 ++-
 pkgs/by-name/po/positron-bin/package.nix                     | 3 ++-
 pkgs/by-name/pu/pulsar/package.nix                           | 5 +++--
 pkgs/by-name/si/sidequest/package.nix                        | 3 ++-
 pkgs/by-name/sl/slack/linux.nix                              | 3 ++-
 pkgs/by-name/ti/tigervnc/package.nix                         | 3 ++-
 pkgs/by-name/vk/vk-messenger/package.nix                     | 3 ++-
 pkgs/by-name/wo/wootility/package.nix                        | 2 +-
 pkgs/by-name/xa/xapp/package.nix                             | 4 ++--
 pkgs/by-name/xm/xmind/package.nix                            | 3 ++-
 pkgs/by-name/xp/xpra/package.nix                             | 3 ++-
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix      | 3 ++-
 .../libraries/qt-6/modules/qtwebengine/default.nix           | 3 ++-
 pkgs/development/mobile/androidenv/emulator.nix              | 2 +-
 pkgs/development/tools/electron/binary/generic.nix           | 3 ++-
 pkgs/servers/code-server/default.nix                         | 3 ++-
 pkgs/tools/admin/turbovnc/default.nix                        | 3 ++-
 34 files changed, 63 insertions(+), 36 deletions(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 2c74e7ef3b09..4e5a25772ff4 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -17,6 +17,7 @@
   nss,
   nspr,
   xorg,
+  libxkbfile,
   libxcb,
   systemdLibs,
   fontconfig,
@@ -238,7 +239,7 @@ stdenv.mkDerivation (
       nspr
       systemdLibs
       webkitgtk_4_1
-      xorg.libxkbfile
+      libxkbfile
     ];
 
     runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/an/anki-bin/package.nix b/pkgs/by-name/an/anki-bin/package.nix
index 1d99a55fff75..eb3e24be8a77 100644
--- a/pkgs/by-name/an/anki-bin/package.nix
+++ b/pkgs/by-name/an/anki-bin/package.nix
@@ -93,7 +93,7 @@ let
       targetPkgs =
         pkgs:
         (with pkgs; [
-          xorg.libxkbfile
+          libxkbfile
           xorg.libxshmfence
           xcb-util-cursor-HEAD
           krb5
diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index c7d88f405e2c..1276eb0df1e5 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -18,6 +18,7 @@
   libGL,
   pango,
   xorg,
+  libxkbfile,
   libxcb,
   minizip,
   lsb-release,
@@ -65,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     polkit_gnome
     pulseaudio
     libxcb
-    xorg.libxkbfile
+    libxkbfile
     xorg.libX11
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index f9e5666bad4b..7d62456f66c4 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -37,6 +37,7 @@
   systemd,
   xdg-utils,
   xorg,
+  libxkbfile,
   zlib,
 }:
 
@@ -80,7 +81,7 @@ let
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
-    xorg.libxkbfile
+    libxkbfile
     xorg.libxshmfence
     zlib
   ];
diff --git a/pkgs/by-name/az/azuredatastudio/package.nix b/pkgs/by-name/az/azuredatastudio/package.nix
index 49fcb5a64b03..1cd604b4ab5b 100644
--- a/pkgs/by-name/az/azuredatastudio/package.nix
+++ b/pkgs/by-name/az/azuredatastudio/package.nix
@@ -30,6 +30,7 @@
   systemd,
   wrapGAppsHook3,
   xorg,
+  libxkbfile,
   libxcb,
   zlib,
 }:
@@ -174,7 +175,7 @@ stdenv.mkDerivation rec {
       xorg.libXrandr
       xorg.libxshmfence
       libxkbcommon
-      xorg.libxkbfile
+      libxkbfile
       pango
       stdenv.cc.cc
       systemd
diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index b5ee9459595a..f0e20f33f83c 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -34,6 +34,7 @@
   unzip,
   xdg-utils,
   xorg,
+  libxkbfile,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "bloodhound";
@@ -84,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
-    xorg.libxkbfile
+    libxkbfile
     xorg.libxshmfence
   ];
 
diff --git a/pkgs/by-name/ci/cinnamon-desktop/package.nix b/pkgs/by-name/ci/cinnamon-desktop/package.nix
index 56fafa564c12..716aeef1060a 100644
--- a/pkgs/by-name/ci/cinnamon-desktop/package.nix
+++ b/pkgs/by-name/ci/cinnamon-desktop/package.nix
@@ -15,6 +15,7 @@
   systemd,
   xkeyboard_config,
   xorg,
+  libxkbfile,
   wrapGAppsHook3,
   glib,
 }:
@@ -46,7 +47,7 @@ stdenv.mkDerivation rec {
     isocodes
     systemd
     xkeyboard_config
-    xorg.libxkbfile
+    libxkbfile
     xorg.libXext
     xorg.libXrandr
   ];
diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
index fe6a05d37577..d9d92ce54de6 100644
--- a/pkgs/by-name/cl/clickup/package.nix
+++ b/pkgs/by-name/cl/clickup/package.nix
@@ -17,7 +17,7 @@ let
 
   appimage = appimageTools.wrapType2 {
     inherit pname version src;
-    extraPkgs = pkgs: [ pkgs.xorg.libxkbfile ];
+    extraPkgs = pkgs: [ pkgs.libxkbfile ];
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 86d0566d7197..3fdc8f2ec3db 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -60,7 +60,7 @@ buildFHSEnv {
       xorg.libXScrnSaver
       xorg.libXrandr
       libxcb
-      xorg.libxkbfile
+      libxkbfile
       xorg.libxshmfence
       xorg.xcbutil
       xorg.xcbutilimage
diff --git a/pkgs/by-name/li/libuiohook/package.nix b/pkgs/by-name/li/libuiohook/package.nix
index f1924f0378ce..200b4ba52c7a 100644
--- a/pkgs/by-name/li/libuiohook/package.nix
+++ b/pkgs/by-name/li/libuiohook/package.nix
@@ -10,6 +10,7 @@
   libxkbcommon,
   xinput,
   xorg,
+  libxkbfile,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,7 +41,7 @@ stdenv.mkDerivation rec {
     xorg.libXt
     xorg.libXtst
     xorg.libXext
-    xorg.libxkbfile
+    libxkbfile
   ];
 
   outputs = [
diff --git a/pkgs/by-name/li/libxklavier/package.nix b/pkgs/by-name/li/libxklavier/package.nix
index cecbb5d42260..8aa3bb9b82c5 100644
--- a/pkgs/by-name/li/libxklavier/package.nix
+++ b/pkgs/by-name/li/libxklavier/package.nix
@@ -9,6 +9,7 @@
   xkeyboard_config,
   libxml2,
   xorg,
+  libxkbfile,
   docbook_xsl,
   glib,
   isocodes,
@@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
     libxml2
     xorg.libICE
     glib
-    xorg.libxkbfile
+    libxkbfile
     isocodes
   ];
 
diff --git a/pkgs/by-name/ma/mailspring/linux.nix b/pkgs/by-name/ma/mailspring/linux.nix
index db2be8ddefcf..618c4dc1d6b4 100644
--- a/pkgs/by-name/ma/mailspring/linux.nix
+++ b/pkgs/by-name/ma/mailspring/linux.nix
@@ -19,6 +19,7 @@
   openssl,
   udev,
   xorg,
+  libxkbfile,
   libgbm,
   libdrm,
   libappindicator,
@@ -46,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libkrb5
     libsecret
     nss
-    xorg.libxkbfile
+    libxkbfile
     xorg.libXdamage
     xorg.libXScrnSaver
     xorg.libXtst
diff --git a/pkgs/by-name/ma/marktext/package.nix b/pkgs/by-name/ma/marktext/package.nix
index a272bb06e9b4..6852863ba82a 100644
--- a/pkgs/by-name/ma/marktext/package.nix
+++ b/pkgs/by-name/ma/marktext/package.nix
@@ -9,6 +9,7 @@
   electron,
   python3,
   xorg,
+  libxkbfile,
   fontconfig,
   node-gyp-build,
   ripgrep,
@@ -59,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libsecret
     xorg.libX11
-    xorg.libxkbfile
+    libxkbfile
     fontconfig
     xorg.xorgproto
   ];
diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index 90a203a609f4..e8a12f2ce84e 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -9,6 +9,7 @@
   runtimeShell,
   gtk3,
   xorg,
+  libxkbfile,
   glib,
   cairo,
   pango,
@@ -101,7 +102,7 @@ let
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
-    xorg.libxkbfile
+    libxkbfile
     xorg.libxshmfence
     (lib.getLib stdenv.cc.cc)
   ];
diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index 2ed97fb3eba2..a460fa99328a 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -108,7 +108,7 @@ let
           xorg.libXext
           xorg.libXi
           xorg.libXinerama
-          xorg.libxkbfile
+          libxkbfile
           xorg.libXrandr
           xorg.libXrender
           xorg.libXScrnSaver
diff --git a/pkgs/by-name/on/onboard/package.nix b/pkgs/by-name/on/onboard/package.nix
index 196243d55289..60bee95ae1bc 100644
--- a/pkgs/by-name/on/onboard/package.nix
+++ b/pkgs/by-name/on/onboard/package.nix
@@ -27,6 +27,7 @@
   python3,
   wrapGAppsHook3,
   xorg,
+  libxkbfile,
   yelp,
 }:
 
@@ -93,7 +94,7 @@ python3.pkgs.buildPythonApplication rec {
     mousetweaks
     udev
     xorg.libXtst
-    xorg.libxkbfile
+    libxkbfile
   ]
   ++ lib.optional atspiSupport at-spi2-core;
 
diff --git a/pkgs/by-name/op/openvscode-server/package.nix b/pkgs/by-name/op/openvscode-server/package.nix
index 70b9ab87a01c..1bd72bb3de2f 100644
--- a/pkgs/by-name/op/openvscode-server/package.nix
+++ b/pkgs/by-name/op/openvscode-server/package.nix
@@ -15,6 +15,7 @@
   libsecret,
   libkrb5,
   xorg,
+  libxkbfile,
   ripgrep,
   cctools,
   nixosTests,
@@ -109,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionals (!stdenv.hostPlatform.isDarwin) [ libsecret ]
     ++ [
       xorg.libX11
-      xorg.libxkbfile
+      libxkbfile
       libkrb5
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
index 6664adc2038d..1a03749c4720 100644
--- a/pkgs/by-name/pi/pixinsight/package.nix
+++ b/pkgs/by-name/pi/pixinsight/package.nix
@@ -28,6 +28,7 @@
   libxkbcommon,
   libxcb,
   xorg,
+  libxkbfile,
   wayland,
   libudev0-shim,
   bubblewrap,
@@ -158,7 +159,7 @@ let
         xorg.libXext
         xorg.libXfixes
         xorg.libXrandr
-        xorg.libxkbfile
+        libxkbfile
       ];
 
     profile = ''
diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index 295df2009c6a..01796d480f50 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -19,6 +19,7 @@
   openssl,
   stdenv,
   xorg,
+  libxkbfile,
 }:
 let
   pname = "positron-bin";
@@ -60,7 +61,7 @@ stdenv.mkDerivation {
     xorg.libX11
     xorg.libXcomposite
     xorg.libXdamage
-    xorg.libxkbfile
+    libxkbfile
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     blas
diff --git a/pkgs/by-name/pu/pulsar/package.nix b/pkgs/by-name/pu/pulsar/package.nix
index e99a40a998bd..7524cb3f6675 100644
--- a/pkgs/by-name/pu/pulsar/package.nix
+++ b/pkgs/by-name/pu/pulsar/package.nix
@@ -19,6 +19,7 @@
   nss,
   nspr,
   xorg,
+  libxkbfile,
   libxcb,
   libdrm,
   libsecret,
@@ -72,7 +73,7 @@ let
     xorg.libXrandr
     xorg.libxshmfence
     libxkbcommon
-    xorg.libxkbfile
+    libxkbfile
     pango
     stdenv.cc.cc
     systemd
@@ -103,7 +104,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     gtk3
-    xorg.libxkbfile
+    libxkbfile
   ];
 
   dontBuild = true;
diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
index 19803493f3f8..28f3993491f6 100644
--- a/pkgs/by-name/si/sidequest/package.nix
+++ b/pkgs/by-name/si/sidequest/package.nix
@@ -21,6 +21,7 @@
   nspr,
   libdrm,
   xorg,
+  libxkbfile,
   libxcb,
   libxkbcommon,
   libxshmfence,
@@ -103,7 +104,7 @@ let
             xorg.libXrandr
             xorg.libxshmfence
             libxkbcommon
-            xorg.libxkbfile
+            libxkbfile
             pango
             (lib.getLib stdenv.cc.cc)
             systemd
diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
index 03f6f10b21d0..b2b8db03cb9f 100644
--- a/pkgs/by-name/sl/slack/linux.nix
+++ b/pkgs/by-name/sl/slack/linux.nix
@@ -41,6 +41,7 @@
   wayland,
   xdg-utils,
   xorg,
+  libxkbfile,
 }:
 stdenv.mkDerivation rec {
   inherit
@@ -94,7 +95,7 @@ stdenv.mkDerivation rec {
       xorg.libXrandr
       xorg.libXrender
       xorg.libXtst
-      xorg.libxkbfile
+      libxkbfile
       xorg.libxshmfence
     ]
     + ":${lib.getLib stdenv.cc.cc}/lib64";
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index b0bfdf46681d..2054db2004f3 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  libxkbfile,
   libpciaccess,
   xkeyboard_config,
   zlib,
@@ -146,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
       xorg.libXi
       xorg.libSM
       xorg.libXft
-      xorg.libxkbfile
+      libxkbfile
       xorg.libXfont2
       libpciaccess
       libGLU
diff --git a/pkgs/by-name/vk/vk-messenger/package.nix b/pkgs/by-name/vk/vk-messenger/package.nix
index 400451755024..78db87335f8a 100644
--- a/pkgs/by-name/vk/vk-messenger/package.nix
+++ b/pkgs/by-name/vk/vk-messenger/package.nix
@@ -6,6 +6,7 @@
   undmg,
   autoPatchelfHook,
   xorg,
+  libxkbfile,
   gtk3,
   nss,
   alsa-lib,
@@ -65,7 +66,7 @@ let
       xorg.libXdamage
       xorg.libXtst
       xorg.libXScrnSaver
-      xorg.libxkbfile
+      libxkbfile
       gtk3
       nss
       alsa-lib
diff --git a/pkgs/by-name/wo/wootility/package.nix b/pkgs/by-name/wo/wootility/package.nix
index 577b8c22bb3a..2162cda65796 100644
--- a/pkgs/by-name/wo/wootility/package.nix
+++ b/pkgs/by-name/wo/wootility/package.nix
@@ -39,7 +39,7 @@ appimageTools.wrapType2 {
 
   extraPkgs =
     pkgs: with pkgs; [
-      xorg.libxkbfile
+      libxkbfile
     ];
 
   meta = {
diff --git a/pkgs/by-name/xa/xapp/package.nix b/pkgs/by-name/xa/xapp/package.nix
index e941332d231a..e2d6fba185fd 100644
--- a/pkgs/by-name/xa/xapp/package.nix
+++ b/pkgs/by-name/xa/xapp/package.nix
@@ -6,7 +6,7 @@
   libgnomekbd,
   gdk-pixbuf,
   cairo,
-  xorg,
+  libxkbfile,
   meson,
   ninja,
   pkg-config,
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     ))
     libgnomekbd
     gdk-pixbuf
-    xorg.libxkbfile
+    libxkbfile
     python3.pkgs.pygobject3 # for .pc file
     mate.mate-panel # for gobject-introspection
     dbus
diff --git a/pkgs/by-name/xm/xmind/package.nix b/pkgs/by-name/xm/xmind/package.nix
index 517c1a84df1f..c80558ca0170 100644
--- a/pkgs/by-name/xm/xmind/package.nix
+++ b/pkgs/by-name/xm/xmind/package.nix
@@ -18,6 +18,7 @@
   alsa-lib,
   expat,
   xorg,
+  libxkbfile,
   libxcb,
   libgbm,
   systemd,
@@ -47,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXdamage
     xorg.libXfixes
     xorg.libXrandr
-    xorg.libxkbfile
+    libxkbfile
     glib
     at-spi2-atk
     cairo
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 946c4d67c83e..ae5bf5e10521 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -42,6 +42,7 @@
   xauth,
   xdg-utils,
   xorg,
+  libxkbfile,
   xf86-video-dummy,
   xorgserver,
   xxHash,
@@ -133,7 +134,7 @@ effectiveBuildPythonApplication rec {
     xorg.libXdamage
     xorg.libXfixes
     xorg.libXi
-    xorg.libxkbfile
+    libxkbfile
     xorg.libXrandr
     xorg.libXrender
     xorg.libXres
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index a8cdfd285ad2..86262bf3e815 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -21,6 +21,7 @@
   pkgsBuildBuild,
 
   xorg,
+  libxkbfile,
   libpciaccess,
   libXcursor,
   libXScrnSaver,
@@ -387,7 +388,7 @@ qtModule (
       xorg.libXcomposite
       xorg.libXdamage
       libdrm
-      xorg.libxkbfile
+      libxkbfile
 
     ]
     ++ lib.optionals pipewireSupport [
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 8f5c470a1dbf..abdc1b8c25ec 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -16,6 +16,7 @@
   which,
   nodejs,
   xorg,
+  libxkbfile,
   libpciaccess,
   libXcursor,
   libXScrnSaver,
@@ -264,7 +265,7 @@ qtModule {
     xorg.libXcomposite
     xorg.libXdamage
     libdrm
-    xorg.libxkbfile
+    libxkbfile
     libxshmfence
     libXi
     xorg.libXext
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index 71c78f1095c2..6758cc10e594 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -52,7 +52,7 @@ deployAndroidPackage {
       xorg.libXtst
       xorg.libICE
       xorg.libSM
-      xorg.libxkbfile
+      libxkbfile
       xorg.libxshmfence
     ])
     ++ lib.optional (os == "linux" && stdenv.isx86_64) pkgsi686Linux.glibc;
diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index 05beb2cdc917..82411fb2ad85 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -25,6 +25,7 @@
   nss,
   nspr,
   xorg,
+  libxkbfile,
   libxcb,
   pango,
   systemd,
@@ -109,7 +110,7 @@ let
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
-    xorg.libxkbfile
+    libxkbfile
     pango
     pciutils
     stdenv.cc.cc
diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
index 2494fa1e5e11..77d757ac14b5 100644
--- a/pkgs/servers/code-server/default.nix
+++ b/pkgs/servers/code-server/default.nix
@@ -17,6 +17,7 @@
   node-gyp,
   libsecret,
   xorg,
+  libxkbfile,
   ripgrep,
   cctools,
   xcbuild,
@@ -138,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     xorg.libX11
-    xorg.libxkbfile
+    libxkbfile
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libsecret
diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index 93d6a49bcc38..aa9bea3b4f9e 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -26,6 +26,7 @@
   xkbcomp,
   xkeyboard_config,
   xorg,
+  libxkbfile,
   libfontenc,
   xterm,
 }:
@@ -82,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXdmcp # for -DTVNC_SYSTEMX11=1
     xorg.libXext
     xorg.libXfont2 # for -DTVNC_SYSTEMX11=1
-    xorg.libxkbfile # for -DTVNC_SYSTEMX11=1
+    libxkbfile # for -DTVNC_SYSTEMX11=1
     xorg.libxshmfence
     xorg.libXi
     mesa-gl-headers # for -DTVNC_SYSTEMX11=1
