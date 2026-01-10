From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] treewide: rename all references to xorg.libxshmfence to libxshmfence
Date: Sat, 10 Jan 2026 21:51:16 +0000
Message-ID: <478832.patch.1bc8bcfed05b@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/1bc8bcfed05b75c8844226f1e8e92b8ab8fc7733
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/networking/dropbox/default.nix              | 2 +-
 .../networking/instant-messengers/ferdium/default.nix         | 4 ++--
 pkgs/applications/office/libreoffice/default.nix              | 3 ++-
 pkgs/applications/window-managers/awesome/default.nix         | 3 ++-
 pkgs/by-name/an/anki-bin/package.nix                          | 2 +-
 pkgs/by-name/ap/appgate-sdp/package.nix                       | 3 ++-
 pkgs/by-name/av/avocode/package.nix                           | 3 ++-
 pkgs/by-name/az/azuredatastudio/package.nix                   | 3 ++-
 pkgs/by-name/ba/badlion-client/package.nix                    | 2 +-
 pkgs/by-name/bl/bloodhound/package.nix                        | 2 +-
 pkgs/by-name/ce/cef-binary/package.nix                        | 3 ++-
 pkgs/by-name/el/electron-fiddle/package.nix                   | 2 +-
 pkgs/by-name/eq/eq10q/package.nix                             | 3 ++-
 pkgs/by-name/ex/exodus/package.nix                            | 3 ++-
 pkgs/by-name/ho/houdini/package.nix                           | 2 +-
 pkgs/by-name/ly/LycheeSlicer/package.nix                      | 4 ++--
 pkgs/by-name/ma/mailspring/linux.nix                          | 3 ++-
 pkgs/by-name/mo/mochi/package.nix                             | 4 ++--
 pkgs/by-name/mo/mongodb-compass/package.nix                   | 3 ++-
 pkgs/by-name/mq/mqttx/package.nix                             | 2 +-
 pkgs/by-name/mu/mullvad-vpn/package.nix                       | 3 ++-
 pkgs/by-name/no/nordpass/package.nix                          | 3 ++-
 pkgs/by-name/pl/plex-desktop/package.nix                      | 3 ++-
 pkgs/by-name/pl/plex-htpc/package.nix                         | 3 ++-
 pkgs/by-name/po/postman/linux.nix                             | 4 ++--
 pkgs/by-name/pu/pulsar/package.nix                            | 3 ++-
 pkgs/by-name/si/sidequest/package.nix                         | 2 +-
 pkgs/by-name/si/signal-desktop-bin/generic.nix                | 4 ++--
 pkgs/by-name/sl/slack/linux.nix                               | 3 ++-
 pkgs/by-name/sp/spotify/linux.nix                             | 3 ++-
 pkgs/by-name/st/staruml/package.nix                           | 3 ++-
 pkgs/by-name/sy/sylk/package.nix                              | 4 ++--
 pkgs/by-name/te/teamspeak6-client/package.nix                 | 3 ++-
 pkgs/by-name/un/unityhub/package.nix                          | 2 +-
 pkgs/by-name/we/wechat-uos/package.nix                        | 3 ++-
 pkgs/by-name/zo/zoom-us/package.nix                           | 2 +-
 pkgs/development/libraries/mesa/default.nix                   | 3 ++-
 pkgs/development/mobile/androidenv/emulator.nix               | 2 +-
 pkgs/development/tools/nwjs/default.nix                       | 3 ++-
 pkgs/tools/admin/turbovnc/default.nix                         | 3 ++-
 40 files changed, 69 insertions(+), 46 deletions(-)

diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 63ba5c2d66a9..722bc6405f2c 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -83,7 +83,7 @@ buildFHSEnv {
       procps
       zlib
       libgbm
-      xorg.libxshmfence
+      libxshmfence
       xorg.libpthreadstubs
       libappindicator
     ];
diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
index 527a8be60df5..dfc9e9f75791 100644
--- a/pkgs/applications/networking/instant-messengers/ferdium/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
@@ -2,7 +2,7 @@
   lib,
   mkFranzDerivation,
   fetchurl,
