From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] libsigcxx: rename to libsigcxx_2_0
Date: Sat, 05 Sep 2026 06:20:45 +0000
Message-ID: <560126.patch.ae25eb7f8396@nixpkgs.nixlore.dev>
In-Reply-To: <560126@nixpkgs.nixlore.dev>
References: <560126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560126/commits/ae25eb7f83967639b030b0c6e8cd59b8cb547f88
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the older ABI version as the default seems odd, so drop the
unsuffixed version similar to webkitgtk and as discussed in [1].

[1] https://github.com/NixOS/nixpkgs/pull/543345#issuecomment-5199018730
---
 .../graphics/inkscape/default.nix             |  4 +-
 pkgs/by-name/ar/ardour/package.nix            |  4 +-
 pkgs/by-name/ar/ardour_8/package.nix          |  4 +-
 pkgs/by-name/ar/art/package.nix               |  4 +-
 pkgs/by-name/as/asc/package.nix               |  4 +-
 pkgs/by-name/ca/cairomm_1_0/package.nix       |  4 +-
 pkgs/by-name/da/darkradiant/package.nix       |  4 +-
 pkgs/by-name/fr/freqtweak/package.nix         |  4 +-
 pkgs/by-name/gl/glibmm_2_4/package.nix        |  4 +-
 pkgs/by-name/in/ingen/package.nix             |  4 +-
 pkgs/by-name/js/jstest-gtk/package.nix        |  4 +-
 pkgs/by-name/li/libpar2/package.nix           |  4 +-
 pkgs/by-name/ma/mamba/package.nix             |  4 +-
 pkgs/by-name/no/non/package.nix               |  4 +-
 pkgs/by-name/nz/nzbget/package.nix            |  4 +-
 pkgs/by-name/pa/pavucontrol/package.nix       |  4 +-
 pkgs/by-name/pi/pingus/package.nix            |  4 +-
 pkgs/by-name/pi/pioneer/package.nix           |  4 +-
 pkgs/by-name/ra/rawtherapee/package.nix       |  4 +-
 pkgs/by-name/sc/scopehal-apps/package.nix     |  4 +-
 pkgs/by-name/so/sooperlooper/package.nix      |  4 +-
 pkgs/by-name/su/subtitleeditor/package.nix    |  4 +-
 pkgs/by-name/sv/svxlink/package.nix           |  4 +-
 pkgs/by-name/sy/synfigstudio/package.nix      |  6 +--
 pkgs/by-name/wa/waybar/package.nix            |  4 +-
 pkgs/by-name/wo/workrave/package.nix          |  4 +-
 pkgs/by-name/xk/xkb-switch-i3/package.nix     |  4 +-
 pkgs/by-name/xt/xtuner/package.nix            |  4 +-
 pkgs/development/libraries/libsigcxx/2.0.nix  | 48 +++++++++++++++++++
 .../libraries/libsigcxx/default.nix           | 48 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 32 files changed, 107 insertions(+), 106 deletions(-)
 create mode 100644 pkgs/development/libraries/libsigcxx/2.0.nix
 delete mode 100644 pkgs/development/libraries/libsigcxx/default.nix

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index ea217e686e2b..075e288bbb2e 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -29,7 +29,7 @@
   libpng,
   librevenge,
   librsvg,
-  libsigcxx,
+  libsigcxx_2_0,
   libvisio,
   libwpg,
   libxft,
@@ -165,7 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     librevenge
     librsvg # for loading icons
-    libsigcxx
+    libsigcxx_2_0
     libvisio
     libwpg
     libxft
diff --git a/pkgs/by-name/ar/ardour/package.nix b/pkgs/by-name/ar/ardour/package.nix
index 6c959449fc11..cd28884be1be 100644
--- a/pkgs/by-name/ar/ardour/package.nix
+++ b/pkgs/by-name/ar/ardour/package.nix
@@ -36,7 +36,7 @@
   libpulseaudio,
   librdf_rasqal,
   libsamplerate,
-  libsigcxx,
+  libsigcxx_2_0,
   libsndfile,
   libusb1,
   libuv,
