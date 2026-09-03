From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] glibmm: rename to glibmm_2_4
Date: Thu, 03 Sep 2026 23:04:22 +0000
Message-ID: <559692.patch.c0e8f0697b4c@nixpkgs.nixlore.dev>
In-Reply-To: <559692@nixpkgs.nixlore.dev>
References: <559692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559692/commits/c0e8f0697b4ca5bd6dab38cbb0bf6b923367b235
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the older ABI version as the default seems odd and the different
glibmm packages appear to be fundamentally incompatible, so drop the
unsuffixed version similar to webkitgtk and as discussed in [1].

[1] https://github.com/NixOS/nixpkgs/pull/543345#issuecomment-5199018730
---
 .../graphics/inkscape/default.nix             |  4 +-
 .../pidgin-plugins/purple-mm-sms/default.nix  |  4 +-
 pkgs/by-name/ar/ardour/package.nix            |  4 +-
 pkgs/by-name/ar/ardour_8/package.nix          |  4 +-
 pkgs/by-name/at/atkmm/package.nix             |  4 +-
 pkgs/by-name/ca/cadabra2/package.nix          |  4 +-
 pkgs/by-name/ch/chatty/package.nix            |  4 +-
 pkgs/by-name/ff/ffado/package.nix             |  4 +-
 pkgs/by-name/gl/glibmm/package.nix            | 60 ------------------
 pkgs/by-name/gl/glibmm_2_4/package.nix        | 61 +++++++++++++++++++
 pkgs/by-name/gt/gtkmm3/package.nix            |  4 +-
 pkgs/by-name/gt/gtksourceviewmm/package.nix   |  4 +-
 pkgs/by-name/gt/gtksourceviewmm4/package.nix  |  4 +-
 pkgs/by-name/gt/gtkspellmm/package.nix        |  4 +-
 pkgs/by-name/gu/guitarix-vst/package.nix      |  4 +-
 pkgs/by-name/gu/guitarix/package.nix          |  4 +-
 pkgs/by-name/ja/jamesdsp/package.nix          |  4 +-
 pkgs/by-name/li/libgdamm/package.nix          |  4 +-
 pkgs/by-name/li/libsigrok-sipeed/package.nix  |  4 +-
 pkgs/by-name/li/libsigrok/package.nix         |  4 +-
 pkgs/by-name/li/libxmlxx5/package.nix         |  4 +-
 pkgs/by-name/li/lightspark/package.nix        |  4 +-
 pkgs/by-name/li/linthesia/package.nix         |  4 +-
 pkgs/by-name/pa/paprefs/package.nix           |  4 +-
 pkgs/by-name/pe/performous/package.nix        |  4 +-
 .../po/powermode-indicator/package.nix        |  4 +-
 .../pu/pulseeffects-legacy/package.nix        |  4 +-
 pkgs/by-name/pu/pulseview/package.nix         |  4 +-
 pkgs/by-name/ra/radiotray-ng/package.nix      |  4 +-
 pkgs/by-name/rh/rhvoice/package.nix           |  4 +-
 pkgs/by-name/sm/smuview/package.nix           |  4 +-
 pkgs/by-name/sy/synfigstudio/package.nix      |  6 +-
 pkgs/by-name/sy/syshud/package.nix            |  4 +-
 pkgs/by-name/wo/workrave/package.nix          |  4 +-
 .../gstreamer/gstreamermm/default.nix         |  4 +-
 .../libraries/libxmlxx/default.nix            |  4 +-
 pkgs/development/libraries/libxmlxx/v3.nix    |  4 +-
 pkgs/development/libraries/pangomm/2.42.nix   |  4 +-
 .../development/libraries/pangomm/default.nix |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 40 files changed, 137 insertions(+), 135 deletions(-)
 delete mode 100644 pkgs/by-name/gl/glibmm/package.nix
 create mode 100644 pkgs/by-name/gl/glibmm_2_4/package.nix

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index ccea323f700b..ea217e686e2b 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -13,7 +13,7 @@
   gettext,
   ghostscript,
   glib,
-  glibmm,
+  glibmm_2_4,
   gobject-introspection,
   gsl,
   gspell,
@@ -153,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     gettext
     glib