-  xorg,
+  libxshmfence,
   stdenv,
 }:
 
@@ -29,7 +29,7 @@ mkFranzDerivation rec {
     inherit hash;
   };
 
-  extraBuildInputs = [ xorg.libxshmfence ];
+  extraBuildInputs = [ libxshmfence ];
 
   passthru = {
     updateScript = ./update.sh;
diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index b6207c808046..3f6b1b49ff19 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -39,6 +39,7 @@
   ant,
   cups,
   xorg,
+  libxshmfence,
   fontforge,
   jre21_minimal,
   openssl,
@@ -466,7 +467,7 @@ stdenv.mkDerivation (finalAttrs: {
       libwps
       libxcrypt
       libxml2
-      xorg.libxshmfence
+      libxshmfence
       libxslt
       libzmf
       libwebp
diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index 2a6f39b63b03..514e8245acc5 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -11,6 +11,7 @@
   pkg-config,
   gdk-pixbuf,
   xorg,
+  libxshmfence,
   libxcb,
   libstartup_notification,
   libxdg_basedir,
@@ -126,7 +127,7 @@ stdenv.mkDerivation rec {
     xorg.libXau
     xorg.libXdmcp
     libxcb
-    xorg.libxshmfence
+    libxshmfence
     xorg.xcbutil
     xorg.xcbutilimage
     xorg.xcbutilkeysyms
diff --git a/pkgs/by-name/an/anki-bin/package.nix b/pkgs/by-name/an/anki-bin/package.nix
index eb3e24be8a77..6f68ffefbb8f 100644
--- a/pkgs/by-name/an/anki-bin/package.nix
+++ b/pkgs/by-name/an/anki-bin/package.nix
@@ -94,7 +94,7 @@ let
         pkgs:
         (with pkgs; [
           libxkbfile
-          xorg.libxshmfence
+          libxshmfence
           xcb-util-cursor-HEAD
           krb5
           zstd
diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index 7d62456f66c4..1d9305367f78 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -37,6 +37,7 @@
   systemd,
   xdg-utils,
   xorg,
+  libxshmfence,
   libxkbfile,
   zlib,
 }:
@@ -82,7 +83,7 @@ let
     xorg.libXrender
     xorg.libXtst
     libxkbfile
-    xorg.libxshmfence
+    libxshmfence
     zlib
   ];
 in
diff --git a/pkgs/by-name/av/avocode/package.nix b/pkgs/by-name/av/avocode/package.nix
index bca2adfcc5a4..742a9b2c9c5a 100644
--- a/pkgs/by-name/av/avocode/package.nix
+++ b/pkgs/by-name/av/avocode/package.nix
@@ -22,6 +22,7 @@
   udev,
   adwaita-icon-theme,
   xorg,
+  libxshmfence,
   libxcb,
   mozjpeg,
   makeWrapper,
@@ -63,7 +64,7 @@ stdenv.mkDerivation rec {
     udev
     xorg.libX11
     libxcb
-    xorg.libxshmfence
+    libxshmfence
     libxkbcommon
     xorg.libXi
     xorg.libXcursor
diff --git a/pkgs/by-name/az/azuredatastudio/package.nix b/pkgs/by-name/az/azuredatastudio/package.nix
index 1cd604b4ab5b..2db8ae8d26b9 100644
--- a/pkgs/by-name/az/azuredatastudio/package.nix
+++ b/pkgs/by-name/az/azuredatastudio/package.nix
@@ -30,6 +30,7 @@
   systemd,
   wrapGAppsHook3,
   xorg,
+  libxshmfence,
   libxkbfile,
   libxcb,
   zlib,
@@ -173,7 +174,7 @@ stdenv.mkDerivation rec {
       xorg.libXext
       xorg.libXfixes
       xorg.libXrandr
-      xorg.libxshmfence
+      libxshmfence
       libxkbcommon
       libxkbfile
       pango
diff --git a/pkgs/by-name/ba/badlion-client/package.nix b/pkgs/by-name/ba/badlion-client/package.nix
index ebf0608ffc83..adc6ad57e857 100644
--- a/pkgs/by-name/ba/badlion-client/package.nix
+++ b/pkgs/by-name/ba/badlion-client/package.nix
@@ -30,7 +30,7 @@ appimageTools.wrapAppImage rec {
       --set APPIMAGE 1
   '';
 
-  extraPkgs = pkgs: [ pkgs.xorg.libxshmfence ];
+  extraPkgs = pkgs: [ pkgs.libxshmfence ];
 
   meta = {
     description = "Most Complete All-In-One Mod Library for Minecraft with 100+ Mods, FPS Improvements, and more";
diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index f0e20f33f83c..5de52164ffdb 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXrender
     xorg.libXtst
     libxkbfile
-    xorg.libxshmfence
+    libxshmfence
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index b0536d248d55..ff55ada67f93 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -22,6 +22,7 @@
   udev,
   systemdLibs,
   xorg,
+  libxshmfence,
   libxcb,
   version ? "142.0.10",
   gitRevision ? "29548e2",
@@ -63,7 +64,7 @@ let
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
-    xorg.libxshmfence
+    libxshmfence
   ];
 
   selectSystem =
diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
index 863c655e9e2b..b75176998c03 100644
--- a/pkgs/by-name/el/electron-fiddle/package.nix
+++ b/pkgs/by-name/el/electron-fiddle/package.nix
@@ -141,7 +141,7 @@ buildFHSEnv {
       gdk-pixbuf
 
       # for running Electron before 16.0.0 inside
-      xorg.libxshmfence
+      libxshmfence
 
       # for running Electron before 11.0.0 inside
       xorg.libXcursor
diff --git a/pkgs/by-name/eq/eq10q/package.nix b/pkgs/by-name/eq/eq10q/package.nix
index 3e758c0c94ca..3183a6e45bc7 100644
--- a/pkgs/by-name/eq/eq10q/package.nix
+++ b/pkgs/by-name/eq/eq10q/package.nix
@@ -10,6 +10,7 @@
   lv2,
   pkg-config,
   xorg,
+  libxshmfence,
 }:
 stdenv.mkDerivation rec {
   pname = "eq10q";
@@ -30,7 +31,7 @@ stdenv.mkDerivation rec {
     lv2
     xorg.libpthreadstubs
     xorg.libXdmcp
-    xorg.libxshmfence
+    libxshmfence
   ];
 
   patches = [
diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index fdca3d002084..60f3540d05ec 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -13,6 +13,7 @@
   cairo,
   gdk-pixbuf,
   xorg,
+  libxshmfence,
   libxcb,
   xorg_sys_opengl,
   util-linux,
@@ -72,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
         xorg.libXfixes
         xorg.libXi
         xorg.libXrender
-        xorg.libxshmfence
+        libxshmfence
         xorg.libXtst
         xorg_sys_opengl
         util-linux
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 3fdc8f2ec3db..31fb30d52286 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -61,7 +61,7 @@ buildFHSEnv {
       xorg.libXrandr
       libxcb
       libxkbfile
-      xorg.libxshmfence
+      libxshmfence
       xorg.xcbutil
       xorg.xcbutilimage
       xorg.xcbutilrenderutil
diff --git a/pkgs/by-name/ly/LycheeSlicer/package.nix b/pkgs/by-name/ly/LycheeSlicer/package.nix
index 7185edc7935e..be37edf31f4b 100644
--- a/pkgs/by-name/ly/LycheeSlicer/package.nix
+++ b/pkgs/by-name/ly/LycheeSlicer/package.nix
@@ -3,7 +3,7 @@
   fetchurl,
   makeDesktopItem,
   lib,
-  xorg,
+  libxshmfence,
   wayland,
   wayland-protocols,
 }:
@@ -42,7 +42,7 @@ appimageTools.wrapType2 {
   '';
 
   extraPkgs = _: [
-    xorg.libxshmfence
+    libxshmfence
     wayland
     wayland-protocols
   ];
diff --git a/pkgs/by-name/ma/mailspring/linux.nix b/pkgs/by-name/ma/mailspring/linux.nix
index 618c4dc1d6b4..23d5dc066f4d 100644
--- a/pkgs/by-name/ma/mailspring/linux.nix
+++ b/pkgs/by-name/ma/mailspring/linux.nix
@@ -19,6 +19,7 @@
   openssl,
   udev,
   xorg,
+  libxshmfence,
   libxkbfile,
   libgbm,
   libdrm,
@@ -51,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXdamage
     xorg.libXScrnSaver
     xorg.libXtst
-    xorg.libxshmfence
+    libxshmfence
     libgbm
     libdrm
   ];
diff --git a/pkgs/by-name/mo/mochi/package.nix b/pkgs/by-name/mo/mochi/package.nix
index 22b87f1a4e5d..a9a63fad183b 100644
--- a/pkgs/by-name/mo/mochi/package.nix
+++ b/pkgs/by-name/mo/mochi/package.nix
@@ -5,7 +5,7 @@
   fetchzip,
   lib,
   stdenvNoCC,
-  xorg,
+  libxshmfence,
 }:
 
 let
@@ -22,7 +22,7 @@ let
 
     appimageContents = appimageTools.extractType2 { inherit pname version src; };
 
-    extraPkgs = pkgs: [ xorg.libxshmfence ];
+    extraPkgs = pkgs: [ libxshmfence ];
 
     extraInstallCommands = ''
       install -Dm444 ${appimageContents}/${pname}.desktop -t $out/share/applications/
diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index e8a12f2ce84e..03bacfaf8a8e 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -9,6 +9,7 @@
   runtimeShell,
   gtk3,
   xorg,
+  libxshmfence,
   libxkbfile,
   glib,
   cairo,
@@ -103,7 +104,7 @@ let
     xorg.libXrender
     xorg.libXtst
     libxkbfile
-    xorg.libxshmfence
+    libxshmfence
     (lib.getLib stdenv.cc.cc)
   ];
 in
diff --git a/pkgs/by-name/mq/mqttx/package.nix b/pkgs/by-name/mq/mqttx/package.nix
index b05448f26df2..8e6caa95094f 100644
--- a/pkgs/by-name/mq/mqttx/package.nix
+++ b/pkgs/by-name/mq/mqttx/package.nix
@@ -35,7 +35,7 @@ in
 appimageTools.wrapType2 {
   inherit pname version src;
 
-  extraPkgs = pkgs: [ pkgs.xorg.libxshmfence ];
+  extraPkgs = pkgs: [ pkgs.libxshmfence ];
 
   extraInstallCommands = ''
     install -m 444 -D ${appimageContents}/${pname}.desktop $out/share/applications/${pname}.desktop
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 2008ce9eeb35..da77317bcb7b 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -21,6 +21,7 @@
   libGL,
   wayland,
   xorg,
+  libxshmfence,
   libxcb,
   autoPatchelfHook,
   systemd,
@@ -62,7 +63,7 @@ let
     xorg.libXrender
     xorg.libXtst
     libxcb
-    xorg.libxshmfence
+    libxshmfence
     nspr
     nss
     systemd
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index 393a81542a36..ae3ad8c13851 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxshmfence,
   libxcb,
   alsa-lib,
   freetype,
@@ -84,7 +85,7 @@ let
     xorg.libXrandr
     xorg.libXrender
     xorg.libXScrnSaver
-    xorg.libxshmfence
+    libxshmfence
     xorg.libXtst
     zlib
   ];
diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 6dae4b0a9212..29ee4fcaa4cb 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  libxshmfence,
 }:
 let
   pname = "plex-desktop";
@@ -71,7 +72,7 @@ let
       xorg.libXrandr
       xorg.libXrender
       xorg.libXtst
-      xorg.libxshmfence
+      libxshmfence
       xorg.xcbutilimage
       xorg.xcbutilkeysyms
       xorg.xcbutilrenderutil
diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
index 9c7332c7c405..7ec794e21c31 100644
--- a/pkgs/by-name/pl/plex-htpc/package.nix
+++ b/pkgs/by-name/pl/plex-htpc/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  libxshmfence,
 }:
 let
   pname = "plex-htpc";
@@ -71,7 +72,7 @@ let
       xorg.libXrandr
       xorg.libXrender
       xorg.libXtst
-      xorg.libxshmfence
+      libxshmfence
       xorg.xcbutilimage
       xorg.xcbutilkeysyms
       xorg.xcbutilrenderutil
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 19649cdcb423..441f1a224a49 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -38,7 +38,7 @@
   nss,
   pango,
   udev,
-  xorg,
+  libxshmfence,
   libxcb,
   bintools,
   makeDesktopItem,
@@ -142,7 +142,7 @@ stdenv.mkDerivation {
           pango
           udev
           libxcb
-          xorg.libxshmfence
+          libxshmfence
         ]
       }" $file
     done
diff --git a/pkgs/by-name/pu/pulsar/package.nix b/pkgs/by-name/pu/pulsar/package.nix
index 7524cb3f6675..77c0decda28a 100644
--- a/pkgs/by-name/pu/pulsar/package.nix
+++ b/pkgs/by-name/pu/pulsar/package.nix
@@ -19,6 +19,7 @@
   nss,
   nspr,
   xorg,
+  libxshmfence,
   libxkbfile,
   libxcb,
   libdrm,
@@ -71,7 +72,7 @@ let
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
-    xorg.libxshmfence
+    libxshmfence
     libxkbcommon
     libxkbfile
     pango
diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
index 28f3993491f6..9932d59da6ca 100644
--- a/pkgs/by-name/si/sidequest/package.nix
+++ b/pkgs/by-name/si/sidequest/package.nix
@@ -102,7 +102,7 @@ let
             xorg.libXext
             xorg.libXfixes
             xorg.libXrandr
-            xorg.libxshmfence
+            libxshmfence
             libxkbcommon
             libxkbfile
             pango
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index e30357701a6f..e3fceeb84726 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -23,7 +23,7 @@
   fontconfig,
   dbus,
   libX11,
-  xorg,
+  libxshmfence,
   libxcb,
   libXi,
   libXcursor,
@@ -189,7 +189,7 @@ stdenv.mkDerivation rec {
     pango
     systemdLibs
     libxcb
-    xorg.libxshmfence
+    libxshmfence
   ];
 
   runtimeDependencies = [
diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
index b2b8db03cb9f..72b8bbfe5673 100644
--- a/pkgs/by-name/sl/slack/linux.nix
+++ b/pkgs/by-name/sl/slack/linux.nix
@@ -41,6 +41,7 @@
   wayland,
   xdg-utils,
   xorg,
+  libxshmfence,
   libxkbfile,
 }:
 stdenv.mkDerivation rec {
@@ -96,7 +97,7 @@ stdenv.mkDerivation rec {
       xorg.libXrender
       xorg.libXtst
       libxkbfile
-      xorg.libxshmfence
+      libxshmfence
     ]
     + ":${lib.getLib stdenv.cc.cc}/lib64";
 
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index b89e062726e0..9d9f03179387 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxshmfence,
   libxcb,
   alsa-lib,
   makeShellWrapper,
@@ -93,7 +94,7 @@ let
     xorg.libXrandr
     xorg.libXrender
     xorg.libXScrnSaver
-    xorg.libxshmfence
+    libxshmfence
     xorg.libXtst
     zlib
   ];
diff --git a/pkgs/by-name/st/staruml/package.nix b/pkgs/by-name/st/staruml/package.nix
index 9a211edc51e1..378a91809147 100644
--- a/pkgs/by-name/st/staruml/package.nix
+++ b/pkgs/by-name/st/staruml/package.nix
@@ -9,6 +9,7 @@
   glib,
   systemd,
   xorg,
+  libxshmfence,
   libxcb,
   nss,
   nspr,
@@ -86,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
           xorg.libXi
           xorg.libXrender
           xorg.libXtst
-          xorg.libxshmfence
+          libxshmfence
           libxkbcommon
           nss
           nspr
diff --git a/pkgs/by-name/sy/sylk/package.nix b/pkgs/by-name/sy/sylk/package.nix
index 2ff7d56aefc2..f96678b48724 100644
--- a/pkgs/by-name/sy/sylk/package.nix
+++ b/pkgs/by-name/sy/sylk/package.nix
@@ -2,7 +2,7 @@
   appimageTools,
   fetchurl,
   lib,
-  xorg,
+  libxshmfence,
 }:
 
 appimageTools.wrapType2 rec {
@@ -15,7 +15,7 @@ appimageTools.wrapType2 rec {
   };
 
   extraPkgs = pkgs: [
-    xorg.libxshmfence
+    libxshmfence
   ];
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index 20b054a85dd1..488767ef8f3f 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -27,6 +27,7 @@
   udev,
   libGL,
   xorg,
+  libxshmfence,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -63,7 +64,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     xorg.libXScrnSaver
     xorg.libXdamage
     xorg.libXfixes
-    xorg.libxshmfence
+    libxshmfence
     xorg.libXtst
   ];
 
diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index b4acc4f5903c..e418def41ba8 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
         xorg.libXdamage
         xorg.libXfixes
         libxcb
-        xorg.libxshmfence
+        libxshmfence
         xorg.libXScrnSaver
         xorg.libXtst
 
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 4a3ac22a3e07..8c054b38a787 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -7,6 +7,7 @@
   nss,
   nspr,
   xorg,
+  libxshmfence,
   libxcb,
   pango,
   zlib,
@@ -80,7 +81,7 @@ let
     xorg.libICE
     libxcb
     libxkbcommon
-    xorg.libxshmfence
+    libxshmfence
     xorg.libXi
     xorg.libXft
     xorg.libXcursor
diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 59bd113c4014..ae9955a517b9 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -205,7 +205,7 @@ let
       pkgs.xorg.libXrender
       pkgs.xorg.libXtst
       pkgs.libxcb
-      pkgs.xorg.libxshmfence
+      pkgs.libxshmfence
       pkgs.xorg.xcbutilcursor
       pkgs.xorg.xcbutilimage
       pkgs.xorg.xcbutilkeysyms
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 04b50824d717..ca17f925ce1f 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -40,6 +40,7 @@
   wayland-scanner,
   xcbutilkeysyms,
   xorg,
+  libxshmfence,
   libxcb,
   zstd,
   enablePatentEncumberedCodecs ? true,
@@ -273,7 +274,7 @@ stdenv.mkDerivation {
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
-    xorg.libxshmfence
+    libxshmfence
     xorg.libXxf86vm
     llvmPackages.clang
     llvmPackages.clang-unwrapped
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index 6758cc10e594..f86a6c0ce751 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -53,7 +53,7 @@ deployAndroidPackage {
       xorg.libICE
       xorg.libSM
       libxkbfile
-      xorg.libxshmfence
+      libxshmfence
     ])
     ++ lib.optional (os == "linux" && stdenv.isx86_64) pkgsi686Linux.glibc;
   patchInstructions =
diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index fed84d634edc..1be64f8dc31b 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -35,6 +35,7 @@
   systemd,
   udev,
   xorg,
+  libxshmfence,
 }:
 
 let
@@ -75,7 +76,7 @@ let
       xorg.libXrandr
       xorg.libXrender
       xorg.libXtst
-      xorg.libxshmfence
+      libxshmfence
       # libnw-specific (not chromium dependencies)
       ffmpeg
       libxcb
diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index aa9bea3b4f9e..b81514ba02eb 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -26,6 +26,7 @@
   xkbcomp,
   xkeyboard_config,
   xorg,
+  libxshmfence,
   libxkbfile,
   libfontenc,
   xterm,
@@ -84,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXext
     xorg.libXfont2 # for -DTVNC_SYSTEMX11=1
     libxkbfile # for -DTVNC_SYSTEMX11=1
-    xorg.libxshmfence
+    libxshmfence
     xorg.libXi
     mesa-gl-headers # for -DTVNC_SYSTEMX11=1
     xorg.pixman # for -DTVNC_SYSTEMX11=1