@@ -154,7 +154,7 @@ let
       libogg
       librdf_rasqal
       libsamplerate
-      libsigcxx
+      libsigcxx_2_0
       libsndfile
       libusb1
       libuv
diff --git a/pkgs/by-name/ar/ardour_8/package.nix b/pkgs/by-name/ar/ardour_8/package.nix
index f673a096dab8..dbdbcb77d05f 100644
--- a/pkgs/by-name/ar/ardour_8/package.nix
+++ b/pkgs/by-name/ar/ardour_8/package.nix
@@ -31,7 +31,7 @@
   libpulseaudio,
   librdf_rasqal,
   libsamplerate,
-  libsigcxx,
+  libsigcxx_2_0,
   libsndfile,
   libusb1,
   libuv,
@@ -141,7 +141,7 @@ stdenv.mkDerivation (
       libpulseaudio
       librdf_rasqal
       libsamplerate
-      libsigcxx
+      libsigcxx_2_0
       libsndfile
       libusb1
       libuv
diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index 8afeb8325884..10e3d911dd0d 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -25,7 +25,7 @@
   fftwSinglePrec,
   expat,
   pcre2,
-  libsigcxx,
+  libsigcxx_2_0,
   lensfun,
   librsvg,
   libcanberra-gtk3,
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     fftwSinglePrec
     expat
     pcre2
-    libsigcxx
+    libsigcxx_2_0
     lensfun
     librsvg
     exiv2
diff --git a/pkgs/by-name/as/asc/package.nix b/pkgs/by-name/as/asc/package.nix
index c28bd20cd0ef..2d1bc8b33a84 100644
--- a/pkgs/by-name/as/asc/package.nix
+++ b/pkgs/by-name/as/asc/package.nix
@@ -6,7 +6,7 @@
   SDL_image,
   SDL_mixer,
   SDL_sound,
-  libsigcxx,
+  libsigcxx_2_0,
   physfs,
   boost,
   expat,
@@ -64,7 +64,7 @@ stdenv.mkDerivation {
     flac
     libvorbis
     libogg
-    libsigcxx
+    libsigcxx_2_0
   ];
 
   meta = {
diff --git a/pkgs/by-name/ca/cairomm_1_0/package.nix b/pkgs/by-name/ca/cairomm_1_0/package.nix
index 7d48339c2704..ac957ad4ae54 100644
--- a/pkgs/by-name/ca/cairomm_1_0/package.nix
+++ b/pkgs/by-name/ca/cairomm_1_0/package.nix
@@ -6,7 +6,7 @@
   boost,
   cairo,
   fontconfig,
-  libsigcxx,
+  libsigcxx_2_0,
   meson,
   ninja,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [
     cairo
-    libsigcxx
+    libsigcxx_2_0
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/da/darkradiant/package.nix b/pkgs/by-name/da/darkradiant/package.nix
index 25f7f9f17809..e0983f0b28e0 100644
--- a/pkgs/by-name/da/darkradiant/package.nix
+++ b/pkgs/by-name/da/darkradiant/package.nix
@@ -8,7 +8,7 @@
   libjpeg,
   wxwidgets_3_2,
   libxml2,
-  libsigcxx,
+  libsigcxx_2_0,
   libpng,
   openal,
   libvorbis,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     wxwidgets_3_2
     libxml2
-    libsigcxx
+    libsigcxx_2_0
     libpng
     openal
     libvorbis
diff --git a/pkgs/by-name/fr/freqtweak/package.nix b/pkgs/by-name/fr/freqtweak/package.nix
index 82565ad4ebaa..5d252b8ee4bf 100644
--- a/pkgs/by-name/fr/freqtweak/package.nix
+++ b/pkgs/by-name/fr/freqtweak/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   fftwFloat,
   libjack2,
-  libsigcxx,
+  libsigcxx_2_0,
   libxml2,
   wxwidgets_3_2,
 
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
   buildInputs = [
     fftwFloat
     libjack2
-    libsigcxx
+    libsigcxx_2_0
     libxml2
     wxwidgets_3_2
   ];
diff --git a/pkgs/by-name/gl/glibmm_2_4/package.nix b/pkgs/by-name/gl/glibmm_2_4/package.nix
index 13cf5e5d141c..1bcc205b000b 100644
--- a/pkgs/by-name/gl/glibmm_2_4/package.nix
+++ b/pkgs/by-name/gl/glibmm_2_4/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   gnum4,
   glib,
-  libsigcxx,
+  libsigcxx_2_0,
   gnome,
   meson,
   ninja,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   propagatedBuildInputs = [
     glib
-    libsigcxx
+    libsigcxx_2_0
   ];
 
   doCheck = false; # fails. one test needs the net, another /etc/fstab
diff --git a/pkgs/by-name/in/ingen/package.nix b/pkgs/by-name/in/ingen/package.nix
index 84d6abace175..d96c966a9676 100644
--- a/pkgs/by-name/in/ingen/package.nix
+++ b/pkgs/by-name/in/ingen/package.nix
@@ -5,7 +5,7 @@
   portaudio,
   boost,
   libjack2,
-  libsigcxx,
+  libsigcxx_2_0,
   lilv,
   pkg-config,
   python3,
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
   buildInputs = [
     boost
     libjack2
-    libsigcxx
+    libsigcxx_2_0
     lilv
     portaudio
     raul
diff --git a/pkgs/by-name/js/jstest-gtk/package.nix b/pkgs/by-name/js/jstest-gtk/package.nix
index ba476a2b6b81..b5ceca969b97 100644
--- a/pkgs/by-name/js/jstest-gtk/package.nix
+++ b/pkgs/by-name/js/jstest-gtk/package.nix
@@ -5,7 +5,7 @@
   cmake,
   pkg-config,
   gtkmm3,
-  libsigcxx,
+  libsigcxx_2_0,
   libx11,
 }:
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
   ];
   buildInputs = [
     gtkmm3
-    libsigcxx
+    libsigcxx_2_0
     libx11
   ];
 
diff --git a/pkgs/by-name/li/libpar2/package.nix b/pkgs/by-name/li/libpar2/package.nix
index 2d29d4d81eb7..5b718cead6c8 100644
--- a/pkgs/by-name/li/libpar2/package.nix
+++ b/pkgs/by-name/li/libpar2/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
-  libsigcxx,
+  libsigcxx_2_0,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libsigcxx ];
+  buildInputs = [ libsigcxx_2_0 ];
 
   patches = [ ./libpar2-0.4-external-verification.patch ];
 
diff --git a/pkgs/by-name/ma/mamba/package.nix b/pkgs/by-name/ma/mamba/package.nix
index d12b7cb7f624..ff9a30389ce6 100644
--- a/pkgs/by-name/ma/mamba/package.nix
+++ b/pkgs/by-name/ma/mamba/package.nix
@@ -10,7 +10,7 @@
   libjack2,
   alsa-lib,
   liblo,
-  libsigcxx,
+  libsigcxx_2_0,
   libsmf,
 }:
 
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjack2
     alsa-lib
     liblo