-    glibmm
+    glibmm_2_4
     gsl
     gtkmm3
     gtksourceview4
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-mm-sms/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-mm-sms/default.nix
index 28dd496ffdce..460b5a0963e8 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-mm-sms/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/purple-mm-sms/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  glibmm,
+  glibmm_2_4,
   pidgin,
   pkg-config,
   modemmanager,
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    glibmm
+    glibmm_2_4
     pidgin
     modemmanager
   ];
diff --git a/pkgs/by-name/ar/ardour/package.nix b/pkgs/by-name/ar/ardour/package.nix
index 727bbfb74f85..6c959449fc11 100644
--- a/pkgs/by-name/ar/ardour/package.nix
+++ b/pkgs/by-name/ar/ardour/package.nix
@@ -21,7 +21,7 @@
   flac,
   fluidsynth,
   glibc,
-  glibmm,
+  glibmm_2_4,
   graphviz,
   harvid,
   hidapi,
@@ -142,7 +142,7 @@ let
       fftwSinglePrec
       flac
       fluidsynth
-      glibmm
+      glibmm_2_4
       hidapi
       itstool
       kissfft
diff --git a/pkgs/by-name/ar/ardour_8/package.nix b/pkgs/by-name/ar/ardour_8/package.nix
index c2d57cfcdd91..f673a096dab8 100644
--- a/pkgs/by-name/ar/ardour_8/package.nix
+++ b/pkgs/by-name/ar/ardour_8/package.nix
@@ -17,7 +17,7 @@
   flac,
   fluidsynth,
   glibc,
-  glibmm,
+  glibmm_2_4,
   graphviz,
   harvid,
   hidapi,
