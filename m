From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] treewide: drop gst-vaapi
Date: Sun, 28 Jun 2026 12:23:02 +0000
Message-ID: <536281.patch.b812bc2a4a15@nixpkgs.nixlore.dev>
In-Reply-To: <536281@nixpkgs.nixlore.dev>
References: <536281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536281/commits/b812bc2a4a1597b73bc9a5422318fe6bcc9bde34
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream dropped it and it no longer builds.
---
 .../obs-studio/plugins/obs-vaapi/default.nix  |   2 -
 pkgs/by-name/ci/citrix-workspace/package.nix  |   1 -
 pkgs/by-name/de/deltachat-tauri/package.nix   |   1 -
 .../fl/flet-client-flutter/package.nix        |   2 +-
 .../gn/gnome-network-displays/package.nix     |   1 -
 pkgs/by-name/ka/kazumi/package.nix            |   1 -
 pkgs/by-name/pi/picard/package.nix            |  18 +--
 pkgs/by-name/pi/pipeline/package.nix          |   1 -
 pkgs/by-name/py/pympress/package.nix          |   1 -
 pkgs/by-name/xp/xpra/package.nix              |   1 -
 .../libraries/gstreamer/default.nix           |   3 +-
 .../libraries/gstreamer/vaapi/default.nix     | 120 ------------------
 pkgs/development/libraries/qt-6/default.nix   |   1 -
 .../qt-6/modules/qtmultimedia/default.nix     |   2 -
 14 files changed, 9 insertions(+), 146 deletions(-)
 delete mode 100644 pkgs/development/libraries/gstreamer/vaapi/default.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vaapi/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-vaapi/default.nix
index fd7837eb5cc3..840c5a50ac76 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vaapi/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vaapi/default.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation rec {
   # - We need "getLib" instead of default derivation, otherwise it brings gstreamer-bin;
   # - without gst-plugins-base it won't even show proper errors in logs;
   # - Without gst-plugins-bad it won't find element "vapostproc";
-  # - gst-vaapi adds "VA-API" to "Encoder type";
   # Tip: "could not link appsrc to videoconvert1" can mean a lot of things, enable GST_DEBUG=2 for help.
   passthru.obsWrapperArguments =
     let
@@ -48,7 +47,6 @@ stdenv.mkDerivation rec {
       gstreamer
       gst-plugins-base
       gst-plugins-bad
-      gst-vaapi
     ];
 
   # Fix output directory
diff --git a/pkgs/by-name/ci/citrix-workspace/package.nix b/pkgs/by-name/ci/citrix-workspace/package.nix
index 7b1f996bfcf2..9051b4e72b37 100644
--- a/pkgs/by-name/ci/citrix-workspace/package.nix
+++ b/pkgs/by-name/ci/citrix-workspace/package.nix
@@ -91,7 +91,6 @@ let
     gst_all_1.gst-plugins-good
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-vaapi
   ];
 
   gstPluginPath = lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" gstPackages;
diff --git a/pkgs/by-name/de/deltachat-tauri/package.nix b/pkgs/by-name/de/deltachat-tauri/package.nix
index 26cb46756bca..1387196ffbae 100644
--- a/pkgs/by-name/de/deltachat-tauri/package.nix
+++ b/pkgs/by-name/de/deltachat-tauri/package.nix
@@ -64,7 +64,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       gst_all_1.gst-plugins-base
       gst_all_1.gst-plugins-good
       gst_all_1.gst-plugins-bad
-      gst_all_1.gst-vaapi
       gst_all_1.gstreamer
       libayatana-appindicator
       openssl
diff --git a/pkgs/by-name/fl/flet-client-flutter/package.nix b/pkgs/by-name/fl/flet-client-flutter/package.nix
index 867b9d0f2e9c..7733ee43da04 100644
--- a/pkgs/by-name/fl/flet-client-flutter/package.nix
+++ b/pkgs/by-name/fl/flet-client-flutter/package.nix
@@ -51,7 +51,7 @@ flutter338.buildFlutterApplication rec {
     mpv-unwrapped
     gst_all_1.gst-libav
     gst_all_1.gst-plugins-base
-    gst_all_1.gst-vaapi
+    gst_all_1.gst-plugins-bad
     gst_all_1.gstreamer
     libunwind
     orc
diff --git a/pkgs/by-name/gn/gnome-network-displays/package.nix b/pkgs/by-name/gn/gnome-network-displays/package.nix
index 681954677367..57e2576d2b7d 100644
--- a/pkgs/by-name/gn/gnome-network-displays/package.nix
+++ b/pkgs/by-name/gn/gnome-network-displays/package.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-ugly
     gst_all_1.gst-rtsp-server
-    gst_all_1.gst-vaapi
     pipewire
     networkmanager
     json-glib
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 511e88086d0e..da2c473ae1bb 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -91,7 +91,6 @@ flutter.buildFlutterApplication {
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
-    gst_all_1.gst-vaapi
     gst_all_1.gstreamer
     libayatana-appindicator
     mpv-unwrapped
diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index db9009ebaedf..51336472ded0 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -45,17 +45,13 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform qt5.qtwayland) [
     qt5.qtwayland
   ]
-  ++ lib.optionals (pyqt5.multimediaEnabled) (
-    [
-      qt5.qtmultimedia.bin
-      gst_all_1.gst-libav
-      gst_all_1.gst-plugins-base
-      gst_all_1.gst-plugins-good
-    ]
-    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform gst_all_1.gst-vaapi) [
-      gst_all_1.gst-vaapi
-    ]
-  );
+  ++ lib.optionals (pyqt5.multimediaEnabled) [
+    qt5.qtmultimedia.bin
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+  ];
 
   pythonRelaxDeps = lib.optionals stdenv.hostPlatform.isDarwin [
     # Should be resolved in the next version
diff --git a/pkgs/by-name/pi/pipeline/package.nix b/pkgs/by-name/pi/pipeline/package.nix
index ffd0e38f62a7..32e6e5e887b6 100644
--- a/pkgs/by-name/pi/pipeline/package.nix
+++ b/pkgs/by-name/pi/pipeline/package.nix
@@ -74,7 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     gst_all_1.gst-plugins-good
     gst_all_1.gst-plugins-bad
     gst_all_1.gst-plugins-ugly
-    gst_all_1.gst-vaapi
     glib-networking # For GIO_EXTRA_MODULES. Fixes "TLS support is not available"
   ];
 
