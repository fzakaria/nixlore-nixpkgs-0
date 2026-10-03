From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for Electron and browser-based desktop apps
Date: Sat, 03 Oct 2026 13:43:28 +0000
Message-ID: <569811.patch.73a2359945e1@nixpkgs.nixlore.dev>
In-Reply-To: <569811@nixpkgs.nixlore.dev>
References: <569811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569811/commits/73a2359945e1047e689c78423d578ee8c40c090a
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/linux.nix | 4 ++--
 pkgs/by-name/ai/airtame/package.nix                | 4 ++--
 pkgs/by-name/al/alfaview/package.nix               | 4 ++--
 pkgs/by-name/an/antigravity-hub/package.nix        | 4 ++--
 pkgs/by-name/az/azuredatastudio/package.nix        | 4 ++--
 pkgs/by-name/be/beekeeper-studio/package.nix       | 4 ++--
 pkgs/by-name/ce/celestegame/package.nix            | 2 +-
 pkgs/by-name/ci/citrix-workspace/package.nix       | 4 ++--
 pkgs/by-name/en/envision/package.nix               | 2 +-
 pkgs/by-name/ex/exodus/package.nix                 | 4 ++--
 pkgs/by-name/fe/feishu/package.nix                 | 4 ++--
 pkgs/by-name/ge/genymotion/package.nix             | 4 ++--
 pkgs/by-name/go/google-chrome/package.nix          | 4 ++--
 pkgs/by-name/ha/hakuneko/package.nix               | 4 ++--
 pkgs/by-name/he/hey-mail/package.nix               | 4 ++--
 pkgs/by-name/le/legends-of-equestria/package.nix   | 4 ++--
 pkgs/by-name/mi/microsoft-edge/package.nix         | 4 ++--
 pkgs/by-name/mo/mongodb-compass/package.nix        | 4 ++--
 pkgs/by-name/ne/nemu/package.nix                   | 4 ++--
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix | 4 ++--
 pkgs/by-name/no/nordpass/package.nix               | 4 ++--
 pkgs/by-name/nw/nwjs/package.nix                   | 4 ++--
 pkgs/by-name/pe/pencil/package.nix                 | 4 ++--
 pkgs/by-name/pi/pineflash/package.nix              | 4 ++--
 pkgs/by-name/pl/plasticity/package.nix             | 4 ++--
 pkgs/by-name/po/positron-bin/package.nix           | 4 ++--
 pkgs/by-name/pu/pulsar/package.nix                 | 4 ++--
 pkgs/by-name/qq/qq/package.nix                     | 4 ++--
 pkgs/by-name/si/sidequest/package.nix              | 4 ++--
 pkgs/by-name/sp/spotify/linux.nix                  | 4 ++--
 pkgs/by-name/st/staruml/package.nix                | 4 ++--
 pkgs/by-name/ti/ticktick/package.nix               | 4 ++--
 pkgs/by-name/ti/tidal-hifi/package.nix             | 4 ++--
 pkgs/by-name/tr/tradingview/package.nix            | 4 ++--
 pkgs/by-name/up/upwork/package.nix                 | 6 +++---
 pkgs/by-name/vi/vivaldi/package.nix                | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix             | 4 ++--
 pkgs/by-name/xm/xmind/package.nix                  | 4 ++--
 38 files changed, 75 insertions(+), 75 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/linux.nix b/pkgs/applications/editors/android-studio/linux.nix
index 7a79ab2d3bd9..4ea463cfecdb 100644
--- a/pkgs/applications/editors/android-studio/linux.nix
+++ b/pkgs/applications/editors/android-studio/linux.nix
@@ -64,7 +64,7 @@
   setxkbmap,
   lib,
   stdenv,
-  systemd,
+  systemdLibs,
   unzip,
   usbutils,
   which,
@@ -190,7 +190,7 @@ let
             libpng
             nspr
             nss_latest
-            systemd
+            systemdLibs
 
             # For GTKLookAndFeel
             gtk3
