From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for hardware and device daemons
Date: Sat, 03 Oct 2026 13:43:57 +0000
Message-ID: <569816.patch.134ec0ba0b43@nixpkgs.nixlore.dev>
In-Reply-To: <569816@nixpkgs.nixlore.dev>
References: <569816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569816/commits/134ec0ba0b4333aa6dcbaf232e8bfa1f2c5886bf
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_1/_1password-gui/linux.nix       | 4 ++--
 pkgs/by-name/as/asusctl/package.nix            | 4 ++--
 pkgs/by-name/au/autorandr/package.nix          | 4 ++--
 pkgs/by-name/bo/bolt/package.nix               | 4 ++--
 pkgs/by-name/br/brightnessctl/package.nix      | 4 ++--
 pkgs/by-name/cl/clight/package.nix             | 4 ++--
 pkgs/by-name/dm/dmrconfig/package.nix          | 4 ++--
 pkgs/by-name/er/ergohaven-entropy/package.nix  | 4 ++--
 pkgs/by-name/es/espeakup/package.nix           | 4 ++--
 pkgs/by-name/ii/iio-sensor-proxy/package.nix   | 4 ++--
 pkgs/by-name/li/libratbag/package.nix          | 4 ++--
 pkgs/by-name/li/libtypec/package.nix           | 4 ++--
 pkgs/by-name/li/lightum/package.nix            | 4 ++--
 pkgs/by-name/li/lirc/package.nix               | 4 ++--
 pkgs/by-name/pc/pcsc-tools/package.nix         | 6 +++---
 pkgs/by-name/ph/physlock/package.nix           | 4 ++--
 pkgs/by-name/po/poweralertd/package.nix        | 4 ++--
 pkgs/by-name/ps/psi-notify/package.nix         | 4 ++--
 pkgs/by-name/qm/qmk_hid/package.nix            | 4 ++--
 pkgs/by-name/qr/qrtr/package.nix               | 4 ++--
 pkgs/by-name/sc/scanbd/package.nix             | 4 ++--
 pkgs/by-name/sw/switcheroo-control/package.nix | 4 ++--
 pkgs/by-name/sy/systembus-notify/package.nix   | 4 ++--
 pkgs/by-name/tb/tbtools/package.nix            | 4 ++--
 pkgs/by-name/to/touchegg/package.nix           | 4 ++--
 pkgs/by-name/tr/triggerhappy/package.nix       | 6 +++---
 26 files changed, 54 insertions(+), 54 deletions(-)

diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index 6b6a8d777480..fabc9108ca5b 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -38,7 +38,7 @@
   nspr,
   nss,
   pango,
-  systemd,
+  systemdLibs,
 
   # runtime dependencies
   libappindicator,
@@ -95,7 +95,7 @@ stdenv.mkDerivation {
     nspr
     nss
     pango
-    systemd
+    systemdLibs
     (lib.getLib stdenv.cc.cc)
   ];
 
diff --git a/pkgs/by-name/as/asusctl/package.nix b/pkgs/by-name/as/asusctl/package.nix
index 2e397702878d..4c13731109dc 100644
--- a/pkgs/by-name/as/asusctl/package.nix
+++ b/pkgs/by-name/as/asusctl/package.nix
@@ -2,7 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  systemd,
+  systemdLibs,
   coreutils,
   gnugrep,
   pkg-config,
@@ -74,7 +74,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxkbcommon
     libgbm
     seatd
-    systemd
+    systemdLibs
     wayland
   ];
 
diff --git a/pkgs/by-name/au/autorandr/package.nix b/pkgs/by-name/au/autorandr/package.nix
index 7cbd20c63fd3..25c4a6516263 100644
--- a/pkgs/by-name/au/autorandr/package.nix
+++ b/pkgs/by-name/au/autorandr/package.nix
@@ -2,7 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
-  systemd,
+  systemdLibs,
   xrandr,
   installShellFiles,
   desktop-file-utils,