-    libsigcxx
+    libsigcxx_2_0
     libsmf
   ];
 
diff --git a/pkgs/by-name/no/non/package.nix b/pkgs/by-name/no/non/package.nix
index aad1eee48a15..9fa7a40848d5 100644
--- a/pkgs/by-name/no/non/package.nix
+++ b/pkgs/by-name/no/non/package.nix
@@ -11,7 +11,7 @@
   libsndfile,
   ladspa-header,
   liblo,
-  libsigcxx,
+  libsigcxx_2_0,
   lrdf,
   waf,
 }:
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     libsndfile
     ladspa-header
     liblo
-    libsigcxx
+    libsigcxx_2_0
     lrdf
   ];
 
diff --git a/pkgs/by-name/nz/nzbget/package.nix b/pkgs/by-name/nz/nzbget/package.nix
index bd8a64cc1cf3..5e13e2fd94b2 100644
--- a/pkgs/by-name/nz/nzbget/package.nix
+++ b/pkgs/by-name/nz/nzbget/package.nix
@@ -9,7 +9,7 @@
   libgcrypt,
   libpar2,
   libcap,
-  libsigcxx,
+  libsigcxx_2_0,
   libxml2,
   ncurses,
   openssl,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgcrypt
     libpar2
     libcap
-    libsigcxx
+    libsigcxx_2_0
     libxml2
     ncurses
     openssl
