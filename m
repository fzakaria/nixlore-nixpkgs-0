From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qt6.qtwebengine: add pipewire and pciutils to the runtime path
Date: Sat, 03 Oct 2026 14:39:31 +0000
Message-ID: <569858.patch.69bc46cd283c@nixpkgs.nixlore.dev>
In-Reply-To: <569858@nixpkgs.nixlore.dev>
References: <569858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569858/commits/69bc46cd283c2a65310974e47e2ef8d84cff1177
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Chromium loads libpipewire-0.3.so.0 for portal screen capture and ANGLE
loads libpci.so.3 for GPU identification. Neither is linked normally,
so add their paths after shrink-rpath removes dlopen-only dependencies.

Drop the obsolete libpci and libudev substitutions, which no longer
match the bundled sources. The systemd argument was only used by that
substitution; libudev remains linked and on the engine's runtime path.
---
 .../qt-6/modules/qtwebengine/default.nix       | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 084c7a411b0e..4e1ac46e2482 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -53,7 +53,6 @@
   pulseaudio,
   libcap,
   pciutils,
-  systemd,
   pipewire,
   gn,
   ffmpeg,
@@ -154,13 +153,6 @@ qtModule {
     substituteInPlace src/3rdparty/chromium/third_party/angle/src/libANGLE/renderer/metal/metal_backend.gni \
       --replace-fail 'angle_has_build && !is_ios && target_os == host_os' "false"
   ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    sed -i -e '/lib_loader.*Load/s!"\(libudev\.so\)!"${lib.getLib systemd}/lib/\1!' \
-      src/3rdparty/chromium/device/udev_linux/udev?_loader.cc
-
-    sed -i -e '/libpci_loader.*Load/s!"\(libpci\.so\)!"${pciutils}/lib/\1!' \
-      src/3rdparty/chromium/gpu/config/gpu_info_collector_linux.cc
-  ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace cmake/QtToolchainHelpers.cmake \
       --replace-fail "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
@@ -297,6 +289,16 @@ qtModule {
   # Debug info is too big to link with LTO.
   separateDebugInfo = false;
 
+  # Add dlopen-only dependencies after shrink-rpath, which would remove them.
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    patchelf --add-rpath "${
+      lib.makeLibraryPath [
+        pipewire
+        pciutils
+      ]
+    }" "$out/lib/libQt6WebEngineCore.so"
+  '';
+
   meta = {
     description = "Web engine based on the Chromium web browser";
     platforms = [