diff --git a/pkgs/by-name/ai/airtame/package.nix b/pkgs/by-name/ai/airtame/package.nix
index 54ca7d7333a7..20e774b63ceb 100644
--- a/pkgs/by-name/ai/airtame/package.nix
+++ b/pkgs/by-name/ai/airtame/package.nix
@@ -31,7 +31,7 @@
   lib,
   libnotify,
   libappindicator,
-  systemd,
+  systemdLibs,
   pciutils,
 }:
 let
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = deps;
   runtimeDependencies = [
-    (lib.getLib systemd)
+    (lib.getLib systemdLibs)
     libnotify
     libappindicator
     pulseaudio
diff --git a/pkgs/by-name/al/alfaview/package.nix b/pkgs/by-name/al/alfaview/package.nix
index ce7c9c69dcae..404fb22e4bc2 100644
--- a/pkgs/by-name/al/alfaview/package.nix
+++ b/pkgs/by-name/al/alfaview/package.nix
@@ -20,7 +20,7 @@
   libxkbcommon,
   libgbm,
   openssl,
-  systemd,
+  systemdLibs,
   libxcb-cursor,
   libxcb-wm,
   libxcb-render-util,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgbm
     openssl
     stdenv.cc.cc
-    systemd
+    systemdLibs
     libxcb-cursor
     libx11
     libxcb-wm
diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
index ec8105d975c0..83f6f7d263de 100644
--- a/pkgs/by-name/an/antigravity-hub/package.nix
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -36,7 +36,7 @@
   nss,
   pango,
   pipewire,
-  systemd,
+  systemdLibs,
   unzip,
   wrapGAppsHook3,
 }:
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     nspr
     nss
     pango
-    systemd
+    systemdLibs
   ];
 
   # Loaded with dlopen() by the main binary, so autoPatchelfHook cannot discover them.
diff --git a/pkgs/by-name/az/azuredatastudio/package.nix b/pkgs/by-name/az/azuredatastudio/package.nix
index 6739d0cac653..aef772b50d4c 100644
--- a/pkgs/by-name/az/azuredatastudio/package.nix
+++ b/pkgs/by-name/az/azuredatastudio/package.nix
@@ -27,7 +27,7 @@
   nss,
   openssl,
   pango,
-  systemd,
+  systemdLibs,
   wrapGAppsHook3,
   libxrandr,
   libxfixes,
@@ -183,7 +183,7 @@ stdenv.mkDerivation rec {
       libxkbfile
       pango
       stdenv.cc.cc
-      systemd
+      systemdLibs
     ])
     targetPath
     sqltoolsserviceRpath
diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index 77a6dd9db7d1..03bb6df51867 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -32,7 +32,7 @@
   libxkbcommon,
   libgbm,
   vulkan-loader,
-  systemd,
+  systemdLibs,
   libGL,
   krb5,
   unixodbc,
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     unixodbc
   ];
 