@@ -58,7 +58,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     make install TARGETS='manpage' PREFIX=$man
 
     ${
-      if systemd != null then
+      if systemdLibs != null then
         ''
           make install TARGETS='systemd udev' PREFIX=$out DESTDIR=$out \
             SYSTEMD_UNIT_DIR=/lib/systemd/system \
diff --git a/pkgs/by-name/bo/bolt/package.nix b/pkgs/by-name/bo/bolt/package.nix
index 5e797064e2a3..021454e8b334 100644
--- a/pkgs/by-name/bo/bolt/package.nix
+++ b/pkgs/by-name/bo/bolt/package.nix
@@ -16,7 +16,7 @@
   docbook_xml_dtd_45,
   docbook-xsl-nons,
   glib,
-  systemd,
+  systemdLibs,
   polkit,
   udevCheckHook,
 }:
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     polkit
-    systemd
+    systemdLibs
   ];
 
   preCheck = ''
diff --git a/pkgs/by-name/br/brightnessctl/package.nix b/pkgs/by-name/br/brightnessctl/package.nix
index 2d7d01cd9409..7d5adc5d32d9 100644
--- a/pkgs/by-name/br/brightnessctl/package.nix
+++ b/pkgs/by-name/br/brightnessctl/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  systemd,
+  systemdLibs,
   coreutils,
   udevCheckHook,
 }:
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     udevCheckHook
   ];
-  buildInputs = [ systemd ];
+  buildInputs = [ systemdLibs ];
 
   doInstallCheck = true;
 
diff --git a/pkgs/by-name/cl/clight/package.nix b/pkgs/by-name/cl/clight/package.nix
index 12c3f814fd80..f142f7602f1e 100644
--- a/pkgs/by-name/cl/clight/package.nix
+++ b/pkgs/by-name/cl/clight/package.nix
@@ -9,7 +9,7 @@
   gsl,
   popt,
   clightd,
-  systemd,
+  systemdLibs,
   libconfig,
   libmodule,
   withGeoclue ? true,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     popt
     upower
     clightd
-    systemd
+    systemdLibs
     geoclue2
     libconfig
     libmodule
diff --git a/pkgs/by-name/dm/dmrconfig/package.nix b/pkgs/by-name/dm/dmrconfig/package.nix
index 149f790f4434..8b7a6a22eba1 100644
--- a/pkgs/by-name/dm/dmrconfig/package.nix
+++ b/pkgs/by-name/dm/dmrconfig/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   libusb1,
-  systemd,
+  systemdLibs,
   udevCheckHook,
 }:
 
@@ -30,7 +30,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libusb1
-    systemd
+    systemdLibs
   ];
 
   doInstallCheck = true;
diff --git a/pkgs/by-name/er/ergohaven-entropy/package.nix b/pkgs/by-name/er/ergohaven-entropy/package.nix
index 0e81c5ef7b52..aa109295306e 100644
--- a/pkgs/by-name/er/ergohaven-entropy/package.nix
+++ b/pkgs/by-name/er/ergohaven-entropy/package.nix
@@ -7,7 +7,7 @@
   copyDesktopItems,
   iconConvTools,
   hidapi,
-  systemd,
+  systemdLibs,
   libxcb,
   libxkbcommon,
   xkeyboard-config,
@@ -58,7 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     hidapi
-    systemd
+    systemdLibs
     libxcb
     libxkbcommon
     openssl
diff --git a/pkgs/by-name/es/espeakup/package.nix b/pkgs/by-name/es/espeakup/package.nix
index 08639d30962a..1c2bda2888cb 100644
--- a/pkgs/by-name/es/espeakup/package.nix
+++ b/pkgs/by-name/es/espeakup/package.nix
@@ -8,7 +8,7 @@
   pkg-config,
   ronn,
   alsa-lib,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     espeak-ng
     alsa-lib
-    systemd
+    systemdLibs
   ];
 
   env.PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
diff --git a/pkgs/by-name/ii/iio-sensor-proxy/package.nix b/pkgs/by-name/ii/iio-sensor-proxy/package.nix
index c62cb1c4c545..c6735c366b59 100644
--- a/pkgs/by-name/ii/iio-sensor-proxy/package.nix
+++ b/pkgs/by-name/ii/iio-sensor-proxy/package.nix
@@ -9,7 +9,7 @@
   ninja,
   pkg-config,
   libgudev,
-  systemd,
+  systemdLibs,
   polkit,
   udevCheckHook,
   libssc,
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libgudev
-    systemd
+    systemdLibs
     polkit
     libssc
   ];
diff --git a/pkgs/by-name/li/libratbag/package.nix b/pkgs/by-name/li/libratbag/package.nix
index cc87fa65e3cb..4f072baa8b04 100644
--- a/pkgs/by-name/li/libratbag/package.nix
+++ b/pkgs/by-name/li/libratbag/package.nix
@@ -9,7 +9,7 @@
   wrapGAppsNoGuiHook,
   gobject-introspection,
   glib,