@@ -129,7 +129,7 @@ stdenv.mkDerivation (
       fftwSinglePrec
       flac
       fluidsynth
-      glibmm
+      glibmm_2_4
       hidapi
       itstool
       kissfft
diff --git a/pkgs/by-name/at/atkmm/package.nix b/pkgs/by-name/at/atkmm/package.nix
index 40929610a2ce..b2eff2bbbde9 100644
--- a/pkgs/by-name/at/atkmm/package.nix
+++ b/pkgs/by-name/at/atkmm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   atk,
-  glibmm,
+  glibmm_2_4,
   pkg-config,
   gnome,
   meson,
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [
     atk
-    glibmm
+    glibmm_2_4
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ca/cadabra2/package.nix b/pkgs/by-name/ca/cadabra2/package.nix
index d083edc8de9d..a3cc590a36d1 100644
--- a/pkgs/by-name/ca/cadabra2/package.nix
+++ b/pkgs/by-name/ca/cadabra2/package.nix
@@ -10,7 +10,7 @@
   nix-update-script,
 
   boost,
-  glibmm,
+  glibmm_2_4,
   gmpxx,
   gtkmm3,
   jsoncpp,
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
-    glibmm
+    glibmm_2_4
     gmpxx
     jsoncpp
     onetbb
diff --git a/pkgs/by-name/ch/chatty/package.nix b/pkgs/by-name/ch/chatty/package.nix
index 2b8c04700662..ef4893c0edb4 100644
--- a/pkgs/by-name/ch/chatty/package.nix
+++ b/pkgs/by-name/ch/chatty/package.nix
@@ -11,7 +11,7 @@
   wrapGAppsHook4,
   evolution-data-server,
   feedbackd,
-  glibmm,
+  glibmm_2_4,
   libsecret,
   gnome-desktop,
   gspell,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     evolution-data-server
     feedbackd
-    glibmm
+    glibmm_2_4
     libsecret
     gnome-desktop
     gspell
diff --git a/pkgs/by-name/ff/ffado/package.nix b/pkgs/by-name/ff/ffado/package.nix
index 0258e15639d6..64842a377e6e 100644
--- a/pkgs/by-name/ff/ffado/package.nix
+++ b/pkgs/by-name/ff/ffado/package.nix
@@ -5,7 +5,7 @@
   dbus,
   dbus_cplusplus,
   fetchurl,
-  glibmm,
+  glibmm_2_4,
   libavc1394,
   libconfig,
   libiec61883,
@@ -98,7 +98,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     dbus
     dbus_cplusplus
-    glibmm
+    glibmm_2_4
     libavc1394
     libconfig
     libiec61883
diff --git a/pkgs/by-name/gl/glibmm/package.nix b/pkgs/by-name/gl/glibmm/package.nix
deleted file mode 100644
index d5c50259eddb..000000000000
--- a/pkgs/by-name/gl/glibmm/package.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gnum4,
-  glib,
-  libsigcxx,
-  gnome,
-  meson,
-  ninja,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "glibmm";
-  version = "2.66.8";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/glibmm/${lib.versions.majorMinor finalAttrs.version}/glibmm-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ZPEdO5WiTiqNQWbs/1GHMPeezCciLvQfr3x+A0D8kyk=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-    gnum4
-    glib # for glib-compile-schemas
-  ];
-  propagatedBuildInputs = [
-    glib
-    libsigcxx
-  ];
-
-  doCheck = false; # fails. one test needs the net, another /etc/fstab
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "glibmm";
-      versionPolicy = "odd-unstable";
-      freeze = true;
-    };
-  };
-
-  meta = {
-    description = "C++ interface to the GLib library";
-
-    homepage = "https://gtkmm.org/";
-
-    license = lib.licenses.lgpl2Plus;
-
-    maintainers = with lib.maintainers; [ raskin ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/gl/glibmm_2_4/package.nix b/pkgs/by-name/gl/glibmm_2_4/package.nix
new file mode 100644
index 000000000000..3a564605f7fa
--- /dev/null
+++ b/pkgs/by-name/gl/glibmm_2_4/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gnum4,
+  glib,
+  libsigcxx,
+  gnome,
+  meson,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "glibmm";
+  version = "2.66.8";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/glibmm/${lib.versions.majorMinor finalAttrs.version}/glibmm-${finalAttrs.version}.tar.xz";
+    hash = "sha256-ZPEdO5WiTiqNQWbs/1GHMPeezCciLvQfr3x+A0D8kyk=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    gnum4
+    glib # for glib-compile-schemas
+  ];
+  propagatedBuildInputs = [
+    glib
+    libsigcxx
+  ];
+
+  doCheck = false; # fails. one test needs the net, another /etc/fstab
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "glibmm";
+      attrPath = "glibmm_2_4";
+      versionPolicy = "odd-unstable";
+      freeze = true;
+    };
+  };
+
+  meta = {
+    description = "C++ interface to the GLib library";
+
+    homepage = "https://gtkmm.org/";
+
+    license = lib.licenses.lgpl2Plus;
+
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/gt/gtkmm3/package.nix b/pkgs/by-name/gt/gtkmm3/package.nix
index e753218ed3a3..da4d45b84b79 100644
--- a/pkgs/by-name/gt/gtkmm3/package.nix
+++ b/pkgs/by-name/gt/gtkmm3/package.nix
@@ -7,7 +7,7 @@
   ninja,
   python3,
   gtk3,
-  glibmm,
+  glibmm_2_4,
   cairomm_1_0,
   pangomm,
   atkmm,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ libepoxy ];
 
   propagatedBuildInputs = [
-    glibmm
+    glibmm_2_4
     gtk3
     atkmm
     cairomm_1_0
diff --git a/pkgs/by-name/gt/gtksourceviewmm/package.nix b/pkgs/by-name/gt/gtksourceviewmm/package.nix
index 01909520007a..09337fb3c6f7 100644
--- a/pkgs/by-name/gt/gtksourceviewmm/package.nix
+++ b/pkgs/by-name/gt/gtksourceviewmm/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   gtkmm3,
-  glibmm,
+  glibmm_2_4,
   gtksourceview3,
   gnome,
 }:
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    glibmm
+    glibmm_2_4
     gtkmm3
     gtksourceview3
   ];
diff --git a/pkgs/by-name/gt/gtksourceviewmm4/package.nix b/pkgs/by-name/gt/gtksourceviewmm4/package.nix
index 4e3bb4784f96..51f141a8a388 100644
--- a/pkgs/by-name/gt/gtksourceviewmm4/package.nix
+++ b/pkgs/by-name/gt/gtksourceviewmm4/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   gtkmm3,
-  glibmm,
+  glibmm_2_4,
   gtksourceview4,
   gnome,
 }:
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
   propagatedBuildInputs = [
-    glibmm
+    glibmm_2_4
     gtkmm3
     gtksourceview4
   ];
diff --git a/pkgs/by-name/gt/gtkspellmm/package.nix b/pkgs/by-name/gt/gtkspellmm/package.nix
index d05aa85f177f..c1143c5ba920 100644
--- a/pkgs/by-name/gt/gtkspellmm/package.nix
+++ b/pkgs/by-name/gt/gtkspellmm/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   gtk3,
   glib,