-  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux (lib.getLib systemd);
+  runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux (lib.getLib systemdLibs);
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index e67c0a2749cd..6a45ec6fac3c 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -99,7 +99,7 @@ buildFHSEnv {
       util-linux.lib
       libselinux
       nspr
-      systemd
+      systemdLibs
       gtk3
       pango
       harfbuzz
diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
index 5e8d68ded2ab..b43d11cf6565 100644
--- a/pkgs/by-name/ci/citrix-workspace/package.nix
+++ b/pkgs/by-name/ci/citrix-workspace/package.nix
@@ -55,7 +55,7 @@
   sane-backends,
   speex,
   symlinkJoin,
-  systemd,
+  systemdLibs,
   tzdata,
   which,
   woff2,
@@ -194,7 +194,7 @@ stdenv.mkDerivation (finalAttrs: {
     sane-backends
     speex
     stdenv.cc.cc
-    (lib.getLib systemd)
+    (lib.getLib systemdLibs)
     woff2
     webkitgtk_4_1
     libxscrnsaver
diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 830615a493de..35c0e2a67ac5 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -94,7 +94,7 @@ buildFHSEnv {
         openxr-loader
         pipewire
         pulseaudio
-        systemd
+        systemdLibs
         vulkan-loader
         x264
       ])
diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index 0294e7751c55..64d1bb88d2db 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -4,7 +4,7 @@
   requireFile,
   unzip,
   glib,
-  systemd,
+  systemdLibs,
   nss,
   nspr,
   gtk3-x11,
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
         at-spi2-core
         cups.lib
         libpulseaudio
-        systemd
+        systemdLibs
         vivaldi-ffmpeg-codecs
         libxkbcommon
         libgbm
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index ebf04b023ce9..0c04b3f4c445 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -53,7 +53,7 @@
   pipewire,
   pixman,
   stdenv,
-  systemd,
+  systemdLibs,
   wayland,
   xdg-utils,
   writeScript,
@@ -127,7 +127,7 @@ let
     pipewire
     pixman
     stdenv.cc.cc
-    systemd
+    systemdLibs
     wayland
     xdg-utils
   ];
diff --git a/pkgs/by-name/ge/genymotion/package.nix b/pkgs/by-name/ge/genymotion/package.nix
index 08b406a5b03c..55a128b9f1dd 100644
--- a/pkgs/by-name/ge/genymotion/package.nix
+++ b/pkgs/by-name/ge/genymotion/package.nix
@@ -15,7 +15,7 @@
   libxrender,
   fontconfig,
   freetype,
-  systemd,
+  systemdLibs,
   libpulseaudio,
   cairo,
   gdk-pixbuf,
@@ -46,7 +46,7 @@ let
     libxrender
     fontconfig
     freetype
-    systemd
+    systemdLibs
     libpulseaudio
     cairo
     gdk-pixbuf
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 3c6a8aefa306..2a51b56fdfd8 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -55,7 +55,7 @@
   commandLineArgs ? "",
 
   # Will crash without.
-  systemd,
+  systemdLibs,
 
   # Loaded at runtime.
   libexif,
@@ -159,7 +159,7 @@ let
     pipewire
     snappy
     speechd-minimal
-    systemd
+    systemdLibs
     util-linux
     vulkan-loader
     wayland
diff --git a/pkgs/by-name/ha/hakuneko/package.nix b/pkgs/by-name/ha/hakuneko/package.nix
index bab7e86d7799..1083ad949081 100644
--- a/pkgs/by-name/ha/hakuneko/package.nix
+++ b/pkgs/by-name/ha/hakuneko/package.nix
@@ -11,7 +11,7 @@
   alsa-lib,
   nss,
   nspr,
-  systemd,
+  systemdLibs,
   libxtst,
   libxscrnsaver,
 }:
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     nspr
     libxscrnsaver
     libxtst
-    systemd
+    systemdLibs
   ];
 
   unpackPhase = ''
diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index 156699f2c79c..24316e0dcc5b 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -22,7 +22,7 @@
   atk,
   libgbm,
   cups,
-  systemd,
+  systemdLibs,
   alsa-lib,
   at-spi2-atk,
   at-spi2-core,
@@ -63,7 +63,7 @@ let
     atk
     libgbm
     cups
-    systemd
+    systemdLibs
     alsa-lib
     at-spi2-atk
     at-spi2-core
diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index 65539a30db33..f187814b4a4c 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -12,7 +12,7 @@
   cairo,
   dbus,
   xorg_sys_opengl,
-  systemd,
+  systemdLibs,
   libcap,
   libdrm,
   pulseaudio,