diff --git a/pkgs/by-name/pa/pavucontrol/package.nix b/pkgs/by-name/pa/pavucontrol/package.nix
index d2daf3b76af5..52c92d887482 100644
--- a/pkgs/by-name/pa/pavucontrol/package.nix
+++ b/pkgs/by-name/pa/pavucontrol/package.nix
@@ -6,7 +6,7 @@
   intltool,
   libpulseaudio,
   gtkmm4,
-  libsigcxx,
+  libsigcxx_2_0,
   # Since version 6.1, libcanberra is optional
   withLibcanberra ? true,
   libcanberra-gtk3,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libpulseaudio
     gtkmm4
-    libsigcxx
+    libsigcxx_2_0
     (lib.optionals withLibcanberra libcanberra-gtk3)
     json-glib
     adwaita-icon-theme
diff --git a/pkgs/by-name/pi/pingus/package.nix b/pkgs/by-name/pi/pingus/package.nix
index f1795ee2a9aa..daa41c7aa6f0 100644
--- a/pkgs/by-name/pi/pingus/package.nix
+++ b/pkgs/by-name/pi/pingus/package.nix
@@ -12,7 +12,7 @@
   fmt,
   gtest,
   libpng,
-  libsigcxx,
+  libsigcxx_2_0,
   argpp,
   geomcpp,
   logmich,
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
     fmt
     gtest
     libpng
-    libsigcxx
+    libsigcxx_2_0
     argpp
     geomcpp
     logmich
diff --git a/pkgs/by-name/pi/pioneer/package.nix b/pkgs/by-name/pi/pioneer/package.nix
index 87a8dd2571e3..797f7d370d52 100644
--- a/pkgs/by-name/pi/pioneer/package.nix
+++ b/pkgs/by-name/pi/pioneer/package.nix
@@ -11,7 +11,7 @@
   libGL,
   libGLU,
   libpng,
-  libsigcxx,
+  libsigcxx_2_0,
   libvorbis,
   libx11,
   lua5_2,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libGLU
     libpng
-    libsigcxx
+    libsigcxx_2_0
     libvorbis
     libx11
     lua5_2
diff --git a/pkgs/by-name/ra/rawtherapee/package.nix b/pkgs/by-name/ra/rawtherapee/package.nix
index 572c6829e525..2e6dae849f91 100644
--- a/pkgs/by-name/ra/rawtherapee/package.nix
+++ b/pkgs/by-name/ra/rawtherapee/package.nix
@@ -25,7 +25,7 @@
   fftwSinglePrec,
   expat,
   pcre2,
-  libsigcxx,
+  libsigcxx_2_0,
   lensfun,
   librsvg,
   libcanberra-gtk3,
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     fftwSinglePrec
     expat
     pcre2
-    libsigcxx
+    libsigcxx_2_0
     lensfun
     librsvg
     exiv2
diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
index f0d13037e83e..70c48c675e0d 100644
--- a/pkgs/by-name/sc/scopehal-apps/package.nix
+++ b/pkgs/by-name/sc/scopehal-apps/package.nix
@@ -10,7 +10,7 @@
   libpng,
   libtirpc,
   liblxi,
-  libsigcxx,
+  libsigcxx_2_0,
   zlib,
   wrapGAppsHook3,
   makeBinaryWrapper,