-  glibmm,
+  glibmm_2_4,
   gtkmm3,
   gtkspell3,
 }:
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gtk3
     glib
-    glibmm
+    glibmm_2_4
     gtkmm3
   ];
 
diff --git a/pkgs/by-name/gu/guitarix-vst/package.nix b/pkgs/by-name/gu/guitarix-vst/package.nix
index 27eb994a4f8a..a131aefeb3ab 100644
--- a/pkgs/by-name/gu/guitarix-vst/package.nix
+++ b/pkgs/by-name/gu/guitarix-vst/package.nix
@@ -7,7 +7,7 @@
   fftwFloat,
   freetype,
   glib,
-  glibmm,
+  glibmm_2_4,
   lib,
   libsndfile,
   libx11,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     fftwFloat
     freetype
     glib
-    glibmm
+    glibmm_2_4
     libx11
     libxcursor
     libxext
diff --git a/pkgs/by-name/gu/guitarix/package.nix b/pkgs/by-name/gu/guitarix/package.nix
index fa60d2efc584..a6c9018d5bff 100644
--- a/pkgs/by-name/gu/guitarix/package.nix
+++ b/pkgs/by-name/gu/guitarix/package.nix
@@ -13,7 +13,7 @@
   gettext,
   glib,
   glib-networking,
-  glibmm,
+  glibmm_2_4,
   gperf,
   gtk3,
   gtkmm3,
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     glib
     glib-networking.out
-    glibmm
+    glibmm_2_4
     gtk3
     gtkmm3
     ladspa-header
diff --git a/pkgs/by-name/ja/jamesdsp/package.nix b/pkgs/by-name/ja/jamesdsp/package.nix
index da668c36f11d..e62bd1b98e3e 100644
--- a/pkgs/by-name/ja/jamesdsp/package.nix
+++ b/pkgs/by-name/ja/jamesdsp/package.nix
@@ -2,7 +2,7 @@
   copyDesktopItems,
   fetchFromGitHub,
   fetchpatch,
-  glibmm,
+  glibmm_2_4,
   gst_all_1,
   lib,
   libarchive,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    glibmm
+    glibmm_2_4
     libarchive
     kdePackages.qtbase
     kdePackages.qtsvg
diff --git a/pkgs/by-name/li/libgdamm/package.nix b/pkgs/by-name/li/libgdamm/package.nix
index 2ac44bd39ced..f9fc5dcda735 100644
--- a/pkgs/by-name/li/libgdamm/package.nix
+++ b/pkgs/by-name/li/libgdamm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
-  glibmm,
+  glibmm_2_4,
   libgda5,
   libxml2,
   gnome,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    glibmm
+    glibmm_2_4
     libxml2
   ];
   propagatedBuildInputs = [ gda ];
diff --git a/pkgs/by-name/li/libsigrok-sipeed/package.nix b/pkgs/by-name/li/libsigrok-sipeed/package.nix
index 43874dfe8b13..12eddd96e509 100644
--- a/pkgs/by-name/li/libsigrok-sipeed/package.nix
+++ b/pkgs/by-name/li/libsigrok-sipeed/package.nix
@@ -11,7 +11,7 @@
   check,
   libserialport,
   doxygen,
-  glibmm,
+  glibmm_2_4,
   python3,
   hidapi,
   libieee1284,
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
     libftdi1
     check
     libserialport
-    glibmm
+    glibmm_2_4
     hidapi
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/li/libsigrok/package.nix b/pkgs/by-name/li/libsigrok/package.nix
index 5b8a9dbf62e9..8eafebf76d23 100644
--- a/pkgs/by-name/li/libsigrok/package.nix
+++ b/pkgs/by-name/li/libsigrok/package.nix
@@ -10,7 +10,7 @@
   check,
   libserialport,
   doxygen,
-  glibmm,
+  glibmm_2_4,
   python3,
   hidapi,
   libieee1284,