@@ -61,7 +61,7 @@ let
   runtimeDeps = [
     dbus.lib
     xorg_sys_opengl
-    systemd
+    systemdLibs
     libcap.lib
     libdrm
     pulseaudio
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 73481a602e34..7cfd8ec51171 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -56,7 +56,7 @@
   commandLineArgs ? "",
 
   # Will crash without.
-  systemd,
+  systemdLibs,
 
   # Loaded at runtime.
   libexif,
@@ -169,7 +169,7 @@ let
     pipewire
     snappy
     speechd-minimal
-    systemd
+    systemdLibs
     util-linux
     vulkan-loader
     wayland
diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index 03b84e869b1a..5805255434a4 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -38,7 +38,7 @@
   libxkbcommon,
   libgbm,
   vulkan-loader,
-  systemd,
+  systemdLibs,
   libGL,
   krb5,
   fontconfig,
@@ -99,7 +99,7 @@ let
     nss
     pango
     stdenv.cc.cc
-    systemd
+    systemdLibs
     libx11
     libxscrnsaver
     libxcomposite
diff --git a/pkgs/by-name/ne/nemu/package.nix b/pkgs/by-name/ne/nemu/package.nix
index af1be5c21d61..d179cc9fd407 100644
--- a/pkgs/by-name/ne/nemu/package.nix
+++ b/pkgs/by-name/ne/nemu/package.nix
@@ -21,7 +21,7 @@
   socat,
   sqlite,
   stdenv,
-  systemd,
+  systemdLibs,
   tigervnc,
 }:
 
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     qemu
     socat
     sqlite
-    systemd # for libudev
+    systemdLibs # for libudev
     tigervnc
   ];
 
diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index cf9e5cbececd..45bbf6859007 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -24,7 +24,7 @@
   gtk3,
   libGL,
   libglvnd,
-  systemd,
+  systemdLibs,
   patchelf,
   undmg,
   makeWrapper,
@@ -110,7 +110,7 @@ let
     runtimeDependencies = [
       # Required to launch the application and proceed past the zygote_linux fork() process
       # Fixes `Zygote could not fork`
-      systemd
+      systemdLibs
 
       # Fixes input/output audio device selection
       libpulseaudio
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index 9c1f9e310da9..108de6ef1746 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -32,7 +32,7 @@
   libpng,
   libnotify,
   libgcrypt,
-  systemd,
+  systemdLibs,
   fontconfig,
   dbus,
   expat,
@@ -83,7 +83,7 @@ let
     nss_latest
     pango
     stdenv.cc.cc
-    systemd
+    systemdLibs
     libice
     libsm
     libx11
diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
index a1261e82f52a..848f22d8e041 100644
--- a/pkgs/by-name/nw/nwjs/package.nix
+++ b/pkgs/by-name/nw/nwjs/package.nix
@@ -46,7 +46,7 @@
   nss,
   pango,
   sqlite,
-  systemd,
+  systemdLibs,
   udev,
 
   # update script
@@ -160,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -R * $out/share/nwjs
     find $out/share/nwjs
 
-    ln -s ${lib.getLib systemd}/lib/libudev.so $out/share/nwjs/libudev.so.0
+    ln -s ${lib.getLib systemdLibs}/lib/libudev.so $out/share/nwjs/libudev.so.0
 
     mkdir -p $out/bin
     ln -s $out/share/nwjs/nw $out/bin
diff --git a/pkgs/by-name/pe/pencil/package.nix b/pkgs/by-name/pe/pencil/package.nix
index b68c4797c766..0e315c1ab1c6 100644
--- a/pkgs/by-name/pe/pencil/package.nix
+++ b/pkgs/by-name/pe/pencil/package.nix
@@ -35,7 +35,7 @@
   libxcomposite,
   libx11,
   libxcb,
-  systemd,
+  systemdLibs,
 }:
 let
 
@@ -129,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
         $out/opt/pencil/pencil
 
       # fix missing libudev
-      ln -s ${lib.getLib systemd}/lib/libudev.so.1 $out/opt/pencil/libudev.so.1
+      ln -s ${lib.getLib systemdLibs}/lib/libudev.so.1 $out/opt/pencil/libudev.so.1
       wrapProgram $out/opt/pencil/pencil \
         --prefix LD_LIBRARY_PATH : $out/opt/pencil
     '';
diff --git a/pkgs/by-name/pi/pineflash/package.nix b/pkgs/by-name/pi/pineflash/package.nix
index 59d5b32c7d23..fc71c1851129 100644
--- a/pkgs/by-name/pi/pineflash/package.nix
+++ b/pkgs/by-name/pi/pineflash/package.nix
@@ -11,7 +11,7 @@
   glib,
   gtk3,
   openssl,