@@ -65,7 +65,7 @@ stdenv.mkDerivation {
     hidapi
     liblxi
     libpng
-    libsigcxx
+    libsigcxx_2_0
     vulkan-headers
     vulkan-loader
     yaml-cpp
diff --git a/pkgs/by-name/so/sooperlooper/package.nix b/pkgs/by-name/so/sooperlooper/package.nix
index 78b2aa4baa32..22efae021550 100644
--- a/pkgs/by-name/so/sooperlooper/package.nix
+++ b/pkgs/by-name/so/sooperlooper/package.nix
@@ -11,7 +11,7 @@
   libjack2,
   libsndfile,
   wxwidgets_3_2,
-  libsigcxx,
+  libsigcxx_2_0,
   libsamplerate,
   rubberband,
   gettext,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjack2
     libsndfile
     wxwidgets_3_2
-    libsigcxx
+    libsigcxx_2_0
     libsamplerate
     rubberband
     gettext
diff --git a/pkgs/by-name/su/subtitleeditor/package.nix b/pkgs/by-name/su/subtitleeditor/package.nix
index ff0427899d63..e037a189158d 100644
--- a/pkgs/by-name/su/subtitleeditor/package.nix
+++ b/pkgs/by-name/su/subtitleeditor/package.nix
@@ -12,7 +12,7 @@
   gtkmm3,
   gst_all_1,
   hicolor-icon-theme,
-  libsigcxx,
+  libsigcxx_2_0,
   libxmlxx,
   xdg-utils,
   isocodes,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-ugly
     gst_all_1.gst-libav
     hicolor-icon-theme
-    libsigcxx
+    libsigcxx_2_0
     libxmlxx
     xdg-utils
     isocodes
diff --git a/pkgs/by-name/sv/svxlink/package.nix b/pkgs/by-name/sv/svxlink/package.nix
index 4a18d7a4ac85..9f16bf326f39 100644
--- a/pkgs/by-name/sv/svxlink/package.nix
+++ b/pkgs/by-name/sv/svxlink/package.nix
@@ -11,7 +11,7 @@
   gsm,
   libgcrypt,
   libgpiod_1,
-  libsigcxx,
+  libsigcxx_2_0,
   popt,
   qt5,
   rtl-sdr,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgcrypt
     libgpiod_1
     libopus
-    libsigcxx
+    libsigcxx_2_0
     popt
     qt5.qtbase
     rtl-sdr
diff --git a/pkgs/by-name/sy/synfigstudio/package.nix b/pkgs/by-name/sy/synfigstudio/package.nix
index 48f43a2ce337..40451c3161ff 100644
--- a/pkgs/by-name/sy/synfigstudio/package.nix
+++ b/pkgs/by-name/sy/synfigstudio/package.nix
@@ -15,7 +15,7 @@
   gtk3,
   gtkmm3,
   libjack2,
-  libsigcxx,
+  libsigcxx_2_0,
   libxmlxx,
   mlt,
   imagemagick,
@@ -81,7 +81,7 @@ let
       ETL
       glibmm_2_4
       mlt
-      libsigcxx
+      libsigcxx_2_0
       libxmlxx
       imagemagick
       harfbuzz
@@ -135,7 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtkmm3
     imagemagick
     libjack2
-    libsigcxx
+    libsigcxx_2_0
     libxmlxx
     mlt
     fontconfig
diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
index c7f454a67efc..e1a58ed3d510 100644
--- a/pkgs/by-name/wa/waybar/package.nix
+++ b/pkgs/by-name/wa/waybar/package.nix
@@ -22,7 +22,7 @@
   libmpdclient,
   libnl,
   libpulseaudio,
-  libsigcxx,
+  libsigcxx_2_0,
   libxkbcommon,
   meson,
   ncurses,
@@ -123,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk-layer-shell
     gtkmm3
     jsoncpp
-    libsigcxx
+    libsigcxx_2_0
     libxkbcommon
     spdlog
     wayland
diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index d50183704ea5..cd895043cea1 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -26,7 +26,7 @@
   dbus,
   dbus-glib,
   gst_all_1,
-  libsigcxx,
+  libsigcxx_2_0,
   boost,
   python3Packages,
 }:
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gstreamer
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
-    libsigcxx
+    libsigcxx_2_0
     boost
   ];
 
diff --git a/pkgs/by-name/xk/xkb-switch-i3/package.nix b/pkgs/by-name/xk/xkb-switch-i3/package.nix
index 8c9c30807523..3965ddb59461 100644
--- a/pkgs/by-name/xk/xkb-switch-i3/package.nix
+++ b/pkgs/by-name/xk/xkb-switch-i3/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   i3,
   jsoncpp,