@@ -43,7 +43,7 @@ stdenv.mkDerivation {
     libftdi1
     check
     libserialport
-    glibmm
+    glibmm_2_4
     hidapi
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/li/libxmlxx5/package.nix b/pkgs/by-name/li/libxmlxx5/package.nix
index 98d6077a7ed1..34d668e12259 100644
--- a/pkgs/by-name/li/libxmlxx5/package.nix
+++ b/pkgs/by-name/li/libxmlxx5/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libxml2,
-  glibmm,
+  glibmm_2_4,
   meson,
   ninja,
 }:
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
-  buildInputs = [ glibmm ];
+  buildInputs = [ glibmm_2_4 ];
 
   propagatedBuildInputs = [ libxml2 ];
 
diff --git a/pkgs/by-name/li/lightspark/package.nix b/pkgs/by-name/li/lightspark/package.nix
index 62539355e3e7..302141088b66 100644
--- a/pkgs/by-name/li/lightspark/package.nix
+++ b/pkgs/by-name/li/lightspark/package.nix
@@ -17,7 +17,7 @@
   xz,
   nasm,
   llvm,
-  glibmm,
+  glibmm_2_4,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     xz
     nasm
     llvm
-    glibmm
+    glibmm_2_4
   ];
 
   meta = {
diff --git a/pkgs/by-name/li/linthesia/package.nix b/pkgs/by-name/li/linthesia/package.nix
index 013366e8ff40..96a05b8ebefe 100644
--- a/pkgs/by-name/li/linthesia/package.nix
+++ b/pkgs/by-name/li/linthesia/package.nix
@@ -5,7 +5,7 @@
   SDL2_ttf,
   alsa-lib,
   fetchFromGitHub,
-  glibmm,
+  glibmm_2_4,
   gtk3,
   libGL,
   libGLU,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libGLU
     alsa-lib
-    glibmm
+    glibmm_2_4
     sqlite
     SDL2
     SDL2_ttf
diff --git a/pkgs/by-name/pa/paprefs/package.nix b/pkgs/by-name/pa/paprefs/package.nix
index 386212a8a820..2ba90eacc1c5 100644
--- a/pkgs/by-name/pa/paprefs/package.nix
+++ b/pkgs/by-name/pa/paprefs/package.nix
@@ -7,7 +7,7 @@
   gettext,
   pkg-config,
   pulseaudioFull,
-  glibmm,
+  glibmm_2_4,
   gtkmm3,
   wrapGAppsHook3,
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     pulseaudioFull
-    glibmm
+    glibmm_2_4
     gtkmm3
   ];
 
diff --git a/pkgs/by-name/pe/performous/package.nix b/pkgs/by-name/pe/performous/package.nix
index 71fc1b56f3bd..7593a83693a7 100644
--- a/pkgs/by-name/pe/performous/package.nix
+++ b/pkgs/by-name/pe/performous/package.nix
@@ -11,7 +11,7 @@
   fmt,
   gettext,
   glew,
-  glibmm,
+  glibmm_2_4,
   glm,
   icu,
   libepoxy,
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
     ffmpeg
     fmt
     glew
-    glibmm
+    glibmm_2_4
     glm
     icu
     libepoxy
diff --git a/pkgs/by-name/po/powermode-indicator/package.nix b/pkgs/by-name/po/powermode-indicator/package.nix
index e0da8dc9e444..d1dc193e9a6a 100644
--- a/pkgs/by-name/po/powermode-indicator/package.nix
+++ b/pkgs/by-name/po/powermode-indicator/package.nix
@@ -5,7 +5,7 @@
   cmake,
   pkg-config,
   gtkmm3,