-  systemd,
+  systemdLibs,
   imagemagick,
   libGL,
   libxkbcommon,
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     glib
     gtk3
     openssl
-    systemd
+    systemdLibs
   ];
 
   runtimeDependencies = [
diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index 8012b208add8..7a45c6ef7767 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -25,7 +25,7 @@
   pango,
   rpmextract,
   stdenv,
-  systemd,
+  systemdLibs,
   trash-cli,
   vulkan-loader,
   wrapGAppsHook3,
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
   ];
 
   runtimeDependencies = [
-    systemd
+    systemdLibs
     libglvnd
     vulkan-loader # may help with nvidia users
     libx11
diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index 1de17268cfc3..52bb3509aafe 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -2,7 +2,7 @@
   lib,
   _7zz,
   alsa-lib,
-  systemd,
+  systemdLibs,
   wrapGAppsHook4,
   autoPatchelfHook,
   blas,
@@ -95,7 +95,7 @@ stdenv.mkDerivation {
 
   runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [
     # Needed to fix the "Zygote could not fork" error.
-    (lib.getLib systemd)
+    (lib.getLib systemdLibs)
   ];
 
   installPhase =
diff --git a/pkgs/by-name/pu/pulsar/package.nix b/pkgs/by-name/pu/pulsar/package.nix
index 63455c752aa4..3c890139c87e 100644
--- a/pkgs/by-name/pu/pulsar/package.nix
+++ b/pkgs/by-name/pu/pulsar/package.nix
@@ -35,7 +35,7 @@
   libsecret,
   libxkbcommon,
   pango,
-  systemd,
+  systemdLibs,
   hunspellDicts,
   useHunspell ? true,
   languages ? [ "en_US" ],
@@ -75,7 +75,7 @@ let
     libxkbfile
     pango
     stdenv.cc.cc
-    systemd
+    systemdLibs
   ];
 
   # Hunspell
diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index a711590a247c..ff933c90fa6f 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -20,7 +20,7 @@
   libGL,
   nss,
   libxdamage,
-  systemd,
+  systemdLibs,
   runCommandLocal,
   stdenv,
   undmg,
@@ -147,7 +147,7 @@ else
     dontWrapGApps = true;
 
     runtimeDependencies = map lib.getLib [
-      systemd
+      systemdLibs
       libkrb5
     ];
 
diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
index 74d69551017b..6dd529821df3 100644
--- a/pkgs/by-name/si/sidequest/package.nix
+++ b/pkgs/by-name/si/sidequest/package.nix
@@ -31,7 +31,7 @@
   libxkbcommon,
   libxshmfence,
   pango,
-  systemd,
+  systemdLibs,
   icu,
   openssl,
   zlib,
@@ -112,7 +112,7 @@ let
             libxkbfile
             pango
             (lib.getLib stdenv.cc.cc)
-            systemd
+            systemdLibs
           ]
         }:$out/libexec/sidequest" \
         --add-needed libGL.so.1 \
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index 44906e981492..962e4a2569f7 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -35,7 +35,7 @@
   libpng,
   libnotify,
   libgcrypt,
-  systemd,
+  systemdLibs,
   fontconfig,
   dbus,
   expat,
@@ -100,7 +100,7 @@ let
     pango
     pciutils
     stdenv.cc.cc
-    systemd
+    systemdLibs
     libice
     libsm
     libx11
diff --git a/pkgs/by-name/st/staruml/package.nix b/pkgs/by-name/st/staruml/package.nix
index 5c6e99f2b7a1..6aaeae91adc4 100644
--- a/pkgs/by-name/st/staruml/package.nix
+++ b/pkgs/by-name/st/staruml/package.nix
@@ -7,7 +7,7 @@
   hicolor-icon-theme,
   gtk3,
   glib,
-  systemd,
+  systemdLibs,
   libxtst,
   libxrender,
   libxrandr,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $out/lib
     ln -s ${lib.getLib stdenv.cc.cc}/lib/libstdc++.so.6 $out/lib/