-  systemd,
+  systemdLibs,
   udev,
   libevdev,
   gitMinimal,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    systemd
+    systemdLibs
     udev
     libevdev
     json-glib
diff --git a/pkgs/by-name/li/libtypec/package.nix b/pkgs/by-name/li/libtypec/package.nix
index e1abf9046b1d..645dc282a736 100644
--- a/pkgs/by-name/li/libtypec/package.nix
+++ b/pkgs/by-name/li/libtypec/package.nix
@@ -6,7 +6,7 @@
   ninja,
   pkg-config,
   libusb1,
-  systemd,
+  systemdLibs,
   libudev0-shim,
   gtk3, # utils
 }:
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libusb1
     libudev0-shim
-    systemd
+    systemdLibs
     gtk3
   ];
 
diff --git a/pkgs/by-name/li/lightum/package.nix b/pkgs/by-name/li/lightum/package.nix
index 3bcd461a098b..1238b6c6f20a 100644
--- a/pkgs/by-name/li/lightum/package.nix
+++ b/pkgs/by-name/li/lightum/package.nix
@@ -8,7 +8,7 @@
   glib,
   dbus,
   pkg-config,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation {
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
     libx11
     libxscrnsaver
     libxext
-    systemd
+    systemdLibs
   ];
 
   patchPhase = ''
diff --git a/pkgs/by-name/li/lirc/package.nix b/pkgs/by-name/li/lirc/package.nix
index 8804bc81cf74..a46b26c21c1b 100644
--- a/pkgs/by-name/li/lirc/package.nix
+++ b/pkgs/by-name/li/lirc/package.nix
@@ -11,7 +11,7 @@
 
   alsa-lib,
   libxslt,
-  systemd,
+  systemdLibs,
   libusb-compat-0_1,
   libftdi1,
   libice,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     alsa-lib
-    systemd
+    systemdLibs
     libusb-compat-0_1
     libftdi1
     libice
diff --git a/pkgs/by-name/pc/pcsc-tools/package.nix b/pkgs/by-name/pc/pcsc-tools/package.nix
index e55135523a00..dd51d5b00ea4 100644
--- a/pkgs/by-name/pc/pcsc-tools/package.nix
+++ b/pkgs/by-name/pc/pcsc-tools/package.nix
@@ -8,8 +8,8 @@
   makeWrapper,
   pkg-config,
   wrapGAppsHook3,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
   dbusSupport ? stdenv.hostPlatform.isLinux,
   dbus,
   pcsclite,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       perlPackages.perl
       pcsclite
     ]
-    ++ lib.optional systemdSupport systemd;
+    ++ lib.optional systemdSupport systemdLibs;
 
   nativeBuildInputs = [
     autoconf-archive
diff --git a/pkgs/by-name/ph/physlock/package.nix b/pkgs/by-name/ph/physlock/package.nix
index 7d484d4d4c5a..4f0d76c23884 100644
--- a/pkgs/by-name/ph/physlock/package.nix
+++ b/pkgs/by-name/ph/physlock/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pam,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     pam
-    systemd
+    systemdLibs
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/po/poweralertd/package.nix b/pkgs/by-name/po/poweralertd/package.nix
index 8a73ca6e98c0..94ff8d5dcddd 100644
--- a/pkgs/by-name/po/poweralertd/package.nix
+++ b/pkgs/by-name/po/poweralertd/package.nix
@@ -6,7 +6,7 @@
   ninja,
   pkg-config,
   scdoc,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildInputs = [
-    systemd
+    systemdLibs
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ps/psi-notify/package.nix b/pkgs/by-name/ps/psi-notify/package.nix
index 8e024eaba1e1..fd579fc31408 100644
--- a/pkgs/by-name/ps/psi-notify/package.nix
+++ b/pkgs/by-name/ps/psi-notify/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  systemd,
+  systemdLibs,
   libnotify,
   pkg-config,
 }:
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    systemd
+    systemdLibs
     libnotify
   ];
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/by-name/qm/qmk_hid/package.nix b/pkgs/by-name/qm/qmk_hid/package.nix
index 557277f70e79..f6d6dd1a5c19 100644
--- a/pkgs/by-name/qm/qmk_hid/package.nix
+++ b/pkgs/by-name/qm/qmk_hid/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
-  systemd,
+  systemdLibs,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    systemd
+    systemdLibs
   ];
 
   checkFlags = [
diff --git a/pkgs/by-name/qr/qrtr/package.nix b/pkgs/by-name/qr/qrtr/package.nix
index a777ba779e5a..f485b3d9fac1 100644
--- a/pkgs/by-name/qr/qrtr/package.nix
+++ b/pkgs/by-name/qr/qrtr/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   meson,
   pkg-config,
-  systemd,
+  systemdLibs,
   ninja,
   nix-update-script,
 }:
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
-  buildInputs = [ systemd ];
+  buildInputs = [ systemdLibs ];
 
   installFlags = [ "prefix=$(out)" ];
 