-  glibmm,
+  glibmm_2_4,
   libappindicator,
 }:
 stdenv.mkDerivation {
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libappindicator
     gtkmm3
-    glibmm
+    glibmm_2_4
   ];
 
   meta = {
diff --git a/pkgs/by-name/pu/pulseeffects-legacy/package.nix b/pkgs/by-name/pu/pulseeffects-legacy/package.nix
index 2387c2176f17..d69c55e0aed0 100644
--- a/pkgs/by-name/pu/pulseeffects-legacy/package.nix
+++ b/pkgs/by-name/pu/pulseeffects-legacy/package.nix
@@ -14,7 +14,7 @@
   pulseaudio,
   gtk3,
   glib,
-  glibmm,
+  glibmm_2_4,
   gtkmm3,
   lilv,
   lv2,
@@ -71,7 +71,7 @@ stdenv.mkDerivation {
   buildInputs = [
     pulseaudio
     glib
-    glibmm
+    glibmm_2_4
     gtk3
     gtkmm3
     gst_all_1.gstreamer
diff --git a/pkgs/by-name/pu/pulseview/package.nix b/pkgs/by-name/pu/pulseview/package.nix
index 86c2f3705a08..dfe4833fcac0 100644
--- a/pkgs/by-name/pu/pulseview/package.nix
+++ b/pkgs/by-name/pu/pulseview/package.nix
@@ -12,7 +12,7 @@
   libzip,
   libftdi1,
   hidapi,
-  glibmm,
+  glibmm_2_4,
   python3,
   bluez,
   libsForQt5,
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
     libzip
     libftdi1
     hidapi
-    glibmm
+    glibmm_2_4
     python3
     libsForQt5.qtsvg
   ]
diff --git a/pkgs/by-name/ra/radiotray-ng/package.nix b/pkgs/by-name/ra/radiotray-ng/package.nix
index e1149c3c17c0..130d0637bbd5 100644
--- a/pkgs/by-name/ra/radiotray-ng/package.nix
+++ b/pkgs/by-name/ra/radiotray-ng/package.nix
@@ -12,7 +12,7 @@
   libbsd,
   # GUI/Desktop
   dbus,
-  glibmm,
+  glibmm_2_4,
   gsettings-desktop-schemas,
   hicolor-icon-theme,
   libappindicator,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     jsoncpp
     libbsd
-    glibmm
+    glibmm_2_4
     hicolor-icon-theme
     gsettings-desktop-schemas
     libappindicator
diff --git a/pkgs/by-name/rh/rhvoice/package.nix b/pkgs/by-name/rh/rhvoice/package.nix
index 039d8ea5fa98..eb611a14607a 100644
--- a/pkgs/by-name/rh/rhvoice/package.nix
+++ b/pkgs/by-name/rh/rhvoice/package.nix
@@ -5,7 +5,7 @@
   ensureNewerSourcesForZipFilesHook,
   pkg-config,
   scons,
-  glibmm,
+  glibmm_2_4,
   libpulseaudio,
   libao,
   speechd-minimal,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    glibmm
+    glibmm_2_4
     libpulseaudio
     libao
     speechd-minimal
diff --git a/pkgs/by-name/sm/smuview/package.nix b/pkgs/by-name/sm/smuview/package.nix
index 05a3dfd3afe0..b6a0ba50722f 100644
--- a/pkgs/by-name/sm/smuview/package.nix
+++ b/pkgs/by-name/sm/smuview/package.nix
@@ -11,7 +11,7 @@
   libzip,
   libftdi1,
   hidapi,
-  glibmm,
+  glibmm_2_4,
   python3,
   bluez,
   pcre2,
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
     libzip
     libftdi1
     hidapi
-    glibmm
+    glibmm_2_4
     python3
     pcre2
     libsForQt5.qwt
diff --git a/pkgs/by-name/sy/synfigstudio/package.nix b/pkgs/by-name/sy/synfigstudio/package.nix
index 14b0d30d1d3f..48f43a2ce337 100644
--- a/pkgs/by-name/sy/synfigstudio/package.nix
+++ b/pkgs/by-name/sy/synfigstudio/package.nix
@@ -10,7 +10,7 @@
   cairo,
   ffmpeg,
   gettext,
-  glibmm,
+  glibmm_2_4,
   libmng,
   gtk3,
   gtkmm3,
@@ -79,7 +79,7 @@ let
     ];
     buildInputs = [
       ETL
-      glibmm
+      glibmm_2_4
       mlt
       libsigcxx
       libxmlxx
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     ETL
     synfig
     cairo
-    glibmm
+    glibmm_2_4
     gtk3
     gtkmm3
     imagemagick
diff --git a/pkgs/by-name/sy/syshud/package.nix b/pkgs/by-name/sy/syshud/package.nix
index 0e3b3b852e0e..a32e4128a61d 100644
--- a/pkgs/by-name/sy/syshud/package.nix
+++ b/pkgs/by-name/sy/syshud/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  glibmm,
+  glibmm_2_4,
   gtk4-layer-shell,
   gtkmm4,
   libevdev,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    glibmm
+    glibmm_2_4
     gtk4-layer-shell
     gtkmm4
     libevdev
diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index 3d805a12a088..d50183704ea5 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -16,7 +16,7 @@
   libxtst,
   gobject-introspection,
   glib,
-  glibmm,
+  glibmm_2_4,
   gtkmm3,
   atk,
   pango,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxscrnsaver
     libxtst
     glib
-    glibmm
+    glibmm_2_4
     gtkmm3
     atk
     pango
diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
index 90da8d0df052..b8b75145f333 100644
--- a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
+++ b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   pkg-config,
   file,
-  glibmm,
+  glibmm_2_4,
   gst_all_1,
   gnome,
   apple-sdk_gstreamer,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   ];
 
   propagatedBuildInputs = [
-    glibmm
+    glibmm_2_4
     gst_all_1.gst-plugins-base
   ];
 
diff --git a/pkgs/development/libraries/libxmlxx/default.nix b/pkgs/development/libraries/libxmlxx/default.nix
index 0ef02c177e12..1985f19245f6 100644
--- a/pkgs/development/libraries/libxmlxx/default.nix
+++ b/pkgs/development/libraries/libxmlxx/default.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   libxml2,
-  glibmm,
+  glibmm_2_4,
   perl,
   gnome,
 }:
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [
     libxml2
-    glibmm
+    glibmm_2_4
   ];
 
   passthru = {
diff --git a/pkgs/development/libraries/libxmlxx/v3.nix b/pkgs/development/libraries/libxmlxx/v3.nix
index 9794a16da5b0..0f7b5878e2fa 100644
--- a/pkgs/development/libraries/libxmlxx/v3.nix
+++ b/pkgs/development/libraries/libxmlxx/v3.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   libxml2,
-  glibmm,
+  glibmm_2_4,
   perl,
   gnome,
   meson,
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     dblatex
   ];
 