diff --git a/pkgs/by-name/py/pympress/package.nix b/pkgs/by-name/py/pympress/package.nix
index 288ea438fb5d..55a6b40b82cb 100644
--- a/pkgs/by-name/py/pympress/package.nix
+++ b/pkgs/by-name/py/pympress/package.nix
@@ -56,7 +56,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gst_all_1.gst-plugins-ugly
     (gst_all_1.gst-plugins-good.override { gtkSupport = true; })
     gst_all_1.gst-libav
-    gst_all_1.gst-vaapi
   ];
 
   doCheck = false; # there are no tests
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 6d9c26e42de9..bcd5776b7d21 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -159,7 +159,6 @@ effectiveBuildPythonApplication rec {
   ]
   ++ (with gst_all_1; [
     gst-libav
-    gst-vaapi
     gst-plugins-ugly
     gst-plugins-bad
     gst-plugins-base
diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index b41e8192aaa4..21712e04da55 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -37,8 +37,6 @@ lib.makeScope newScope (
 
     gst-editing-services = callPackage ./ges { };
 
-    gst-vaapi = callPackage ./vaapi { };
-
     icamerasrc-ipu6 = callPackage ./icamerasrc { };
     icamerasrc-ipu6ep = callPackage ./icamerasrc {
       ipu6-camera-hal = ipu6ep-camera-hal;
@@ -51,5 +49,6 @@ lib.makeScope newScope (
   }
   // lib.optionalAttrs config.allowAliases {
     gst-plugins-viperfx = throw "'gst_all_1.gst-plugins-viperfx' was removed as it is broken and not maintained upstream"; # Added 2024-12-16
+    gst-vaapi = throw "'gst_all_1.gst-vaapi' has been removed in GStreamer 1.28. Users are recommended to switch to gst-plugins-bad, however it is not an in-place upgrade."; # Added 2026-06-28
   }
 )
diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
deleted file mode 100644
index e5796cc6a9e8..000000000000
--- a/pkgs/development/libraries/gstreamer/vaapi/default.nix
+++ /dev/null
@@ -1,120 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  gst-plugins-base,
-  bzip2,
-  libva,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  libdrm,
-  udev,
-  libxv,
-  libxrandr,
-  libxext,
-  libx11,
-  libsm,
-  libice,
-  libxcb,
-  libGLU,
-  libGL,
-  gstreamer,
-  gst-plugins-bad,
-  nasm,
-  libvpx,
-  python3,
-  # Checks meson.is_cross_build(), so even canExecute isn't enough.
-  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
-  hotdoc,
-  directoryListingUpdater,
-  apple-sdk_gstreamer,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gstreamer-vaapi";
-  version = "1.26.11";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/gstreamer-vaapi/gstreamer-vaapi-${finalAttrs.version}.tar.xz";
-    hash = "sha256-8S+TAnPHodPg1/hblP+dE3nRYqzMky6Mo9OJk+0n/Kw=";
-  };
-
-  separateDebugInfo = true;
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    python3
-    bzip2
-    wayland-scanner
-  ]
-  ++ lib.optionals enableDocumentation [
-    hotdoc
-  ];
-
-  buildInputs = [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-bad
-    libva
-    wayland
-    wayland-protocols
-    libdrm
-    udev
-    libx11
-    libxcb
-    libxext
-    libxv
-    libxrandr
-    libsm
-    libice
-    nasm
-    libvpx
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    libGL
-    libGLU
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_gstreamer
-  ];
-
-  mesonFlags = [
-    "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
-    (lib.mesonEnable "doc" enableDocumentation)
-  ];
-
-  postPatch = ''
-    patchShebangs \
-      scripts/extract-release-date-from-doap-file.py
-  '';
-
-  preFixup = ''
-    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
-  '';
-
-  passthru = {
-    updateScript = directoryListingUpdater { odd-unstable = true; };
-  };
-
-  meta = {
-    description = "Set of VAAPI GStreamer Plug-ins";
-    homepage = "https://gstreamer.freedesktop.org";
-    license = lib.licenses.lgpl21Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ tmarkus ];
-  };
-})
diff --git a/pkgs/development/libraries/qt-6/default.nix b/pkgs/development/libraries/qt-6/default.nix
index b8a7afb5496c..6f1489005a12 100644
--- a/pkgs/development/libraries/qt-6/default.nix
+++ b/pkgs/development/libraries/qt-6/default.nix
@@ -89,7 +89,6 @@ let
           gst-plugins-base
           gst-plugins-good
           gst-libav
-          gst-vaapi
           ;
       };
       qtmqtt = callPackage ./modules/qtmqtt.nix { };
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
index 104bfb752531..50829d0b0ef7 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -14,7 +14,6 @@
   gst-plugins-base,
   gst-plugins-good,
   gst-libav,
-  gst-vaapi,
   ffmpeg,
   libva,
   libpulseaudio,
@@ -59,7 +58,6 @@ qtModule {
     gst-plugins-base
     gst-plugins-good
     gst-libav
-    gst-vaapi
   ];
 
   patches = lib.optionals stdenv.hostPlatform.isMinGW [