-  libsigcxx,
+  libsigcxx_2_0,
   libx11,
   libxkbfile,
   pkg-config,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     i3
     jsoncpp
-    libsigcxx
+    libsigcxx_2_0
     libx11
     libxkbfile
   ];
diff --git a/pkgs/by-name/xt/xtuner/package.nix b/pkgs/by-name/xt/xtuner/package.nix
index ed94f34e9a20..4375e8750231 100644
--- a/pkgs/by-name/xt/xtuner/package.nix
+++ b/pkgs/by-name/xt/xtuner/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libjack2,
   liblo,
-  libsigcxx,
+  libsigcxx_2_0,
   zita-resampler,
   fftwFloat,
 }:
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libjack2
     liblo
-    libsigcxx
+    libsigcxx_2_0
     zita-resampler
     fftwFloat
   ];
diff --git a/pkgs/development/libraries/libsigcxx/2.0.nix b/pkgs/development/libraries/libsigcxx/2.0.nix
new file mode 100644
index 000000000000..0d72ebe9958e
--- /dev/null
+++ b/pkgs/development/libraries/libsigcxx/2.0.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  meson,
+  ninja,
+  gnome,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libsigc++";
+  version = "2.12.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/libsigc++/${lib.versions.majorMinor version}/libsigc++-${version}.tar.xz";
+    sha256 = "sha256-qdvuMjNR0Qm3ruB0qcuJyj57z4rY7e8YUfTPNZvVCEM=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "libsigc++";
+      attrPath = "libsigcxx_2_0";
+      versionPolicy = "odd-unstable";
+      freeze = "2.99.1";
+    };
+  };
+
+  meta = {
+    homepage = "https://libsigcplusplus.github.io/libsigcplusplus/";
+    description = "Typesafe callback system for standard C++";
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/libsigcxx/default.nix b/pkgs/development/libraries/libsigcxx/default.nix
deleted file mode 100644
index 95f040620245..000000000000
--- a/pkgs/development/libraries/libsigcxx/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  meson,
-  ninja,
-  gnome,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libsigc++";
-  version = "2.12.1";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/libsigc++/${lib.versions.majorMinor version}/libsigc++-${version}.tar.xz";
-    sha256 = "sha256-qdvuMjNR0Qm3ruB0qcuJyj57z4rY7e8YUfTPNZvVCEM=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-  ];
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "libsigc++";
-      attrPath = "libsigcxx";
-      versionPolicy = "odd-unstable";
-      freeze = "2.99.1";
-    };
-  };
-
-  meta = {
-    homepage = "https://libsigcplusplus.github.io/libsigcplusplus/";
-    description = "Typesafe callback system for standard C++";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1de0a62e48b6..1c7b3ef456f3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1397,6 +1397,7 @@ mapAliases {
   librewolf-wayland = throw "'librewolf-wayland' has been renamed to/replaced by 'librewolf'"; # Converted to throw 2025-10-27
   librtlsdr = throw "'librtlsdr' has been renamed to/replaced by 'rtl-sdr'"; # Converted to throw 2025-10-27
   libsForQt515 = throw "'libsForQt515' has been renamed to/replaced by 'libsForQt5'"; # Converted to throw 2025-10-27
+  libsigcxx = throw "'libsigcxx' attribute has been removed from nixpkgs. Use a 'libsigcxx_*' attribute with an explicit ABI version instead."; # Added 2026-09-05
   libSM = libsm; # Added 2026-02-04
   libsmartcols = warnAlias "'util-linux' should be used instead of 'libsmartcols'" util-linux; # Added 2025-09-03
   libsoup = throw "'libsoup' has been renamed to/replaced by 'libsoup_2_4'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c46a30843446..118df95e2d64 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6047,7 +6047,7 @@ with pkgs;
     libprom
     ;
 
-  libsigcxx = callPackage ../development/libraries/libsigcxx { };
+  libsigcxx_2_0 = callPackage ../development/libraries/libsigcxx/2.0.nix { };
 
   libsigcxx30 = callPackage ../development/libraries/libsigcxx/3.0.nix { };
 