-  buildInputs = [ glibmm ];
+  buildInputs = [ glibmm_2_4 ];
 
   propagatedBuildInputs = [ libxml2 ];
 
diff --git a/pkgs/development/libraries/pangomm/2.42.nix b/pkgs/development/libraries/pangomm/2.42.nix
index 51d397cca17b..d2af4fc7a32e 100644
--- a/pkgs/development/libraries/pangomm/2.42.nix
+++ b/pkgs/development/libraries/pangomm/2.42.nix
@@ -7,7 +7,7 @@
   ninja,
   python3,
   pango,
-  glibmm,
+  glibmm_2_4,
   cairomm_1_0,
   gnome,
 }:
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   ];
   propagatedBuildInputs = [
     pango
-    glibmm
+    glibmm_2_4
     cairomm_1_0
   ];
 
diff --git a/pkgs/development/libraries/pangomm/default.nix b/pkgs/development/libraries/pangomm/default.nix
index 8224b3a05f0f..bb264f81da8b 100644
--- a/pkgs/development/libraries/pangomm/default.nix
+++ b/pkgs/development/libraries/pangomm/default.nix
@@ -7,7 +7,7 @@
   ninja,
   python3,
   pango,
-  glibmm,
+  glibmm_2_4,
   cairomm_1_0,
   gnome,
 }:
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   ];
   propagatedBuildInputs = [
     pango
-    glibmm
+    glibmm_2_4
     cairomm_1_0
   ];
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f3b83d44a238..1acb89f12659 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1001,6 +1001,7 @@ mapAliases {
   glew-egl = throw "'glew-egl' has been renamed to/replaced by 'glew'"; # Converted to throw 2025-10-27
   glfw-wayland = throw "'glfw-wayland' has been renamed to/replaced by 'glfw'"; # Converted to throw 2025-10-27
   glfw-wayland-minecraft = throw "'glfw-wayland-minecraft' has been renamed to/replaced by 'glfw3-minecraft'"; # Converted to throw 2025-10-27
+  glibmm = throw "'glibmm' attribute has been removed from nixpkgs. Use a 'glibmm_*' attribute with an explicit ABI version instead."; # Added 2026-09-04
   globalprotect-openconnect = throw "'globalprotect-openconnect' was removed because it was unmaintained in Nixpkgs and needed upgrading to the Tauri rewrite, as the old version depends on the removed Qt 5 WebEngine"; # Added 2026-04-26
   glom = throw "'glom' has been removed as it was archived upstream and depended on libsoup 2.4"; # Added 2026-06-07
   glxinfo = throw "'glxinfo' has been renamed to/replaced by 'mesa-demos'"; # Converted to throw 2025-10-27