-    ln -s ${lib.getLib systemd}/lib/libudev.so.1 $out/lib/libudev.so.0
+    ln -s ${lib.getLib systemdLibs}/lib/libudev.so.1 $out/lib/libudev.so.0
 
     patchelf --interpreter ${bintools.dynamicLinker} --add-needed libGL.so.1 $out/opt/StarUML/staruml
 
diff --git a/pkgs/by-name/ti/ticktick/package.nix b/pkgs/by-name/ti/ticktick/package.nix
index 02c1ac8bf960..065855bcbfcf 100644
--- a/pkgs/by-name/ti/ticktick/package.nix
+++ b/pkgs/by-name/ti/ticktick/package.nix
@@ -12,7 +12,7 @@
   libgbm,
   alsa-lib,
   xdg-utils,
-  systemd,
+  systemdLibs,
 }:
 let
   baseUrl = "https://d2atcrkye2ik4e.cloudfront.net/download";
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # Needed to make the process get past zygote_linux fork()'ing
-  runtimeDependencies = [ systemd ];
+  runtimeDependencies = [ systemdLibs ];
 
   unpackPhase = ''
     runHook preUnpack
diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index 9c0c90ec1b17..8236582fcd07 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -35,7 +35,7 @@
   libxrandr,
   libxkbfile,
   pango,
-  systemd,
+  systemdLibs,
   pciutils,
   libnotify,
   pipewire,
@@ -76,7 +76,7 @@ let
     pango
     pciutils
     stdenv.cc.cc
-    systemd
+    systemdLibs
     libnotify
     pipewire
     libsecret
diff --git a/pkgs/by-name/tr/tradingview/package.nix b/pkgs/by-name/tr/tradingview/package.nix
index 723776a88bf0..d4762b5a66e0 100644
--- a/pkgs/by-name/tr/tradingview/package.nix
+++ b/pkgs/by-name/tr/tradingview/package.nix
@@ -17,7 +17,7 @@
   libGL,
   pango,
   sqlite,
-  systemd,
+  systemdLibs,
   wayland,
   libxext,
   libx11,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     pango
     sqlite
-    systemd
+    systemdLibs
     wayland
     libxcb
     libx11
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index 1c2611612547..c7061e79a844 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -40,7 +40,7 @@
   nss,
   openssl,
   pango,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation rec {
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libcxx
-    systemd
+    systemdLibs
     libpulseaudio
     stdenv.cc.cc
     alsa-lib
@@ -96,7 +96,7 @@ stdenv.mkDerivation rec {
     nspr
     nss
     pango
-    systemd
+    systemdLibs
   ];
 
   libPath = lib.makeLibraryPath buildInputs;
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 30a48e961149..4665e9a68a6d 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -23,7 +23,7 @@
   dbus,
   cups,
   libexif,
-  systemd,
+  systemdLibs,
   libva,
   libGL,
   freetype,
@@ -130,7 +130,7 @@ stdenv.mkDerivation rec {
     gtk3
     gdk-pixbuf
     libexif
-    systemd
+    systemdLibs
     libva
     qt6.qtbase
     qt6.qtwayland
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index f400ca0d0a1c..c5a559c5a567 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -51,7 +51,7 @@
   libexif,
   ffmpeg,
   pulseaudio,
-  systemd,
+  systemdLibs,
   libuuid,
   expat,
   bzip2,
@@ -133,7 +133,7 @@ let
     libdrm
     libgbm
     vulkan-loader
-    systemd
+    systemdLibs
     wayland
     pulseaudio
     qt6.qt5compat
diff --git a/pkgs/by-name/xm/xmind/package.nix b/pkgs/by-name/xm/xmind/package.nix
index c18c9bf0b28e..65a4d0ab6748 100644
--- a/pkgs/by-name/xm/xmind/package.nix
+++ b/pkgs/by-name/xm/xmind/package.nix
@@ -26,7 +26,7 @@
   libxkbfile,
   libxcb,
   libgbm,
-  systemd,
+  systemdLibs,
   libGL,
 }:
 
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   runtimeDependencies = map lib.getLib [
-    systemd
+    systemdLibs
   ];
 
   installPhase = ''
