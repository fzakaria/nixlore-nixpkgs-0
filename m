From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] reduced package.nix after review
Date: Tue, 25 Nov 2025 18:48:59 +0000
Message-ID: <465019.patch.5d6151bf21ba@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/5d6151bf21baabbe73f5f07ece564bf623e86d61
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/package.nix | 179 ++--------------------------
 1 file changed, 13 insertions(+), 166 deletions(-)

diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index 4983b626ca8c..d6156c9d884c 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -3,103 +3,23 @@
   stdenv,
   flutter335,
   fetchFromGitHub,
-  fetchurl,
   copyDesktopItems,
   makeDesktopItem,
-  makeBinaryWrapper,
   mpv-unwrapped,
   sqlite,
   alsa-lib,
   libepoxy,
-  libpulseaudio,
-  libGL,
-  libx11,
-  libgbm,
-  libdrm,
-  libass,
-  ffmpeg,
-  libplacebo,
-  libunwind,
-  shaderc,
-  vulkan-loader,
-  lcms,
-  libdovi,
-  libdvdnav,
-  libdvdread,
-  mujs,
-  libbluray,
-  lua,
-  rubberband,
-  libuchardet,
-  zimg,
-  openal,
-  pipewire,
-  libcaca,
-  libdisplay-info,
-  libxscrnsaver,
-  libxpresent,
-  nv-codec-headers-12,
-  libva,
-  libvdpau,
+  callPackage,
 }:
-let
-  # MDK SDK required by fvp plugin
-  mdk-sdk = fetchurl {
-    url = "https://sourceforge.net/projects/mdk-sdk/files/nightly/mdk-sdk-linux-x64.tar.xz";
-    hash = "sha256-eFfcMNgjns89BS3LxJ0Ts1qnaQLn92hrKxkXeAsJ1Z4=";
-  };
-
-  # mimalloc required by media_kit_libs_linux
-  mimalloc = fetchurl {
-    url = "https://github.com/microsoft/mimalloc/archive/refs/tags/v2.1.2.tar.gz";
-    hash = "sha256-Kxv/b3F/lyXHC/jXnkeG2hPeiicAWeS6C90mKue+Rus=";
-  };
 
-  runtimeDependencies = [
-    mpv-unwrapped
-    sqlite
-    alsa-lib
-    libepoxy
-    libpulseaudio
-    libGL
-    libx11
-    libgbm
-    libdrm
-    libass
-    ffmpeg
-    libplacebo
-    libunwind
-    shaderc
-    vulkan-loader
-    lcms
-    libdovi
-    libdvdnav
-    libdvdread
-    mujs
-    libbluray
-    lua
-    rubberband
-    libuchardet
-    zimg
-    openal
-    pipewire
-    libcaca
-    libdisplay-info
-    libxscrnsaver
-    libxpresent
-    nv-codec-headers-12
-    libva
-    libvdpau
-  ];
-in
-flutter335.buildFlutterApplication {
+flutter335.buildFlutterApplication rec {
   pname = "fladder";
   version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "DonutWare";
     repo = "Fladder";
-    rev = "v0.8.0";
+    tag = "v${version}";
     hash = "sha256-Rpnf4fYsChbCsezBtmqQ8xkaj6HmfnDPvZLSZjPEPJ0=";
   };
 
@@ -107,12 +27,15 @@ flutter335.buildFlutterApplication {
 
   nativeBuildInputs = [
     copyDesktopItems
-    makeBinaryWrapper # Required for wrapProgram
   ];
 
-  buildInputs = runtimeDependencies;
+  buildInputs = [
+    mpv-unwrapped
+    sqlite
+    alsa-lib
+    libepoxy
+  ];
 
-  # Git dependencies from pubspec.lock.json
   gitHashes =
     let
       media_kit-hash = "sha256-Vw/XMFa4TBHS69fJcnCOKfEuTCuZ+Yqdz/WPMLIXQEk=";
@@ -129,80 +52,10 @@ flutter335.buildFlutterApplication {
     };
 
   customSourceBuilders = {
-    volume_controller =
-      { version, src, ... }:
-      stdenv.mkDerivation {
-        pname = "volume_controller";
-        inherit version src;
-        inherit (src) passthru;
-
-        postPatch = ''
-          substituteInPlace linux/CMakeLists.txt \
-            --replace-fail '# ALSA dependency for volume control' 'find_package(PkgConfig REQUIRED)' \
-            --replace-fail 'find_package(ALSA REQUIRED)' 'pkg_check_modules(ALSA REQUIRED alsa)'
-        '';
-
-        installPhase = ''
-          runHook preInstall
-
-          mkdir $out
-          cp -r ./* $out/
-
-          runHook postInstall
-        '';
-      };
-
     media_kit_libs_linux =
-      { version, src, ... }:
-      stdenv.mkDerivation {
-        pname = "media_kit_libs_linux";
-        inherit version src;
-        inherit (src) passthru;
-
-        # Patch CMakeLists.txt to use our pre-downloaded mimalloc instead of downloading it
-        postPatch = ''
-          # Replace the download_and_verify call with a copy command using sed
-          sed -i '/download_and_verify(/,/)/{
-            /download_and_verify(/c\  execute_process(COMMAND ''${CMAKE_COMMAND} -E copy ${mimalloc} ''${MIMALLOC_ARCHIVE})
-            /MIMALLOC_URL/d
-            /MIMALLOC_MD5/d
-            /MIMALLOC_ARCHIVE/d
-            /^  )$/d
-          }' libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
-        '';
-
-        installPhase = ''
-          runHook preInstall
-
-          mkdir $out
-          cp -r ./* $out/
-
-          runHook postInstall
-        '';
-      };
-
-    fvp =
-      { version, src, ... }:
-      stdenv.mkDerivation {
-        pname = "fvp";
-        inherit version src;
-        inherit (src) passthru;
-
-        postPatch = ''
-          # Pre-provision the MDK SDK by extracting it directly to avoid downloading during build
-          mkdir -p linux
-          tar -xf ${mdk-sdk} -C linux
-        '';
-
-        installPhase = ''
-          runHook preInstall
-
-          mkdir $out
-          cp -r ./* $out/
-
-          runHook postInstall
-        '';
-      };
+      callPackage
+        ../../../development/compilers/dart/package-source-builders/media_kit_libs_linux_donutware/default.nix
+        { };
   };
 
   postInstall = ''
@@ -211,12 +64,6 @@ flutter335.buildFlutterApplication {
       $out/share/icons/hicolor/scalable/apps/fladder.svg
   '';
 
-  # Wrap the executable to find libraries loaded at runtime (dlopen)
-  postFixup = ''
-    wrapProgram $out/bin/Fladder \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runtimeDependencies}
-  '';
-
   desktopItems = [
     (makeDesktopItem {
       name = "fladder";
@@ -237,7 +84,7 @@ flutter335.buildFlutterApplication {
     description = "Simple cross-platform Jellyfin client built with Flutter";
     homepage = "https://github.com/DonutWare/Fladder";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ vikingnope ];
     mainProgram = "fladder";
     platforms = lib.platforms.linux;
   };
