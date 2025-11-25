From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] added more dependencies to fix mpv errors
Date: Tue, 25 Nov 2025 18:48:55 +0000
Message-ID: <465019.patch.ab3512692c08@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/ab3512692c080d648e7dd5dc3e7a15e29cc934be
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/package.nix | 90 +++++++++++++++++++++--------
 1 file changed, 65 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index cf7673ee4e6d..4983b626ca8c 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -7,7 +7,7 @@
   copyDesktopItems,
   makeDesktopItem,
   makeBinaryWrapper,
-  mpv,
+  mpv-unwrapped,
   sqlite,
   alsa-lib,
   libepoxy,
@@ -16,6 +16,31 @@
   libx11,
   libgbm,
   libdrm,
+  libass,
+  ffmpeg,
+  libplacebo,
+  libunwind,
+  shaderc,
+  vulkan-loader,
+  lcms,
+  libdovi,
+  libdvdnav,
+  libdvdread,
+  mujs,
+  libbluray,
+  lua,
+  rubberband,
+  libuchardet,
+  zimg,
+  openal,
+  pipewire,
+  libcaca,
+  libdisplay-info,
+  libxscrnsaver,
+  libxpresent,
+  nv-codec-headers-12,
+  libva,
+  libvdpau,
 }:
 let
   # MDK SDK required by fvp plugin
@@ -29,6 +54,43 @@ let
     url = "https://github.com/microsoft/mimalloc/archive/refs/tags/v2.1.2.tar.gz";
     hash = "sha256-Kxv/b3F/lyXHC/jXnkeG2hPeiicAWeS6C90mKue+Rus=";
   };
+
+  runtimeDependencies = [
+    mpv-unwrapped
+    sqlite
+    alsa-lib
+    libepoxy
+    libpulseaudio
+    libGL
+    libx11
+    libgbm
+    libdrm
+    libass
+    ffmpeg
+    libplacebo
+    libunwind
+    shaderc
+    vulkan-loader
+    lcms
+    libdovi
+    libdvdnav
+    libdvdread
+    mujs
+    libbluray
+    lua
+    rubberband
+    libuchardet
+    zimg
+    openal
+    pipewire
+    libcaca
+    libdisplay-info
+    libxscrnsaver
+    libxpresent
+    nv-codec-headers-12
+    libva
+    libvdpau
+  ];
 in
 flutter335.buildFlutterApplication {
   pname = "fladder";
@@ -48,17 +110,7 @@ flutter335.buildFlutterApplication {
     makeBinaryWrapper # Required for wrapProgram
   ];
 
-  buildInputs = [
-    mpv
-    sqlite
-    alsa-lib
-    libepoxy
-    libpulseaudio
-    libGL
-    libx11
-    libgbm
-    libdrm
-  ];
+  buildInputs = runtimeDependencies;
 
   # Git dependencies from pubspec.lock.json
   gitHashes =
@@ -162,19 +214,7 @@ flutter335.buildFlutterApplication {
   # Wrap the executable to find libraries loaded at runtime (dlopen)
   postFixup = ''
     wrapProgram $out/bin/Fladder \
-      --prefix LD_LIBRARY_PATH : ${
-        lib.makeLibraryPath [
-          libpulseaudio
-          libepoxy
-          alsa-lib
-          mpv
-          sqlite
-          libGL
-          libx11
-          libgbm
-          libdrm
-        ]
-      }
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeDependencies}
   '';
 
   desktopItems = [