diff --git a/pkgs/by-name/sc/scanbd/package.nix b/pkgs/by-name/sc/scanbd/package.nix
index 5a0605daebd9..b1ad8a442373 100644
--- a/pkgs/by-name/sc/scanbd/package.nix
+++ b/pkgs/by-name/sc/scanbd/package.nix
@@ -7,7 +7,7 @@
   libconfuse,
   libjpeg,
   sane-backends,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     libconfuse
     libjpeg
     sane-backends
-    systemd
+    systemdLibs
   ];
 
   configureFlags = [
diff --git a/pkgs/by-name/sw/switcheroo-control/package.nix b/pkgs/by-name/sw/switcheroo-control/package.nix
index 136728e3feb8..1b466abf69ab 100644
--- a/pkgs/by-name/sw/switcheroo-control/package.nix
+++ b/pkgs/by-name/sw/switcheroo-control/package.nix
@@ -3,7 +3,7 @@
   ninja,
   meson,
   fetchFromGitLab,
-  systemd,
+  systemdLibs,
   libdrm,
   libgudev,
   pkg-config,
@@ -41,7 +41,7 @@ python3Packages.buildPythonApplication {
   ];
 
   buildInputs = [
-    systemd
+    systemdLibs
     libdrm
     libgudev
     glib
diff --git a/pkgs/by-name/sy/systembus-notify/package.nix b/pkgs/by-name/sy/systembus-notify/package.nix
index 405d28d771aa..c3ca1a04eae1 100644
--- a/pkgs/by-name/sy/systembus-notify/package.nix
+++ b/pkgs/by-name/sy/systembus-notify/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   formats,
-  systemd,
+  systemdLibs,
 }:
 
 let
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-WzuBw7LXW54CCMgFE9BSJ2skxaz4IA2BcBny63Ihtt0=";
   };
 
-  buildInputs = [ systemd ];
+  buildInputs = [ systemdLibs ];
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/tb/tbtools/package.nix b/pkgs/by-name/tb/tbtools/package.nix
index afe5ee596a9f..f844f3a3f756 100644
--- a/pkgs/by-name/tb/tbtools/package.nix
+++ b/pkgs/by-name/tb/tbtools/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   rustPlatform,
   stdenv,
-  systemd,
+  systemdLibs,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    systemd
+    systemdLibs
   ];
 
   passthru = {
diff --git a/pkgs/by-name/to/touchegg/package.nix b/pkgs/by-name/to/touchegg/package.nix
index ca98e4c126bc..229402956e1c 100644
--- a/pkgs/by-name/to/touchegg/package.nix
+++ b/pkgs/by-name/to/touchegg/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   nix-update-script,
-  systemd,
+  systemdLibs,
   libinput,
   pugixml,
   cairo,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    systemd
+    systemdLibs
     libinput
     pugixml
     cairo
diff --git a/pkgs/by-name/tr/triggerhappy/package.nix b/pkgs/by-name/tr/triggerhappy/package.nix
index becd701d319c..85727a9ce3b9 100644
--- a/pkgs/by-name/tr/triggerhappy/package.nix
+++ b/pkgs/by-name/tr/triggerhappy/package.nix
@@ -4,8 +4,8 @@
   fetchFromGitHub,
   pkg-config,
   perl,
-  systemd,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemdLibs,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     perl
   ];
-  buildInputs = lib.optionals systemdSupport [ systemd ];
+  buildInputs = lib.optionals systemdSupport [ systemdLibs ];
 
   makeFlags = [
     "PREFIX=$(out)"
