From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cairomm: rename to cairomm_1_0
Date: Fri, 28 Aug 2026 19:15:48 +0000
Message-ID: <557479.patch.5404e0604215@nixpkgs.nixlore.dev>
In-Reply-To: <557479@nixpkgs.nixlore.dev>
References: <557479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557479/commits/5404e0604215a81427829932f755e7e2a94b4f7a
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the older ABI version as the default seems odd and the different
cairomm packages appear to be fundamentally incompatible, so drop the
unsuffixed version similar to webkitgtk and as discussed in [1].

[1] https://github.com/NixOS/nixpkgs/pull/543345#issuecomment-5199018730
---
 pkgs/by-name/ad/adaptagrams/package.nix       |  4 +-
 pkgs/by-name/ar/ardour/package.nix            |  4 +-
 pkgs/by-name/ar/ardour_8/package.nix          |  4 +-
 pkgs/by-name/ca/cairomm/package.nix           | 59 -------------------
 pkgs/by-name/ca/cairomm_1_0/package.nix       | 59 +++++++++++++++++++
 pkgs/by-name/gi/gimagereader/package.nix      |  4 +-
 pkgs/by-name/gt/gtkmm3/package.nix            |  4 +-
 pkgs/by-name/in/infamousplugins/package.nix   |  4 +-
 pkgs/by-name/ip/iptsd/package.nix             |  4 +-
 pkgs/by-name/op/openav-artyfx/package.nix     |  4 +-
 pkgs/by-name/so/sorcer/package.nix            |  4 +-
 pkgs/by-name/tr/trillian-im/package.nix       |  4 +-
 pkgs/by-name/wo/workrave/package.nix          |  4 +-
 pkgs/development/libraries/pangomm/2.42.nix   |  4 +-
 .../development/libraries/pangomm/default.nix |  4 +-
 .../python-modules/graph-tool/default.nix     |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 17 files changed, 88 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/by-name/ca/cairomm/package.nix
 create mode 100644 pkgs/by-name/ca/cairomm_1_0/package.nix

