From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iio-oscilliscope: add darwin support
Date: Sun, 28 Jun 2026 22:40:47 +0000
Message-ID: <536472.patch.6ba89e3fc206@nixpkgs.nixlore.dev>
In-Reply-To: <536472@nixpkgs.nixlore.dev>
References: <536472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536472/commits/6ba89e3fc2066079ca60e0a393c171155a172ef4
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iio-oscilloscope/package.nix | 26 +++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ii/iio-oscilloscope/package.nix b/pkgs/by-name/ii/iio-oscilloscope/package.nix
index 73ddd48ad30e..b7629281cdc8 100644
--- a/pkgs/by-name/ii/iio-oscilloscope/package.nix
+++ b/pkgs/by-name/ii/iio-oscilloscope/package.nix
@@ -5,6 +5,7 @@
   cmake,
   pkg-config,
   wrapGAppsHook3,
+  desktopToDarwinBundle,
   libiio,
   glib,
   gtk3,
@@ -34,12 +35,21 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # error: 'idx' may be used uninitialized
     substituteInPlace plugins/lidar.c --replace-fail "int i, j, idx;" "int i, j, idx = 0;"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace oscmain.c --replace-fail '#include "osc.h"${"\n"}#include "backtrace.h"' '#include "backtrace.h"${"\n"}#include "osc.h"'
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '-D_GNU_SOURCE' '-D_DARWIN_C_SOURCE' \
+      --replace-fail '${"\${CMAKE_SYSTEM_NAME} MATCHES \"Linux\""}' 'TRUE'
   '';
 
   nativeBuildInputs = [
     cmake
     pkg-config
     wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
   ];
 
   buildInputs = [
@@ -59,6 +69,20 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_POLKIT_PREFIX=${placeholder "out"}"
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=unused-variable"
+  ];
+
+  preInstall = ''
+    sed -e 's/Exec=.*/Exec=osc/' \
+        -e 's/Icon=.*/Icon=osc/' \
+        -i adi-osc.desktop
+  '';
+
+  postInstall = ''
+    ln -s $out/share/osc/icons/osc.svg $out/share/icons/hicolor/scalable/apps/
+  '';
+
   meta = {
     description = "GTK+ based oscilloscope application for interfacing with various IIO devices";
     homepage = "https://wiki.analog.com/resources/tools-software/linux-software/iio_oscilloscope";
@@ -66,6 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     changelog = "https://github.com/analogdevicesinc/iio-oscilloscope/releases/tag/v${finalAttrs.version}-master";
     maintainers = with lib.maintainers; [ chuangzhu ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
