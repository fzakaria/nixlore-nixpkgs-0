From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/30] qtbase: enable MinGW cross
Date: Thu, 08 Jan 2026 16:07:01 +0000
Message-ID: <478115.patch.721d2e1d3b6e@nixpkgs.nixlore.dev>
In-Reply-To: <478115@nixpkgs.nixlore.dev>
References: <478115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478115/commits/721d2e1d3b6e524acba40f4ec2eb95ff4fa8c66b
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Platform deps:
- Make OpenGL/Vulkan deps conditional on platform availability
- Disable Wayland by default on Windows
- Enable sctp/journald only on Linux
- Gate Linux-only deps (libGL, vulkan-loader)
SQL drivers:
- Enable unixODBC on MinGW (ODBC plugin)
- Enable mariadb-connector-c on MinGW (MySQL plugin)
- Enable freetype on MinGW
- Allows pkgsCross.mingwW64.qt6.qtbase to evaluate and build
Refs: MSYS2 mingw-w64-qt6-base.
---
 .../libraries/qt-6/modules/qtbase/default.nix | 53 +++++++++++++------
 1 file changed, 37 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index eb0564226cbf..df2328135dc4 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -79,7 +79,7 @@
   gtk3,
   withLibinput ? false,
   libinput,
-  withWayland ? lib.meta.availableOn stdenv.hostPlatform wayland,
+  withWayland ? (!stdenv.hostPlatform.isWindows && lib.meta.availableOn stdenv.hostPlatform wayland),
   wayland,
   wayland-scanner,
   # options
@@ -100,12 +100,11 @@ stdenv.mkDerivation rec {
     openssl
     sqlite
     zlib
-    libGL
-    vulkan-headers
-    vulkan-loader
     # Text rendering
     harfbuzz
     icu
+    fontconfig
+    freetype
     # Image formats
     libjpeg
     libpng
@@ -115,11 +114,14 @@ stdenv.mkDerivation rec {
     md4c
     double-conversion
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [
-    libproxy
-    dbus
-    glib
-    # unixODBC drivers
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform libGL) libGL
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform vulkan-headers) vulkan-headers
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform vulkan-loader) vulkan-loader
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform libproxy) libproxy
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform dbus) dbus
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform glib) glib
+  # unixODBC drivers (not meaningful on Windows/MinGW)
+  ++ lib.optionals (!stdenv.hostPlatform.isWindows) [
     unixODBC
     unixODBCDrivers.psql
     unixODBCDrivers.sqlite
@@ -140,9 +142,6 @@ stdenv.mkDerivation rec {
     libgbm
     libdatrie
     udev
-    # Text rendering
-    fontconfig
-    freetype
     # X11 libs
     libX11
     libXcomposite
@@ -174,7 +173,9 @@ stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.hostPlatform.isDarwin (darwinVersionInputs ++ [ moltenvk ])
     ++ lib.optional withGtk3 gtk3
     ++ lib.optional withLibinput libinput
-    ++ lib.optional (libmysqlclient != null && !stdenv.hostPlatform.isMinGW) libmysqlclient
+    ++ lib.optional (
+      libmysqlclient != null && lib.meta.availableOn stdenv.hostPlatform libmysqlclient
+    ) libmysqlclient
     ++ lib.optional (libpq != null && lib.meta.availableOn stdenv.hostPlatform libpq) libpq;
 
   nativeBuildInputs = [
@@ -276,15 +277,35 @@ stdenv.mkDerivation rec {
     "-DQT_EMBED_TOOLCHAIN_COMPILER=OFF"
     "-DINSTALL_PLUGINSDIR=${qtPluginPrefix}"
     "-DINSTALL_QMLDIR=${qtQmlPrefix}"
-    "-DQT_FEATURE_libproxy=ON"
+    # MSYS2 enables this on MinGW; also required for reliable discovery of
+    # e.g. freetype/fontconfig on Windows targets.
+    "-DQT_FEATURE_pkg_config=ON"
+    "-DPKG_CONFIG_EXECUTABLE=${
+      if isCrossBuild then
+        "${pkgsBuildBuild.pkg-config}/bin/pkg-config"
+      else
+        "${pkg-config}/bin/pkg-config"
+    }"
+    "-DQT_FEATURE_jpeg=ON"
+    "-DQT_FEATURE_libproxy=${if lib.meta.availableOn stdenv.hostPlatform libproxy then "ON" else "OFF"}"
     "-DQT_FEATURE_system_sqlite=ON"
     "-DQT_FEATURE_openssl_linked=ON"
-    "-DQT_FEATURE_vulkan=ON"
+    "-DQT_FEATURE_vulkan=${
+      if
+        (
+          lib.meta.availableOn stdenv.hostPlatform vulkan-loader
+          && lib.meta.availableOn stdenv.hostPlatform vulkan-headers
+        )
+      then
+        "ON"
+      else
+        "OFF"
+    }"
     # don't leak OS version into the final output
     # https://bugreports.qt.io/browse/QTBUG-136060
     "-DCMAKE_SYSTEM_VERSION="
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     "-DQT_FEATURE_sctp=ON"
     "-DQT_FEATURE_journald=${if systemdSupport then "ON" else "OFF"}"
   ]