diff --git a/pkgs/by-name/ad/adaptagrams/package.nix b/pkgs/by-name/ad/adaptagrams/package.nix
index e838fd54d8e2..d112bfe267cd 100644
--- a/pkgs/by-name/ad/adaptagrams/package.nix
+++ b/pkgs/by-name/ad/adaptagrams/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
-  cairomm,
+  cairomm_1_0,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    cairomm
+    cairomm_1_0
   ];
 
   meta = {
diff --git a/pkgs/by-name/ar/ardour/package.nix b/pkgs/by-name/ar/ardour/package.nix
index 0659af469370..1d48b17f996a 100644
--- a/pkgs/by-name/ar/ardour/package.nix
+++ b/pkgs/by-name/ar/ardour/package.nix
@@ -8,7 +8,7 @@
   apple-sdk,
   aubio,
   boost,
-  cairomm,
+  cairomm_1_0,
   cppunit,
   curl,
   darwin,
@@ -134,7 +134,7 @@ let
     buildInputs = [
       aubio
       boost
-      cairomm
+      cairomm_1_0
       cppunit
       curl
       ffmpeg
diff --git a/pkgs/by-name/ar/ardour_8/package.nix b/pkgs/by-name/ar/ardour_8/package.nix
index aa870cdd312d..c2d57cfcdd91 100644
--- a/pkgs/by-name/ar/ardour_8/package.nix
+++ b/pkgs/by-name/ar/ardour_8/package.nix
@@ -6,7 +6,7 @@
   alsa-lib,
   aubio,
   boost,
-  cairomm,
+  cairomm_1_0,
   cppunit,
   curl,
   dbus,
@@ -120,7 +120,7 @@ stdenv.mkDerivation (
       alsa-lib
       aubio
       boost
-      cairomm
+      cairomm_1_0
       cppunit
       curl
       dbus
diff --git a/pkgs/by-name/ca/cairomm/package.nix b/pkgs/by-name/ca/cairomm/package.nix
deleted file mode 100644
index 06fc8e71d9d2..000000000000
--- a/pkgs/by-name/ca/cairomm/package.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  fetchurl,
-  stdenv,
-  lib,
-  pkg-config,
-  boost,
-  cairo,
-  fontconfig,
-  libsigcxx,
-  meson,
-  ninja,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "cairomm";
-  version = "1.14.5";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "https://www.cairographics.org/releases/cairomm-${finalAttrs.version}.tar.xz";
-    sha256 = "cBNiA1QMiE6Jzhye37Y2m5lTk39s1ZbZfHjJdYpdSNs=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    boost # for tests
-    fontconfig
-  ];
-
-  propagatedBuildInputs = [
-    cairo
-    libsigcxx
-  ];
-
-  mesonFlags = [
-    "-Dbuild-tests=true"
-  ];
-
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  meta = {
-    description = "C++ bindings for the Cairo vector graphics library";
-    homepage = "https://www.cairographics.org/";
-    license = with lib.licenses; [
-      lgpl2Plus
-      mpl10
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/ca/cairomm_1_0/package.nix b/pkgs/by-name/ca/cairomm_1_0/package.nix
new file mode 100644
index 000000000000..06fc8e71d9d2
--- /dev/null
+++ b/pkgs/by-name/ca/cairomm_1_0/package.nix
@@ -0,0 +1,59 @@
+{
+  fetchurl,
+  stdenv,
+  lib,
+  pkg-config,
+  boost,
+  cairo,
+  fontconfig,
+  libsigcxx,
+  meson,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "cairomm";
+  version = "1.14.5";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "https://www.cairographics.org/releases/cairomm-${finalAttrs.version}.tar.xz";
+    sha256 = "cBNiA1QMiE6Jzhye37Y2m5lTk39s1ZbZfHjJdYpdSNs=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost # for tests
+    fontconfig
+  ];
+
+  propagatedBuildInputs = [
+    cairo
+    libsigcxx
+  ];
+
+  mesonFlags = [
+    "-Dbuild-tests=true"
+  ];
+
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  meta = {
+    description = "C++ bindings for the Cairo vector graphics library";
+    homepage = "https://www.cairographics.org/";
+    license = with lib.licenses; [
+      lgpl2Plus
+      mpl10
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/gi/gimagereader/package.nix b/pkgs/by-name/gi/gimagereader/package.nix
index b6c8f4741587..27e5c03b4f43 100644
--- a/pkgs/by-name/gi/gimagereader/package.nix
+++ b/pkgs/by-name/gi/gimagereader/package.nix
@@ -29,7 +29,7 @@
   gtksourceviewmm,
   gtkspell3,
   gtkspellmm,
-  cairomm,
+  cairomm_1_0,
   kdePackages,
   qt6Packages,
   withQt6 ? false,
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     tesseract
     poppler
     doxygen
-    cairomm
+    cairomm_1_0
     gtkmm3
     gtksourceview3
     gtksourceviewmm
diff --git a/pkgs/by-name/gt/gtkmm3/package.nix b/pkgs/by-name/gt/gtkmm3/package.nix
index ce5d82602a49..e753218ed3a3 100644
--- a/pkgs/by-name/gt/gtkmm3/package.nix
+++ b/pkgs/by-name/gt/gtkmm3/package.nix
@@ -8,7 +8,7 @@
   python3,
   gtk3,
   glibmm,
-  cairomm,
+  cairomm_1_0,
   pangomm,
   atkmm,
   libepoxy,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     glibmm
     gtk3
     atkmm
-    cairomm
+    cairomm_1_0
     pangomm
   ];
 
diff --git a/pkgs/by-name/in/infamousplugins/package.nix b/pkgs/by-name/in/infamousplugins/package.nix
index 37b786e422b8..12cc4f241c98 100644
--- a/pkgs/by-name/in/infamousplugins/package.nix
+++ b/pkgs/by-name/in/infamousplugins/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  cairomm,
+  cairomm_1_0,
   cmake,
   lv2,
   libpthread-stubs,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
   buildInputs = [
-    cairomm
+    cairomm_1_0
     lv2
     libpthread-stubs
     libxdmcp
diff --git a/pkgs/by-name/ip/iptsd/package.nix b/pkgs/by-name/ip/iptsd/package.nix
index eecabac7b8df..e3942e11bc9e 100644
--- a/pkgs/by-name/ip/iptsd/package.nix
+++ b/pkgs/by-name/ip/iptsd/package.nix
@@ -6,7 +6,7 @@
   meson,
   ninja,
   pkg-config,
-  cairomm,
+  cairomm_1_0,
   cli11,
   eigen,
   hidrd,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontUseCmakeConfigure = true;
 
   buildInputs = [
-    cairomm
+    cairomm_1_0
     cli11
     eigen
     hidrd
diff --git a/pkgs/by-name/op/openav-artyfx/package.nix b/pkgs/by-name/op/openav-artyfx/package.nix
index cc615bb1fb98..afbfbc6d5b74 100644
--- a/pkgs/by-name/op/openav-artyfx/package.nix
+++ b/pkgs/by-name/op/openav-artyfx/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cairomm,
+  cairomm_1_0,
   cmake,
   libjack2,
   libpthread-stubs,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
   buildInputs = [
-    cairomm
+    cairomm_1_0
     libjack2
     libpthread-stubs
     libxdmcp
diff --git a/pkgs/by-name/so/sorcer/package.nix b/pkgs/by-name/so/sorcer/package.nix
index 40f8128e1cc4..eb7337662b09 100644
--- a/pkgs/by-name/so/sorcer/package.nix
+++ b/pkgs/by-name/so/sorcer/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   boost,
-  cairomm,
+  cairomm_1_0,
   cmake,
   libsndfile,
   lv2,
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     boost
-    cairomm
+    cairomm_1_0
     libsndfile
     lv2
     ntk
diff --git a/pkgs/by-name/tr/trillian-im/package.nix b/pkgs/by-name/tr/trillian-im/package.nix
index cea912f0a071..e8ed48d57429 100644
--- a/pkgs/by-name/tr/trillian-im/package.nix
+++ b/pkgs/by-name/tr/trillian-im/package.nix
@@ -6,7 +6,7 @@
   dpkg,
   atkmm,
   cairo,
-  cairomm,
+  cairomm_1_0,
   gtk3,
   gtkmm3,
   libnotify,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     atkmm
     cairo
-    cairomm
+    cairomm_1_0
     gtk3
     gtkmm3
     libnotify
diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index 033167a6788d..3d805a12a088 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -22,7 +22,7 @@
   pango,
   pangomm,
   cairo,
-  cairomm,
+  cairomm_1_0,
   dbus,
   dbus-glib,
   gst_all_1,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     pango
     pangomm
     cairo
-    cairomm
+    cairomm_1_0
     dbus
     dbus-glib
     gst_all_1.gstreamer
diff --git a/pkgs/development/libraries/pangomm/2.42.nix b/pkgs/development/libraries/pangomm/2.42.nix
index 7353f68357ab..51d397cca17b 100644
--- a/pkgs/development/libraries/pangomm/2.42.nix
+++ b/pkgs/development/libraries/pangomm/2.42.nix
@@ -8,7 +8,7 @@
   python3,
   pango,
   glibmm,
-  cairomm,
+  cairomm_1_0,
   gnome,
 }:
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [
     pango
     glibmm
-    cairomm
+    cairomm_1_0
   ];
 
   doCheck = true;
diff --git a/pkgs/development/libraries/pangomm/default.nix b/pkgs/development/libraries/pangomm/default.nix
index 7e2c5f652a14..8224b3a05f0f 100644
--- a/pkgs/development/libraries/pangomm/default.nix
+++ b/pkgs/development/libraries/pangomm/default.nix
@@ -8,7 +8,7 @@
   python3,
   pango,
   glibmm,
-  cairomm,
+  cairomm_1_0,
   gnome,
 }:
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [
     pango
     glibmm
-    cairomm
+    cairomm_1_0
   ];
 
   doCheck = true;
diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index e58456161e71..a0ab49d3c478 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -5,7 +5,7 @@
   stdenv,
 
   boost191,
-  cairomm,
+  cairomm_1_0,
   cgal,
   expat,
   fontconfig,
@@ -94,7 +94,7 @@ buildPythonPackage (finalAttrs: {
   # https://graph-tool.skewed.de/installation.html#manual-compilation
   buildInputs = [
     boost'
-    cairomm
+    cairomm_1_0
     cgal
     expat
     mpfr
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6452d66cee02..efb7f236cc7f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -457,6 +457,7 @@ mapAliases {
   c0 = throw "'c0' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   caddyfile-language-server = throw "'caddyfile-language-server' has been removed as it is unmaintained upstream"; # Added 2026-06-17
   caido = warnAlias "'caido' has been split into 'caido-cli' and 'caido-desktop'." caido-desktop; # Added 2026-03-03
+  cairomm = throw "'cairomm' attribute has been removed from nixpkgs. Use a 'cairomm_*' attribute with an explicit ABI version instead."; # Added 2026-08-28
   calculix = throw "'calculix' has been renamed to/replaced by 'calculix-ccx'"; # Converted to throw 2025-10-27
   calligra = throw "'calligra' has been renamed to/replaced by 'kdePackages.calligra'"; # Converted to throw 2025-10-27
   callPackage_i686 = throw "'callPackage_i686' has been renamed to/replaced by 'pkgsi686Linux.callPackage'"; # Converted to throw 2025-10-27
