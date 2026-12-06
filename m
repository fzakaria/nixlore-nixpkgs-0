From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] obs-studio-plugins: Modernise tree, add mistyttm to maintainers
Date: Sun, 06 Dec 2026 14:32:31 +0000
Message-ID: <598327.patch.e6988c7d22f8@nixpkgs.nixlore.dev>
In-Reply-To: <598327@nixpkgs.nixlore.dev>
References: <598327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598327/commits/e6988c7d22f85dd61d33202b1500aec1d02908d9
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../advanced-scene-switcher/package.nix       |  19 +++-
 .../obs-studio/plugins/distroav/package.nix   |  33 ++++--
 .../plugins/droidcam-obs/package.nix          |  18 +--
 .../obs-studio/plugins/input-overlay.nix      |  88 ---------------
 .../plugins/input-overlay/package.nix         |  97 +++++++++++++++++
 .../obs-studio/plugins/looking-glass-obs.nix  |  43 --------
 .../plugins/looking-glass-obs/package.nix     |  46 ++++++++
 .../obs-studio/plugins/obs-3d-effect.nix      |  38 -------
 .../plugins/obs-3d-effect/package.nix         |  44 ++++++++
 .../obs-studio/plugins/obs-advanced-masks.nix |  51 ---------
 .../plugins/obs-advanced-masks/package.nix    |  60 ++++++++++
 .../plugins/obs-aitum-multistream/package.nix |   5 +-
 .../obs-aitum-stream-suite/package.nix        |   6 +-
 .../plugins/obs-backgroundremoval/package.nix |  21 ++--
 .../plugins/obs-bilibili-stream.nix           |  59 ----------
 .../plugins/obs-bilibili-stream/package.nix   |  65 +++++++++++
 .../plugins/obs-browser-transition.nix        |  40 -------
 .../obs-browser-transition/package.nix        |  46 ++++++++
 .../obs-studio/plugins/obs-color-monitor.nix  |  39 -------
 .../plugins/obs-color-monitor/package.nix     |  48 ++++++++
 .../obs-studio/plugins/obs-command-source.nix |  37 -------
 .../plugins/obs-command-source/package.nix    |  43 ++++++++
 .../obs-studio/plugins/obs-composite-blur.nix |  39 -------
 .../plugins/obs-composite-blur/package.nix    |  45 ++++++++
 .../plugins/obs-dir-watch-media.nix           |  34 ------
 .../plugins/obs-dir-watch-media/package.nix   |  43 ++++++++
 ...nsaver-fix-obs_properties_add_button.patch |  55 ----------
 ...bs-dvd-screensaver-obs-33-image-file.patch |  94 ----------------
 .../plugins/obs-dvd-screensaver.nix           |  39 -------
 ...nsaver-fix-obs_properties_add_button.patch |  55 ++++++++++
 ...bs-dvd-screensaver-obs-33-image-file.patch |  94 ++++++++++++++++
 .../plugins/obs-dvd-screensaver/package.nix   |  46 ++++++++
 .../obs-studio/plugins/obs-freeze-filter.nix  |  44 --------
 .../plugins/obs-freeze-filter/package.nix     |  53 +++++++++
 .../plugins/obs-gradient-source.nix           |  38 -------
 .../plugins/obs-gradient-source/package.nix   |  44 ++++++++
 .../obs-studio/plugins/obs-gstreamer.nix      |  73 -------------
 .../plugins/obs-gstreamer/package.nix         |  81 ++++++++++++++
 .../plugins/obs-hyperion/package.nix          |  24 ++--
 .../plugins/obs-livesplit-one/package.nix     |  16 ++-
 .../video/obs-studio/plugins/obs-markdown.nix |  40 -------
 .../plugins/obs-markdown/package.nix          |  49 +++++++++
 .../plugins/obs-media-controls/package.nix    |  19 +++-
 .../plugins/obs-move-transition.nix           |  34 ------
 .../plugins/obs-move-transition/package.nix   |  43 ++++++++
 .../plugins/obs-multi-rtmp/package.nix        |  19 +++-
 .../obs-studio/plugins/obs-mute-filter.nix    |  30 -----
 .../plugins/obs-mute-filter/package.nix       |  39 +++++++
 .../video/obs-studio/plugins/obs-noise.nix    |  30 -----
 .../obs-studio/plugins/obs-noise/package.nix  |  39 +++++++
 .../plugins/obs-pipewire-audio-capture.nix    |  48 --------
 .../obs-pipewire-audio-capture/package.nix    |  55 ++++++++++
 .../plugins/obs-plugin-countdown.nix          |  46 --------
 .../plugins/obs-plugin-countdown/package.nix  |  52 +++++++++
 .../plugins/obs-recursion-effect.nix          |  43 --------
 .../plugins/obs-recursion-effect/package.nix  |  52 +++++++++
 .../obs-studio/plugins/obs-replay-source.nix  |  39 -------
 .../plugins/obs-replay-source/package.nix     |  46 ++++++++
 .../obs-studio/plugins/obs-retro-effects.nix  |  30 -----
 .../plugins/obs-retro-effects/package.nix     |  39 +++++++
 .../obs-studio/plugins/obs-rgb-levels.nix     |  30 -----
 .../plugins/obs-rgb-levels/package.nix        |  39 +++++++
 .../obs-studio/plugins/obs-scale-to-sound.nix |  35 ------
 .../plugins/obs-scale-to-sound/package.nix    |  44 ++++++++
 .../obs-studio/plugins/obs-shaderfilter.nix   |  47 --------
 .../plugins/obs-shaderfilter/package.nix      |  52 +++++++++
 .../obs-studio/plugins/obs-source-clone.nix   |  39 -------
 .../plugins/obs-source-clone/package.nix      |  45 ++++++++
 .../obs-studio/plugins/obs-source-record.nix  |  41 -------
 .../plugins/obs-source-record/package.nix     |  48 ++++++++
 .../plugins/obs-source-switcher.nix           |  37 -------
 .../plugins/obs-source-switcher/package.nix   |  45 ++++++++
 .../plugins/obs-stroke-glow-shadow.nix        |  34 ------
 .../obs-stroke-glow-shadow/package.nix        |  40 +++++++
 .../plugins/obs-teleport/package.nix          |  10 +-
 .../obs-studio/plugins/obs-text-pthread.nix   |  47 --------
 .../plugins/obs-text-pthread/package.nix      |  53 +++++++++
 .../plugins/obs-transition-table.nix          |  40 -------
 .../plugins/obs-transition-table/package.nix  |  49 +++++++++
 .../obs-studio/plugins/obs-tuna/package.nix   |  13 ++-
 .../obs-studio/plugins/obs-vaapi/package.nix  |  49 +++++----
 .../plugins/obs-vertical-canvas/package.nix   |   7 +-
 .../obs-studio/plugins/obs-vintage-filter.nix |  37 -------
 .../plugins/obs-vintage-filter/package.nix    |  43 ++++++++
 .../obs-studio/plugins/obs-vkcapture.nix      |  96 ----------------
 .../plugins/obs-vkcapture/package.nix         | 103 ++++++++++++++++++
 .../video/obs-studio/plugins/obs-vnc.nix      |  45 --------
 .../obs-studio/plugins/obs-vnc/package.nix    |  51 +++++++++
 .../plugins/obs-wayland-hotkeys/package.nix   |  12 +-
 .../obs-studio/plugins/obs-websocket.nix      |  47 --------
 .../plugins/obs-websocket/package.nix         |  50 +++++++++
 .../video/obs-studio/plugins/pixel-art.nix    |  30 -----
 .../obs-studio/plugins/pixel-art/package.nix  |  39 +++++++
 .../obs-studio/plugins/waveform/package.nix   |  25 +++--
 .../video/obs-studio/plugins/wlrobs.nix       |  42 -------
 .../obs-studio/plugins/wlrobs/package.nix     |  46 ++++++++
 96 files changed, 2265 insertions(+), 1900 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/input-overlay.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/input-overlay/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/looking-glass-obs.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/looking-glass-obs/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-3d-effect.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-3d-effect/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-advanced-masks/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-browser-transition/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-color-monitor/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-command-source.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-command-source/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-composite-blur/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver-fix-obs_properties_add_button.patch
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver-obs-33-image-file.patch
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/obs-dvd-screensaver-fix-obs_properties_add_button.patch
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/obs-dvd-screensaver-obs-33-image-file.patch
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-freeze-filter/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-gradient-source.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-gradient-source/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-gstreamer/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-markdown.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-markdown/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-move-transition/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-mute-filter/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-noise.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-noise/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-recursion-effect.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-recursion-effect/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-replay-source/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-retro-effects/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-rgb-levels/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-shaderfilter/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-source-clone.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-source-clone/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-source-record/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-source-switcher/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-text-pthread.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-text-pthread/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-vintage-filter/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-vkcapture/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-vnc.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-vnc/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-websocket.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-websocket/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/pixel-art.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/pixel-art/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/wlrobs.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/wlrobs/package.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
index d1816d41db83..a3b5f5d9bb86 100644
--- a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
@@ -31,18 +31,21 @@ let
   httplib-src = fetchFromGitHub {
     owner = "yhirose";
     repo = "cpp-httplib";
-    rev = "v0.13.3";
+    tag = "v0.13.3";
     hash = "sha256-ESaH0+n7ycpOKM+Mnv/UgT16UEx86eFMQDHB3RVmgBw=";
   };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "advanced-scene-switcher";
   version = "1.37.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "WarmUpTill";
     repo = "SceneSwitcher";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-7WEQOFTuaf9TgAzArQ226AZFfVexodn+wmOF7UwvBoU=";
   };
 
@@ -87,11 +90,15 @@ stdenv.mkDerivation rec {
   env.NIX_CFLAGS_COMPILE = "-Wno-error=stringop-overflow -Wno-error=deprecated-declarations";
 
   passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Automated scene switcher for OBS Studio";
     homepage = "https://github.com/WarmUpTill/SceneSwitcher";
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ patrickdag ];
+    maintainers = with lib.maintainers; [
+      patrickdag
+      mistyttm
+    ];
+    inherit (obs-studio.meta) platforms;
   };
-}
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/distroav/package.nix b/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
index cfb4392d63ce..b0d6f942303f 100644
--- a/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
@@ -7,12 +7,23 @@
   qt6,
   ndi,
   curl,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "distroav";
   version = "6.2.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "DistroAV";
+    repo = "DistroAV";
+    tag = finalAttrs.version;
+    hash = "sha256-5lPIF4KBXx9zdDm5Z+JLcvBtqHzzXUwWjRCTwdmRjtg=";
+  };
+
   nativeBuildInputs = [
     cmake
     qt6.qtbase
@@ -25,13 +36,6 @@ stdenv.mkDerivation rec {
     curl
   ];
 
-  src = fetchFromGitHub {
-    owner = "DistroAV";
-    repo = "DistroAV";
-    tag = version;
-    hash = "sha256-5lPIF4KBXx9zdDm5Z+JLcvBtqHzzXUwWjRCTwdmRjtg=";
-  };
-
   # Modify plugin-main.cpp file to fix ndi libs path
   patches = [ ./hardcode-ndi-path.patch ];
 
@@ -45,17 +49,22 @@ stdenv.mkDerivation rec {
     ln -s ${ndi}/include lib/ndi
   '';
 
-  cmakeFlags = [ "-DENABLE_QT=ON" ];
+  cmakeFlags = [ (lib.cmakeBool "ENABLE_QT" true) ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations";
 
   dontWrapQtApps = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Network A/V plugin for OBS Studio (formerly obs-ndi)";
     homepage = "https://github.com/DistroAV/DistroAV";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ globule655 ];
-    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      globule655
+      mistyttm
+    ];
+    inherit (obs-studio.meta) platforms;
   };
-}
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/package.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/package.nix
index e444787f857c..35232b55fbd9 100644
--- a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/package.nix
@@ -9,11 +9,15 @@
   libusbmuxd,
   libplist,
   pkg-config,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "droidcam-obs";
   version = "2.5.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "dev47apps";
     repo = "droidcam-obs-plugin";
@@ -41,11 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
   # Flag reference in regard to:
   # https://github.com/dev47apps/droidcam-obs-plugin/blob/master/linux/linux.mk
   makeFlags = [
-    "ALLOW_STATIC=no"
-    "JPEG_DIR=${lib.getDev libjpeg}"
-    "JPEG_LIB=${lib.getLib libjpeg}/lib"
-    "IMOBILEDEV_DIR=${lib.getDev libimobiledevice}"
-    "IMOBILEDEV_DIR=${lib.getLib libimobiledevice}"
     "LIBOBS_INCLUDES=${obs-studio}/include/obs"
     "FFMPEG_INCLUDES=${lib.getLib ffmpeg}"
     "LIBUSBMUXD=libusbmuxd-2.0"
@@ -63,13 +62,16 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  doCheck = false;
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "DroidCam OBS";
     homepage = "https://github.com/dev47apps/droidcam-obs-plugin";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ NotAShelf ];
-    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      NotAShelf
+      mistyttm
+    ];
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
deleted file mode 100644
index 13338b55b514..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  ninja,
-  kdePackages,
-  obs-studio,
-  qt6,
-  libxt,
-  libxtst,
-  libxi,
-  libxinerama,
-  libxext,
-  libxdmcp,
-  libxau,
-  libx11,
-  libxkbcommon,
-  libxkbfile,
-  sdl3,
-  libinput,
-  libxrandr,
-  udev,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-input-overlay";
-  version = "5.1.3";
-
-  src = fetchFromGitHub {
-    owner = "univrsal";
-    repo = "input-overlay";
-    tag = finalAttrs.version;
-    hash = "sha256-ilhb2bLC7844FDhOoTXJ4JF4RoAjrs2Cb8QPnwVUPV8=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    ninja
-    kdePackages.extra-cmake-modules
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    obs-studio
-    qt6.qtbase
-    sdl3
-    libx11
-    libxau
-    libxdmcp
-    libxtst
-    libxext
-    libxi
-    libxt
-    libxinerama
-    libxkbcommon
-    libxkbfile
-    libinput
-    libxrandr
-    udev
-    wayland
-    wayland-protocols
-  ];
-
-  cmakeFlags = lib.optionals stdenv.hostPlatform.isx86 [
-    "-DCMAKE_CXX_FLAGS=-msse4.1"
-  ];
-
-  postUnpack = ''
-    sed -i '/set(CMAKE_CXX_FLAGS "-march=native")/d' 'source/CMakeLists.txt'
-  '';
-
-  dontWrapQtApps = true;
-
-  meta = {
-    description = "Show keyboard, gamepad and mouse input on stream";
-    homepage = "https://github.com/univrsal/input-overlay";
-    maintainers = with lib.maintainers; [ glittershark ];
-    license = lib.licenses.gpl2;
-    inherit (obs-studio.meta) platforms;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/input-overlay/package.nix b/pkgs/applications/video/obs-studio/plugins/input-overlay/package.nix
new file mode 100644
index 000000000000..d20448621c42
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/input-overlay/package.nix
@@ -0,0 +1,97 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  ninja,
+  kdePackages,
+  obs-studio,
+  qt6,
+  libxt,
+  libxtst,
+  libxi,
+  libxinerama,
+  libxext,
+  libxdmcp,
+  libxau,
+  libx11,
+  libxkbcommon,
+  libxkbfile,
+  sdl3,
+  libinput,
+  libxrandr,
+  udev,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-input-overlay";
+  version = "5.1.3";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "univrsal";
+    repo = "input-overlay";
+    tag = finalAttrs.version;
+    hash = "sha256-ilhb2bLC7844FDhOoTXJ4JF4RoAjrs2Cb8QPnwVUPV8=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    ninja
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    kdePackages.extra-cmake-modules
+    obs-studio
+    qt6.qtbase
+    sdl3
+    libx11
+    libxau
+    libxdmcp
+    libxtst
+    libxext
+    libxi
+    libxt
+    libxinerama
+    libxkbcommon
+    libxkbfile
+    libinput
+    libxrandr
+    udev
+    wayland
+    wayland-protocols
+  ];
+
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isx86 [
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-msse4.1")
+  ];
+
+  postUnpack = ''
+    sed -i '/set(CMAKE_CXX_FLAGS "-march=native")/d' 'source/CMakeLists.txt'
+  '';
+
+  dontWrapQtApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Show keyboard, gamepad and mouse input on stream";
+    homepage = "https://github.com/univrsal/input-overlay";
+    maintainers = with lib.maintainers; [
+      glittershark
+      mistyttm
+    ];
+    license = lib.licenses.gpl2;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/looking-glass-obs.nix b/pkgs/applications/video/obs-studio/plugins/looking-glass-obs.nix
deleted file mode 100644
index 5c97daff325e..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/looking-glass-obs.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  libbfd,
-  SDL2,
-  libGL,
-  obs-studio,
-  looking-glass-client,
-}:
-
-stdenv.mkDerivation {
-  pname = "looking-glass-obs";
-  version = looking-glass-client.version;
-
-  src = looking-glass-client.src;
-
-  sourceRoot = "${looking-glass-client.src.name}/obs";
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    obs-studio
-    libbfd
-    SDL2
-    libGL
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-mavx";
-
-  installPhase = ''
-    mkdir -p $out/lib/obs-plugins/
-    mv liblooking-glass-obs.so $out/lib/obs-plugins/
-  '';
-
-  meta = {
-    description = "Plugin for OBS Studio for efficient capturing of looking-glass";
-    homepage = "https://looking-glass.io/docs/stable/obs/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ babbaj ];
-    # Hard coded x86_64 support
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/looking-glass-obs/package.nix b/pkgs/applications/video/obs-studio/plugins/looking-glass-obs/package.nix
new file mode 100644
index 000000000000..d082bfe18224
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/looking-glass-obs/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  libbfd,
+  SDL2,
+  libGL,
+  obs-studio,
+  looking-glass-client,
+}:
+
+stdenv.mkDerivation {
+  pname = "looking-glass-obs";
+  inherit (looking-glass-client) version;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  inherit (looking-glass-client) src;
+
+  sourceRoot = "${looking-glass-client.src.name}/obs";
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    obs-studio
+    libbfd
+    SDL2
+    libGL
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-mavx";
+
+  installPhase = ''
+    mkdir -p $out/lib/obs-plugins/
+    mv liblooking-glass-obs.so $out/lib/obs-plugins/
+  '';
+
+  meta = {
+    description = "Plugin for OBS Studio for efficient capturing of looking-glass";
+    homepage = "https://looking-glass.io/docs/stable/obs/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ babbaj ];
+    # Hard coded x86_64 support
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-3d-effect.nix b/pkgs/applications/video/obs-studio/plugins/obs-3d-effect.nix
deleted file mode 100644
index c089bf67db89..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-3d-effect.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-3d-effect";
-  version = "0.1.5";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-3d-effect";
-    rev = version;
-    hash = "sha256-HHYlZp37oU5sOIVVECiAdqMO/igEjgvTTwc5UaRlkF0=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  cmakeFlags = [
-    "-DBUILD_OUT_OF_TREE=On"
-  ];
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  meta = {
-    description = "Plugin for OBS Studio adding 3D effect filter";
-    homepage = "https://github.com/exeldro/obs-3d-effect";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-3d-effect/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-3d-effect/package.nix
new file mode 100644
index 000000000000..d8f66d60c5b5
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-3d-effect/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-3d-effect";
+  version = "0.1.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-3d-effect";
+    tag = finalAttrs.version;
+    hash = "sha256-HHYlZp37oU5sOIVVECiAdqMO/igEjgvTTwc5UaRlkF0=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio adding 3D effect filter";
+    homepage = "https://github.com/exeldro/obs-3d-effect";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix b/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix
deleted file mode 100644
index 15dc5983726f..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  obs-studio,
-  cmake,
-  curl,
-  nlohmann_json,
-  qt6,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-advanced-masks";
-  version = "1.6.1";
-
-  src = fetchFromGitHub {
-    owner = "FiniteSingularity";
-    repo = "obs-advanced-masks";
-    tag = "v${version}";
-    hash = "sha256-WlFLlVXrxCYVE4SxvwemjgMZXI8NGshl/sX7034qYK8=";
-  };
-
-  buildInputs = [
-    curl
-    obs-studio
-    qt6.qtbase
-    qt6.qtsvg
-  ];
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "ENABLE_FRONTEND_API" true)
-    (lib.cmakeBool "ENABLE_QT" true)
-    # Use our nlohmann_json instead of downloading it at configure time
-    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
-  ];
-
-  dontWrapQtApps = true;
-
-  meta = {
-    description = "Advanced Masking Plugin for OBS";
-    homepage = "https://github.com/FiniteSingularity/obs-advanced-masks";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ rytswd ];
-    mainProgram = "obs-advanced-masks";
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks/package.nix
new file mode 100644
index 000000000000..3eeef0c7d142
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-advanced-masks/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  obs-studio,
+  cmake,
+  curl,
+  nlohmann_json,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-advanced-masks";
+  version = "1.6.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "FiniteSingularity";
+    repo = "obs-advanced-masks";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WlFLlVXrxCYVE4SxvwemjgMZXI8NGshl/sX7034qYK8=";
+  };
+
+  buildInputs = [
+    curl
+    obs-studio
+    qt6.qtbase
+    qt6.qtsvg
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_FRONTEND_API" true)
+    (lib.cmakeBool "ENABLE_QT" true)
+    # Use our nlohmann_json instead of downloading it at configure time
+    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
+  ];
+
+  dontWrapQtApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Advanced Masking Plugin for OBS";
+    homepage = "https://github.com/FiniteSingularity/obs-advanced-masks";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      rytswd
+      mistyttm
+    ];
+    mainProgram = "obs-advanced-masks";
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
index 06308dc42e42..2a01b1e0aa4d 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream/package.nix
@@ -42,7 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Plugin to stream everywhere from a single instance of OBS";
     homepage = "https://github.com/Aitum/obs-aitum-multistream";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
     license = lib.licenses.gpl2Plus;
     inherit (obs-studio.meta) platforms;
   };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix
index 83d230d52494..35bbef983e11 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-aitum-stream-suite/package.nix
@@ -35,13 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
+    (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
 
-  postInstall = ''
-    rm -rf $out/data
-    rm -rf $out/obs-plugins
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
index 2a5f24005c7b..d416c0d61c74 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
@@ -10,16 +10,20 @@
   opencv,
   qt6,
   curl,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "obs-backgroundremoval";
   version = "1.4.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "occ-ai";
     repo = "obs-backgroundremoval";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-ND4owZCJvJmpuyYY5svGezVvid+Pi9hgU2W8EUv597s=";
   };
 
@@ -40,20 +44,23 @@ stdenv.mkDerivation rec {
   dontWrapQtApps = true;
 
   cmakeFlags = [
-    "-DUSE_SYSTEM_ONNXRUNTIME=ON"
-    "-DUSE_SYSTEM_OPENCV=ON"
-    "-DENABLE_FRONTEND_API=OFF"
-    "-DENABLE_QT=OFF"
+    (lib.cmakeBool "USE_SYSTEM_ONNXRUNTIME" true)
+    (lib.cmakeBool "USE_SYSTEM_OPENCV" true)
+    (lib.cmakeBool "ENABLE_FRONTEND_API" false)
+    (lib.cmakeBool "ENABLE_QT" false)
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "OBS plugin to replace the background in portrait images and video";
     homepage = "https://github.com/occ-ai/obs-backgroundremoval";
     maintainers = with lib.maintainers; [
       randomizedcoder
       zahrun
+      mistyttm
     ];
     license = lib.licenses.gpl3Plus;
     inherit (obs-studio.meta) platforms;
   };
-}
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
deleted file mode 100644
index ca53e2fd961b..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-  curl,
-  qt6,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-bilibili-stream";
-  version = "2.1.6";
-
-  src = fetchFromGitHub {
-    owner = "Zarosmm";
-    repo = "obs-bilibili-stream";
-    tag = finalAttrs.version;
-    hash = "sha256-WcoAqlBq45y3M4krx5hFeuNCxI88GsP287RBHmzEp5E=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [
-    obs-studio
-    curl
-    qt6.qtbase
-  ];
-
-  # https://github.com/Zarosmm/obs-bilibili-stream/blob/2.1.6/CMakePresets.json#L12-L15
-  cmakeFlags = [
-    (lib.cmakeBool "ENABLE_FRONTEND_API" true)
-    (lib.cmakeBool "ENABLE_QT" true)
-  ];
-
-  # The plugin ships a Qt dialog but OBS resolves the Qt libraries itself, so
-  # wrapping the plugin would be wrong.
-  dontWrapQtApps = true;
-
-  # Upstream's CMake installs the plugin twice: into lib/obs-plugins/ (the
-  # layout the OBS wrapper reads, via OBS_PLUGINS_PATH) and into
-  # obs-plugins/64bit/ (OBS's own default prefix). The second copy is unused
-  # here and only adds weight and confusion, so drop it.
-  postInstall = ''
-    rm -rf "$out/obs-plugins"
-  '';
-
-  meta = {
-    description = "Bilibili streaming plugin for OBS Studio";
-    homepage = "https://github.com/Zarosmm/obs-bilibili-stream";
-    changelog = "https://github.com/Zarosmm/obs-bilibili-stream/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
-    maintainers = with lib.maintainers; [ kitsunori ];
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream/package.nix
new file mode 100644
index 000000000000..0bc62e19d8a8
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  curl,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-bilibili-stream";
+  version = "2.1.6";
+
+  src = fetchFromGitHub {
+    owner = "Zarosmm";
+    repo = "obs-bilibili-stream";
+    tag = finalAttrs.version;
+    hash = "sha256-WcoAqlBq45y3M4krx5hFeuNCxI88GsP287RBHmzEp5E=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    obs-studio
+    curl
+    qt6.qtbase
+  ];
+
+  # https://github.com/Zarosmm/obs-bilibili-stream/blob/2.1.6/CMakePresets.json#L12-L15
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_FRONTEND_API" true)
+    (lib.cmakeBool "ENABLE_QT" true)
+  ];
+
+  # The plugin ships a Qt dialog but OBS resolves the Qt libraries itself, so
+  # wrapping the plugin would be wrong.
+  dontWrapQtApps = true;
+
+  # Upstream's CMake installs the plugin twice: into lib/obs-plugins/ (the
+  # layout the OBS wrapper reads, via OBS_PLUGINS_PATH) and into
+  # obs-plugins/64bit/ (OBS's own default prefix). The second copy is unused
+  # here and only adds weight and confusion, so drop it.
+  postInstall = ''
+    rm -rf "$out/obs-plugins"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Bilibili streaming plugin for OBS Studio";
+    homepage = "https://github.com/Zarosmm/obs-bilibili-stream";
+    changelog = "https://github.com/Zarosmm/obs-bilibili-stream/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+    maintainers = with lib.maintainers; [
+      kitsunori
+      mistyttm
+    ];
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix
deleted file mode 100644
index 93f2c245a703..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  nix-update-script,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-browser-transition";
-  version = "0.1.3";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-browser-transition";
-    tag = finalAttrs.version;
-    hash = "sha256-m5UDqnqipkybXAZqS7c2Sj/mJKrDBkXElyc0I+c1BmE=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  # obs_source_set_monitoring_type is deprecated since OBS 33
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Plugin for OBS Studio to show a browser source during scene transition";
-    homepage = "https://github.com/exeldro/obs-browser-transition";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-browser-transition/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-browser-transition/package.nix
new file mode 100644
index 000000000000..7f2aba492e22
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-browser-transition/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  obs-studio,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-browser-transition";
+  version = "0.1.3";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-browser-transition";
+    tag = finalAttrs.version;
+    hash = "sha256-m5UDqnqipkybXAZqS7c2Sj/mJKrDBkXElyc0I+c1BmE=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  # obs_source_set_monitoring_type is deprecated since OBS 33
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio to show a browser source during scene transition";
+    homepage = "https://github.com/exeldro/obs-browser-transition";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
deleted file mode 100644
index d7463a0b2d09..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-  qt6,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-color-monitor";
-  version = "0.10.0";
-
-  src = fetchFromGitHub {
-    owner = "norihiro";
-    repo = "obs-color-monitor";
-    tag = finalAttrs.version;
-    fetchSubmodules = true;
-    hash = "sha256-QXhFYZLo5TFReI6xsOwB0Ty+Jf9KaefWcCnjMiHJyno=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    obs-studio
-    qt6.qtbase
-  ];
-
-  cmakeFlags = [ (lib.cmakeFeature "QT_VERSION" "6") ];
-
-  dontWrapQtApps = true;
-
-  meta = {
-    description = "Color Monitor plugin for OBS Studio";
-    homepage = "https://github.com/norihiro/obs-color-monitor";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ hlad ];
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor/package.nix
new file mode 100644
index 000000000000..d91ebf004041
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor/package.nix
@@ -0,0 +1,48 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-color-monitor";
+  version = "0.10.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "norihiro";
+    repo = "obs-color-monitor";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-QXhFYZLo5TFReI6xsOwB0Ty+Jf9KaefWcCnjMiHJyno=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+  ];
+
+  cmakeFlags = [ (lib.cmakeFeature "QT_VERSION" "6") ];
+
+  dontWrapQtApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Color Monitor plugin for OBS Studio";
+    homepage = "https://github.com/norihiro/obs-color-monitor";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      hlad
+      mistyttm
+    ];
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-command-source.nix b/pkgs/applications/video/obs-studio/plugins/obs-command-source.nix
deleted file mode 100644
index d1ac05869e89..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-command-source.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-command-source";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner = "norihiro";
-    repo = "obs-command-source";
-    rev = version;
-    hash = "sha256-z5TKVA0WI/pqfca1VCXfDvYHxDG2EoD6PFCV7pSXe7c=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  postInstall = ''
-    mkdir $out/lib $out/share
-    mv $out/obs-plugins/64bit $out/lib/obs-plugins
-    rm -rf $out/obs-plugins
-    mv $out/data $out/share/obs
-  '';
-
-  meta = {
-    description = "OBS Studio plugin that provides a dummy source to execute arbitrary commands when a scene is switched";
-    homepage = "https://github.com/norihiro/command-source";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-command-source/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-command-source/package.nix
new file mode 100644
index 000000000000..25e6310ac6a2
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-command-source/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-command-source";
+  version = "0.5.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "norihiro";
+    repo = "obs-command-source";
+    tag = finalAttrs.version;
+    hash = "sha256-z5TKVA0WI/pqfca1VCXfDvYHxDG2EoD6PFCV7pSXe7c=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OBS Studio plugin that provides a dummy source to execute arbitrary commands when a scene is switched";
+    homepage = "https://github.com/norihiro/command-source";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix b/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix
deleted file mode 100644
index 7811feaba857..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  obs-studio,
-  cmake,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-composite-blur";
-  version = "1.6.1";
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchFromGitHub {
-    owner = "FiniteSingularity";
-    repo = "obs-composite-blur";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-HV3oEVpEwQqbx7xyExJEY14hgqnWjwQvg4Zy11RNFF0=";
-  };
-
-  buildInputs = [
-    obs-studio
-  ];
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  meta = {
-    description = "Comprehensive blur plugin for OBS that provides several different blur algorithms, and proper compositing";
-    homepage = "https://github.com/FiniteSingularity/obs-composite-blur";
-    changelog = "https://github.com/FiniteSingularity/obs-composite-blur/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-composite-blur/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-composite-blur/package.nix
new file mode 100644
index 000000000000..f7dae4de98c4
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-composite-blur/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  obs-studio,
+  cmake,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-composite-blur";
+  version = "1.6.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "FiniteSingularity";
+    repo = "obs-composite-blur";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HV3oEVpEwQqbx7xyExJEY14hgqnWjwQvg4Zy11RNFF0=";
+  };
+
+  buildInputs = [
+    obs-studio
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Comprehensive blur plugin for OBS that provides several different blur algorithms, and proper compositing";
+    homepage = "https://github.com/FiniteSingularity/obs-composite-blur";
+    changelog = "https://github.com/FiniteSingularity/obs-composite-blur/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      mistyttm
+    ];
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media.nix b/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media.nix
deleted file mode 100644
index 2dbcb02afa63..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-dir-watch-media";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-dir-watch-media";
-    rev = version;
-    hash = "sha256-zvg8Bu5wlcQe91ggteEj7G9Kx+mY1R6EN64T13vp7pc=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  meta = {
-    description = "Plugin for OBS Studio adding a filter that can watch a directory for media files";
-    homepage = "https://github.com/exeldro/obs-dir-watch-media";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media/package.nix
new file mode 100644
index 000000000000..7aa6b06ce627
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-dir-watch-media/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-dir-watch-media";
+  version = "0.7.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-dir-watch-media";
+    tag = finalAttrs.version;
+    hash = "sha256-zvg8Bu5wlcQe91ggteEj7G9Kx+mY1R6EN64T13vp7pc=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio adding a filter that can watch a directory for media files";
+    homepage = "https://github.com/exeldro/obs-dir-watch-media";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver-fix-obs_properties_add_button.patch b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver-fix-obs_properties_add_button.patch
deleted file mode 100644
index 6f686312cdd8..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver-fix-obs_properties_add_button.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-From a5cf0666d4c2403381370de563fbd54362757eea Mon Sep 17 00:00:00 2001
-From: kira <67888720+koffydrop@users.noreply.github.com>
-Date: Wed, 23 Sep 2026 12:15:12 -0300
-Subject: [PATCH] fix: replace deprecated obs_properties_add_button
-
-https://docs.obsproject.com/reference-properties#c.obs_properties_add_button
----
- CMakeLists.txt    | 8 ++++++++
- src/plugin-main.c | 5 +++++
- 2 files changed, 13 insertions(+)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index d2db12c..1c7abf3 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1,6 +1,7 @@
- cmake_minimum_required(VERSION 3.28...3.30)
- 
- include("${CMAKE_CURRENT_SOURCE_DIR}/cmake/common/bootstrap.cmake" NO_POLICY_SCOPE)
-+include(CheckSymbolExists)
- 
- project(${_name} VERSION ${_version})
- 
-@@ -15,6 +16,13 @@ add_library(${CMAKE_PROJECT_NAME} MODULE)
- 
- find_package(libobs REQUIRED)
- target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE OBS::libobs)
-+set(CMAKE_REQUIRED_LIBRARIES OBS::libobs)
-+
-+unset(OBS_PROPERTIES_ADD_BUTTON2 CACHE)
-+check_symbol_exists(obs_properties_add_button2 "obs-properties.h" OBS_PROPERTIES_ADD_BUTTON2)
-+if(OBS_PROPERTIES_ADD_BUTTON2)
-+  target_compile_definitions("${CMAKE_PROJECT_NAME}" PRIVATE OBS_PROPERTIES_ADD_BUTTON2=1)
-+endif()
- 
- if(ENABLE_FRONTEND_API)
-   find_package(obs-frontend-api REQUIRED)
-diff --git a/src/plugin-main.c b/src/plugin-main.c
-index 233a98b..b78c24b 100644
---- a/src/plugin-main.c
-+++ b/src/plugin-main.c
-@@ -414,8 +414,13 @@ static obs_properties_t *dvd_source_properties(void *data)
- 							0.10f, 1000.f, 0.25);
- 			obs_properties_add_float_slider(props, S_SCALE, T_SCALE,
- 							0.10f, 10.f, 0.25);
-+#ifdef OBS_PROPERTIES_ADD_BUTTON2
-+			obs_properties_add_button2(props, S_RESET, T_RESET,
-+						  reset_logo_position, data);
-+#else
- 			obs_properties_add_button(props, S_RESET, T_RESET,
- 						  reset_logo_position);
-+#endif
- 			obs_property_set_modified_callback(
- 				obs_properties_get(props, "file"),
- 				image_path_changed);
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver-obs-33-image-file.patch b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver-obs-33-image-file.patch
deleted file mode 100644
index 722a851aaea9..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver-obs-33-image-file.patch
+++ /dev/null
@@ -1,94 +0,0 @@
-From d830ac567be68623c5363be5da8a7ac570ac6c64 Mon Sep 17 00:00:00 2001
-From: Rafael Ieda <git@ieda.me>
-Date: Sun, 22 Nov 2026 09:57:26 -0300
-Subject: [PATCH] fix: support the OBS 33 image file API
-
-Assisted-by: Claude Code (claude-opus-5-5)
----
- src/plugin-main.c | 43 ++++++++++++++++++++++++++-----------------
- 1 file changed, 26 insertions(+), 17 deletions(-)
-
-diff --git a/src/plugin-main.c b/src/plugin-main.c
-index 233a98b..bb9c057 100644
---- a/src/plugin-main.c
-+++ b/src/plugin-main.c
-@@ -22,6 +22,14 @@ with this program. If not, see <https://www.gnu.org/licenses/>
- #include <graphics/image-file.h>
- #include "plugin-support.h"
- 
-+/* OBS 33 replaced gs_image_file with gs_image_file_ex */
-+#if LIBOBS_API_MAJOR_VER < 33
-+#define gs_image_file_ex_t gs_image_file_t
-+#define gs_image_file_ex_init(image, file, alpha_mode) gs_image_file_init(image, file)
-+#define gs_image_file_ex_init_texture gs_image_file_init_texture
-+#define gs_image_file_ex_free gs_image_file_free
-+#endif
-+
- #define FILTER_NAME "dvd-filter"
- #define SOURCE_NAME "dvd-image"
- #define DVD_SOURCE_ID "obs_dvd_screensaver"
-@@ -129,6 +137,19 @@ static bool add_source(struct dvd_source *context, const char *id)
- 	return result;
- }
- 
-+static void get_image_size(const char *file, uint32_t *cx, uint32_t *cy)
-+{
-+	gs_image_file_ex_t temp;
-+	gs_image_file_ex_init(&temp, file, GS_IMAGE_ALPHA_STRAIGHT);
-+
-+	obs_enter_graphics();
-+	gs_image_file_ex_init_texture(&temp);
-+	*cx = temp.cx;
-+	*cy = temp.cy;
-+	gs_image_file_ex_free(&temp);
-+	obs_leave_graphics();
-+}
-+
- static void dvd_source_update(void *data, obs_data_t *settings)
- {
- 	struct dvd_source *context = data;
-@@ -147,19 +168,15 @@ static void dvd_source_update(void *data, obs_data_t *settings)
- 	/* Since obs_source_getwidth reports old values, we
- 	 * get the image size here every time a new file is loaded
- 	 */
--	gs_image_file_t temp;
- 	const char *file = obs_data_get_string(settings, "file");
- 	const char *id = obs_data_get_string(settings, S_SOURCE_ID);
- 	context->use_image = strcmp(id, S_SOURCE_IMAGE) == 0;
- 
- 	if (file && strlen(file) > 0) {
--		gs_image_file_init(&temp, file);
--		obs_enter_graphics();
--		gs_image_file_init_texture(&temp);
--		context->img_cx = (uint32_t)(temp.cx * context->scale);
--		context->img_cy = (uint32_t)(temp.cy * context->scale);
--		gs_image_file_free(&temp);
--		obs_leave_graphics();
-+		uint32_t cx, cy;
-+		get_image_size(file, &cx, &cy);
-+		context->img_cx = (uint32_t)(cx * context->scale);
-+		context->img_cy = (uint32_t)(cy * context->scale);
- 	} else {
- 		context->img_cx =
- 			(uint32_t)(obs_source_get_width(context->logo_source) *
-@@ -313,16 +330,8 @@ bool image_path_changed(obs_properties_t *props, obs_property_t *p,
- 	/* Since obs_source_getwidth reports old values, we
- 	 * get the image size here every time a new file is loaded
- 	 */
--	gs_image_file_t temp;
- 	const char *file = obs_data_get_string(data, "file");
--	gs_image_file_init(&temp, file);
--
--	obs_enter_graphics();
--	gs_image_file_init_texture(&temp);
--	cx = temp.cx;
--	cy = temp.cy;
--	gs_image_file_free(&temp);
--	obs_leave_graphics();
-+	get_image_size(file, &cx, &cy);
- 
- 	obs_property_int_set_limits(obs_properties_get(props, S_SOURCE_CX),
- 				    cx + 4, 0xffff, 1);
--- 
-2.56.0
-
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix
deleted file mode 100644
index 4de96ba35b7c..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchpatch,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-dvd-screensaver";
-  version = "0.1.0";
-
-  src = fetchFromGitHub {
-    owner = "wimpysworld";
-    repo = "obs-dvd-screensaver";
-    tag = finalAttrs.version;
-    hash = "sha256-eUfy3m0r/sLrGLbp3en1ofcVVWZ+t2rZ4knjwfrorhw=";
-  };
-  strictDeps = true;
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  patches = [
-    # With fix from user: https://github.com/wimpysworld/obs-dvd-screensaver/pull/6
-    ./obs-dvd-screensaver-fix-obs_properties_add_button.patch
-    # Fix build with OBS 33
-    # https://github.com/wimpysworld/obs-dvd-screensaver/pull/8
-    ./obs-dvd-screensaver-obs-33-image-file.patch
-  ];
-
-  meta = {
-    description = "DVD screen saver for OBS Studio";
-    homepage = "https://github.com/wimpysworld/obs-dvd-screensaver";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/obs-dvd-screensaver-fix-obs_properties_add_button.patch b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/obs-dvd-screensaver-fix-obs_properties_add_button.patch
new file mode 100644
index 000000000000..6f686312cdd8
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/obs-dvd-screensaver-fix-obs_properties_add_button.patch
@@ -0,0 +1,55 @@
+From a5cf0666d4c2403381370de563fbd54362757eea Mon Sep 17 00:00:00 2001
+From: kira <67888720+koffydrop@users.noreply.github.com>
+Date: Wed, 23 Sep 2026 12:15:12 -0300
+Subject: [PATCH] fix: replace deprecated obs_properties_add_button
+
+https://docs.obsproject.com/reference-properties#c.obs_properties_add_button
+---
+ CMakeLists.txt    | 8 ++++++++
+ src/plugin-main.c | 5 +++++
+ 2 files changed, 13 insertions(+)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index d2db12c..1c7abf3 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,6 +1,7 @@
+ cmake_minimum_required(VERSION 3.28...3.30)
+ 
+ include("${CMAKE_CURRENT_SOURCE_DIR}/cmake/common/bootstrap.cmake" NO_POLICY_SCOPE)
++include(CheckSymbolExists)
+ 
+ project(${_name} VERSION ${_version})
+ 
+@@ -15,6 +16,13 @@ add_library(${CMAKE_PROJECT_NAME} MODULE)
+ 
+ find_package(libobs REQUIRED)
+ target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE OBS::libobs)
++set(CMAKE_REQUIRED_LIBRARIES OBS::libobs)
++
++unset(OBS_PROPERTIES_ADD_BUTTON2 CACHE)
++check_symbol_exists(obs_properties_add_button2 "obs-properties.h" OBS_PROPERTIES_ADD_BUTTON2)
++if(OBS_PROPERTIES_ADD_BUTTON2)
++  target_compile_definitions("${CMAKE_PROJECT_NAME}" PRIVATE OBS_PROPERTIES_ADD_BUTTON2=1)
++endif()
+ 
+ if(ENABLE_FRONTEND_API)
+   find_package(obs-frontend-api REQUIRED)
+diff --git a/src/plugin-main.c b/src/plugin-main.c
+index 233a98b..b78c24b 100644
+--- a/src/plugin-main.c
++++ b/src/plugin-main.c
+@@ -414,8 +414,13 @@ static obs_properties_t *dvd_source_properties(void *data)
+ 							0.10f, 1000.f, 0.25);
+ 			obs_properties_add_float_slider(props, S_SCALE, T_SCALE,
+ 							0.10f, 10.f, 0.25);
++#ifdef OBS_PROPERTIES_ADD_BUTTON2
++			obs_properties_add_button2(props, S_RESET, T_RESET,
++						  reset_logo_position, data);
++#else
+ 			obs_properties_add_button(props, S_RESET, T_RESET,
+ 						  reset_logo_position);
++#endif
+ 			obs_property_set_modified_callback(
+ 				obs_properties_get(props, "file"),
+ 				image_path_changed);
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/obs-dvd-screensaver-obs-33-image-file.patch b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/obs-dvd-screensaver-obs-33-image-file.patch
new file mode 100644
index 000000000000..722a851aaea9
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/obs-dvd-screensaver-obs-33-image-file.patch
@@ -0,0 +1,94 @@
+From d830ac567be68623c5363be5da8a7ac570ac6c64 Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Sun, 22 Nov 2026 09:57:26 -0300
+Subject: [PATCH] fix: support the OBS 33 image file API
+
+Assisted-by: Claude Code (claude-opus-5-5)
+---
+ src/plugin-main.c | 43 ++++++++++++++++++++++++++-----------------
+ 1 file changed, 26 insertions(+), 17 deletions(-)
+
+diff --git a/src/plugin-main.c b/src/plugin-main.c
+index 233a98b..bb9c057 100644
+--- a/src/plugin-main.c
++++ b/src/plugin-main.c
+@@ -22,6 +22,14 @@ with this program. If not, see <https://www.gnu.org/licenses/>
+ #include <graphics/image-file.h>
+ #include "plugin-support.h"
+ 
++/* OBS 33 replaced gs_image_file with gs_image_file_ex */
++#if LIBOBS_API_MAJOR_VER < 33
++#define gs_image_file_ex_t gs_image_file_t
++#define gs_image_file_ex_init(image, file, alpha_mode) gs_image_file_init(image, file)
++#define gs_image_file_ex_init_texture gs_image_file_init_texture
++#define gs_image_file_ex_free gs_image_file_free
++#endif
++
+ #define FILTER_NAME "dvd-filter"
+ #define SOURCE_NAME "dvd-image"
+ #define DVD_SOURCE_ID "obs_dvd_screensaver"
+@@ -129,6 +137,19 @@ static bool add_source(struct dvd_source *context, const char *id)
+ 	return result;
+ }
+ 
++static void get_image_size(const char *file, uint32_t *cx, uint32_t *cy)
++{
++	gs_image_file_ex_t temp;
++	gs_image_file_ex_init(&temp, file, GS_IMAGE_ALPHA_STRAIGHT);
++
++	obs_enter_graphics();
++	gs_image_file_ex_init_texture(&temp);
++	*cx = temp.cx;
++	*cy = temp.cy;
++	gs_image_file_ex_free(&temp);
++	obs_leave_graphics();
++}
++
+ static void dvd_source_update(void *data, obs_data_t *settings)
+ {
+ 	struct dvd_source *context = data;
+@@ -147,19 +168,15 @@ static void dvd_source_update(void *data, obs_data_t *settings)
+ 	/* Since obs_source_getwidth reports old values, we
+ 	 * get the image size here every time a new file is loaded
+ 	 */
+-	gs_image_file_t temp;
+ 	const char *file = obs_data_get_string(settings, "file");
+ 	const char *id = obs_data_get_string(settings, S_SOURCE_ID);
+ 	context->use_image = strcmp(id, S_SOURCE_IMAGE) == 0;
+ 
+ 	if (file && strlen(file) > 0) {
+-		gs_image_file_init(&temp, file);
+-		obs_enter_graphics();
+-		gs_image_file_init_texture(&temp);
+-		context->img_cx = (uint32_t)(temp.cx * context->scale);
+-		context->img_cy = (uint32_t)(temp.cy * context->scale);
+-		gs_image_file_free(&temp);
+-		obs_leave_graphics();
++		uint32_t cx, cy;
++		get_image_size(file, &cx, &cy);
++		context->img_cx = (uint32_t)(cx * context->scale);
++		context->img_cy = (uint32_t)(cy * context->scale);
+ 	} else {
+ 		context->img_cx =
+ 			(uint32_t)(obs_source_get_width(context->logo_source) *
+@@ -313,16 +330,8 @@ bool image_path_changed(obs_properties_t *props, obs_property_t *p,
+ 	/* Since obs_source_getwidth reports old values, we
+ 	 * get the image size here every time a new file is loaded
+ 	 */
+-	gs_image_file_t temp;
+ 	const char *file = obs_data_get_string(data, "file");
+-	gs_image_file_init(&temp, file);
+-
+-	obs_enter_graphics();
+-	gs_image_file_init_texture(&temp);
+-	cx = temp.cx;
+-	cy = temp.cy;
+-	gs_image_file_free(&temp);
+-	obs_leave_graphics();
++	get_image_size(file, &cx, &cy);
+ 
+ 	obs_property_int_set_limits(obs_properties_get(props, S_SOURCE_CX),
+ 				    cx + 4, 0xffff, 1);
+-- 
+2.56.0
+
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/package.nix
new file mode 100644
index 000000000000..477de706e4f5
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-dvd-screensaver";
+  version = "0.1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "wimpysworld";
+    repo = "obs-dvd-screensaver";
+    tag = finalAttrs.version;
+    hash = "sha256-eUfy3m0r/sLrGLbp3en1ofcVVWZ+t2rZ4knjwfrorhw=";
+  };
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  patches = [
+    # With fix from user: https://github.com/wimpysworld/obs-dvd-screensaver/pull/6
+    ./obs-dvd-screensaver-fix-obs_properties_add_button.patch
+    # Fix build with OBS 33
+    # https://github.com/wimpysworld/obs-dvd-screensaver/pull/8
+    ./obs-dvd-screensaver-obs-33-image-file.patch
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "DVD screen saver for OBS Studio";
+    homepage = "https://github.com/wimpysworld/obs-dvd-screensaver";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
deleted file mode 100644
index 1986b9154af3..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-  qt6,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-freeze-filter";
-  version = "0.3.5";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-freeze-filter";
-    rev = finalAttrs.version;
-    hash = "sha256-1x2r3Hdvx3y8reTWNUOgMqnOPaaUB75ibL6RuwEubQQ=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    obs-studio
-    qt6.qtbase
-  ];
-
-  postInstall = ''
-    rm -rf "$out/share"
-    mkdir -p "$out/share/obs"
-    mv "$out/data/obs-plugins" "$out/share/obs"
-    rm -rf "$out/obs-plugins" "$out/data"
-  '';
-
-  dontWrapQtApps = true;
-
-  meta = {
-    description = "Plugin for OBS Studio to freeze a source using a filter";
-    homepage = "https://github.com/exeldro/obs-freeze-filter";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ pschmitt ];
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter/package.nix
new file mode 100644
index 000000000000..bff691b9878c
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter/package.nix
@@ -0,0 +1,53 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-freeze-filter";
+  version = "0.3.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-freeze-filter";
+    tag = finalAttrs.version;
+    hash = "sha256-1x2r3Hdvx3y8reTWNUOgMqnOPaaUB75ibL6RuwEubQQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+  ];
+
+  postInstall = ''
+    rm -rf "$out/share"
+    mkdir -p "$out/share/obs"
+    mv "$out/data/obs-plugins" "$out/share/obs"
+    rm -rf "$out/obs-plugins" "$out/data"
+  '';
+
+  dontWrapQtApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio to freeze a source using a filter";
+    homepage = "https://github.com/exeldro/obs-freeze-filter";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      pschmitt
+      mistyttm
+    ];
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-gradient-source.nix b/pkgs/applications/video/obs-studio/plugins/obs-gradient-source.nix
deleted file mode 100644
index 2f744750d4a7..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-gradient-source.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-gradient-source";
-  version = "0.3.3";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-gradient-source";
-    rev = version;
-    hash = "sha256-Y9PTvaZr7ANwHhqgWsNIikRQLdKO8sA4OXI+mKyUnaM=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  cmakeFlags = [
-    "-DBUILD_OUT_OF_TREE=On"
-  ];
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  meta = {
-    description = "Plugin for adding a gradient Source to OBS Studio";
-    homepage = "https://github.com/exeldro/obs-gradient-source";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-gradient-source/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-gradient-source/package.nix
new file mode 100644
index 000000000000..88c109a96ec6
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-gradient-source/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-gradient-source";
+  version = "0.3.3";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-gradient-source";
+    tag = finalAttrs.version;
+    hash = "sha256-Y9PTvaZr7ANwHhqgWsNIikRQLdKO8sA4OXI+mKyUnaM=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for adding a gradient Source to OBS Studio";
+    homepage = "https://github.com/exeldro/obs-gradient-source";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix b/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix
deleted file mode 100644
index a5e292b68691..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-gstreamer.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gst_all_1,
-  pkg-config,
-  meson,
-  ninja,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-gstreamer";
-  version = "0.4.1";
-
-  src = fetchFromGitHub {
-    owner = "fzwoch";
-    repo = "obs-gstreamer";
-    rev = "v${version}";
-    hash = "sha256-23LyxN1Vgol9uA7rDdfZXcmfhG4l0RfMYGbofbhObBE=";
-  };
-
-  postPatch = ''
-    substituteInPlace meson.build \
-      --replace-fail "'git', 'rev-parse', '--short', 'HEAD'" "'echo', '${version}'"
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-  ];
-  buildInputs = with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    obs-studio
-  ];
-
-  # - We need "getLib" instead of default derivation, otherwise it brings gstreamer-bin;
-  # - without gst-plugins-base it won't even show proper errors in logs;
-  # - Without gst-plugins-bad it won't find element "h264parse";
-  # - gst-plugins-ugly adds "x264" to "Encoder type";
-  # Tip: "could not link appsrc to videoconvert1" can mean a lot of things, enable GST_DEBUG=2 for help.
-  passthru.obsWrapperArguments =
-    let
-      gstreamerHook =
-        package: "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${lib.getLib package}/lib/gstreamer-1.0";
-    in
-    with gst_all_1;
-    map gstreamerHook [
-      gstreamer
-      gst-plugins-base
-      gst-plugins-bad
-      gst-plugins-ugly
-    ];
-
-  # Fix output directory
-  postInstall = ''
-    mkdir $out/lib/obs-plugins
-    mv $out/lib/obs-gstreamer.so $out/lib/obs-plugins/
-  '';
-
-  meta = {
-    description = "OBS Studio source, encoder and video filter plugin to use GStreamer elements/pipelines in OBS Studio";
-    homepage = "https://github.com/fzwoch/obs-gstreamer";
-    maintainers = with lib.maintainers; [
-      ahuzik
-      pedrohlc
-    ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-gstreamer/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-gstreamer/package.nix
new file mode 100644
index 000000000000..823c1a35d6a3
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-gstreamer/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gst_all_1,
+  pkg-config,
+  meson,
+  ninja,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-gstreamer";
+  version = "0.4.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fzwoch";
+    repo = "obs-gstreamer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-23LyxN1Vgol9uA7rDdfZXcmfhG4l0RfMYGbofbhObBE=";
+  };
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "'git', 'rev-parse', '--short', 'HEAD'" "'echo', '${finalAttrs.version}'"
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+  buildInputs = with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    obs-studio
+  ];
+
+  # - We need "getLib" instead of default derivation, otherwise it brings gstreamer-bin;
+  # - without gst-plugins-base it won't even show proper errors in logs;
+  # - Without gst-plugins-bad it won't find element "h264parse";
+  # - gst-plugins-ugly adds "x264" to "Encoder type";
+  # Tip: "could not link appsrc to videoconvert1" can mean a lot of things, enable GST_DEBUG=2 for help.
+  passthru = {
+    updateScript = nix-update-script { };
+    obsWrapperArguments =
+      let
+        gstreamerHook =
+          package: "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${lib.getLib package}/lib/gstreamer-1.0";
+      in
+      with gst_all_1;
+      map gstreamerHook [
+        gstreamer
+        gst-plugins-base
+        gst-plugins-bad
+        gst-plugins-ugly
+      ];
+  };
+
+  # Fix output directory
+  postInstall = ''
+    mkdir $out/lib/obs-plugins
+    mv $out/lib/obs-gstreamer.so $out/lib/obs-plugins/
+  '';
+
+  meta = {
+    description = "OBS Studio source, encoder and video filter plugin to use GStreamer elements/pipelines in OBS Studio";
+    homepage = "https://github.com/fzwoch/obs-gstreamer";
+    maintainers = with lib.maintainers; [
+      ahuzik
+      pedrohlc
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
index dc2d174b1865..bc4bc2110d38 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
@@ -8,16 +8,20 @@
   libGL,
   qt6,
   flatbuffers,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "obs-hyperion";
   version = "1.0.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "hyperion-project";
     repo = "hyperion-obs-plugin";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-UAfjafoZhhhHRSo+eUBLhHaCmn2GYFcYyRb9wHIp/9I=";
   };
 
@@ -26,6 +30,7 @@ stdenv.mkDerivation rec {
     flatbuffers
     pkg-config
   ];
+
   buildInputs = [
     obs-studio
     flatbuffers
@@ -38,9 +43,9 @@ stdenv.mkDerivation rec {
   patches = [ ./check-state-changed.patch ];
 
   cmakeFlags = [
-    "-DOBS_SOURCE=${obs-studio.src}"
-    "-DGLOBAL_INSTALLATION=ON"
-    "-DUSE_SYSTEM_FLATBUFFERS_LIBS=ON"
+    (lib.cmakeFeature "OBS_SOURCE" "${obs-studio.src}")
+    (lib.cmakeBool "GLOBAL_INSTALLATION" true)
+    (lib.cmakeBool "USE_SYSTEM_FLATBUFFERS_LIBS" true)
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" ];
@@ -49,11 +54,16 @@ stdenv.mkDerivation rec {
     rm -rf external/flatbuffers
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "OBS Studio plugin to connect to a Hyperion.ng server";
     homepage = "https://github.com/hyperion-project/hyperion-obs-plugin";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ algram ];
+    maintainers = with lib.maintainers; [
+      algram
+      mistyttm
+    ];
     inherit (obs-studio.meta) platforms;
   };
-}
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
index e5d2aa21370c..254812ae71bc 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
@@ -6,16 +6,19 @@
   fontconfig,
   obs-studio,
   pkg-config,
+  nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "obs-livesplit-one";
   version = "0.4.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "LiveSplit";
     repo = "obs-livesplit-one";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-4Ar4ChSl226BVFyAnqpWDLxsZF63bxl++sWD+6aENW8=";
   };
 
@@ -35,6 +38,8 @@ rustPlatform.buildRustPackage rec {
     mv $out/lib/libobs_livesplit_one.so $out/lib/obs-plugins/obs-livesplit-one.so
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "OBS Studio plugin for adding LiveSplit One as a source";
     homepage = "https://github.com/LiveSplit/obs-livesplit-one";
@@ -42,7 +47,10 @@ rustPlatform.buildRustPackage rec {
       asl20
       mit
     ];
-    maintainers = [ lib.maintainers.Bauke ];
+    maintainers = with lib.maintainers; [
+      Bauke
+      mistyttm
+    ];
     inherit (obs-studio.meta) platforms;
   };
-}
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix b/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix
deleted file mode 100644
index d15ff976f8ff..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-markdown.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-  qt6,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-markdown";
-  version = "0.3.1";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-markdown";
-    rev = version;
-    hash = "sha256-AUDpwFRYRvL2As0cczUiQIjPeTi9yPczjh9AEkSFd2o=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    obs-studio
-    qt6.qtbase
-  ];
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  dontWrapQtApps = true;
-
-  meta = {
-    description = "Plugin for OBS Studio to add Markdown sources";
-    homepage = "https://github.com/exeldro/obs-markdown";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-markdown/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-markdown/package.nix
new file mode 100644
index 000000000000..c7f51a1acdf5
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-markdown/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-markdown";
+  version = "0.3.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-markdown";
+    tag = finalAttrs.version;
+    hash = "sha256-AUDpwFRYRvL2As0cczUiQIjPeTi9yPczjh9AEkSFd2o=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  dontWrapQtApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio to add Markdown sources";
+    homepage = "https://github.com/exeldro/obs-markdown";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix
index e36ace4ae2c8..946967a1c1a6 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix
@@ -5,12 +5,16 @@
   cmake,
   obs-studio,
   qt6,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-media-controls";
   version = "0.5.0";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "exeldro";
     repo = "obs-media-controls";
@@ -32,15 +36,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Plugin for OBS Studio to add a Media Controls dock";
     homepage = "https://github.com/exeldro/obs-media-controls";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
deleted file mode 100644
index 41e682744f26..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-move-transition.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation {
-  pname = "obs-move-transition";
-  version = "3.2.1-unstable-2026-10-04";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-move-transition";
-    rev = "64590490d87d93cc03baf0b35b90709468d9fb03";
-    hash = "sha256-GOXNUwA2ASzDHMjsXSdUYQzqOtEBwmrr3oz5TXueKjY=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  meta = {
-    description = "Plugin for OBS Studio to move source to a new position during scene transition";
-    homepage = "https://github.com/exeldro/obs-move-transition";
-    maintainers = with lib.maintainers; [ starcraft66 ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-move-transition/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-move-transition/package.nix
new file mode 100644
index 000000000000..02bfeeaccec4
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-move-transition/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-move-transition";
+  version = "3.2.1-unstable-2026-10-04";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-move-transition";
+    rev = "64590490d87d93cc03baf0b35b90709468d9fb03";
+    hash = "sha256-GOXNUwA2ASzDHMjsXSdUYQzqOtEBwmrr3oz5TXueKjY=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio to move source to a new position during scene transition";
+    homepage = "https://github.com/exeldro/obs-move-transition";
+    maintainers = with lib.maintainers; [
+      starcraft66
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
index e6d346cbb9d2..9fb33d4547fb 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
@@ -6,16 +6,20 @@
   cmake,
   qt6,
   fetchpatch,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "obs-multi-rtmp";
   version = "0.6.0.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "sorayuki";
     repo = "obs-multi-rtmp";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-MRBQY9m6rj8HVdn58mK/Vh07FSm0EglRUaP20P3FFO4=";
   };
 
@@ -50,12 +54,17 @@ stdenv.mkDerivation rec {
     rm -rf $out/dist
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://github.com/sorayuki/obs-multi-rtmp/";
-    changelog = "https://github.com/sorayuki/obs-multi-rtmp/releases/tag/${version}";
+    changelog = "https://github.com/sorayuki/obs-multi-rtmp/releases/tag/${finalAttrs.version}";
     description = "Multi-site simultaneous broadcast plugin for OBS Studio";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ jk ];
+    maintainers = with lib.maintainers; [
+      jk
+      mistyttm
+    ];
     inherit (obs-studio.meta) platforms;
   };
-}
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
deleted file mode 100644
index f51b5f68eb9c..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-mute-filter.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-mute-filter";
-  version = "0.4.0";
-
-  src = fetchFromGitHub {
-    owner = "norihiro";
-    repo = "obs-mute-filter";
-    rev = version;
-    hash = "sha256-js6WNKHJeSRmaysM2sOquY3XhbbXxuD1fG3zVEL0j6E=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  meta = {
-    description = "OBS Studio plugin to mute audio of a source";
-    homepage = "https://github.com/norihiro/obs-mute-filter";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-mute-filter/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-mute-filter/package.nix
new file mode 100644
index 000000000000..0a50f4ba278e
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-mute-filter/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-mute-filter";
+  version = "0.4.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "norihiro";
+    repo = "obs-mute-filter";
+    tag = finalAttrs.version;
+    hash = "sha256-js6WNKHJeSRmaysM2sOquY3XhbbXxuD1fG3zVEL0j6E=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OBS Studio plugin to mute audio of a source";
+    homepage = "https://github.com/norihiro/obs-mute-filter";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-noise.nix b/pkgs/applications/video/obs-studio/plugins/obs-noise.nix
deleted file mode 100644
index ff8858cc946c..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-noise.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-noise";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "FiniteSingularity";
-    repo = "obs-noise";
-    rev = "v${version}";
-    hash = "sha256-koU3xqGZ3gWBGd+EMDG/GkarSB9rZibFasprMSqVFg8=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  meta = {
-    description = "Plug-in for noise generation and noise effects for OBS";
-    homepage = "https://github.com/FiniteSingularity/obs-noise";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-noise/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-noise/package.nix
new file mode 100644
index 000000000000..8b4cb7c2d25f
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-noise/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-noise";
+  version = "1.1.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "FiniteSingularity";
+    repo = "obs-noise";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-koU3xqGZ3gWBGd+EMDG/GkarSB9rZibFasprMSqVFg8=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plug-in for noise generation and noise effects for OBS";
+    homepage = "https://github.com/FiniteSingularity/obs-noise";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix b/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix
deleted file mode 100644
index c5df8d54bd9e..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  ninja,
-  obs-studio,
-  pipewire,
-  pkg-config,
-}:
-stdenv.mkDerivation rec {
-  pname = "obs-pipewire-audio-capture";
-  version = "1.2.2";
-
-  src = fetchFromGitHub {
-    owner = "dimtpap";
-    repo = "obs-pipewire-audio-capture";
-    rev = version;
-    hash = "sha256-VSqPIqApzek3G17APJdpZW1OQi5kX7JLQ2XVGRyIFrY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-  ];
-  buildInputs = [
-    obs-studio
-    pipewire
-  ];
-
-  cmakeFlags = [
-    "-DCMAKE_INSTALL_LIBDIR=./lib"
-    "-DCMAKE_INSTALL_DATADIR=./share"
-    (lib.cmakeBool "LEGACY" (lib.versionOlder obs-studio.version "33"))
-  ];
-
-  meta = {
-    description = "Audio device and application capture for OBS Studio using PipeWire";
-    homepage = "https://github.com/dimtpap/obs-pipewire-audio-capture";
-    maintainers = with lib.maintainers; [
-      Elinvention
-      fazzi
-    ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture/package.nix
new file mode 100644
index 000000000000..34078f82a889
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-pipewire-audio-capture/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  obs-studio,
+  pipewire,
+  pkg-config,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-pipewire-audio-capture";
+  version = "1.2.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dimtpap";
+    repo = "obs-pipewire-audio-capture";
+    tag = finalAttrs.version;
+    hash = "sha256-VSqPIqApzek3G17APJdpZW1OQi5kX7JLQ2XVGRyIFrY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+  buildInputs = [
+    obs-studio
+    pipewire
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "./lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_DATADIR" "./share")
+    (lib.cmakeBool "LEGACY" (lib.versionOlder obs-studio.version "33"))
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Audio device and application capture for OBS Studio using PipeWire";
+    homepage = "https://github.com/dimtpap/obs-pipewire-audio-capture";
+    maintainers = with lib.maintainers; [
+      Elinvention
+      fazzi
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix b/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix
deleted file mode 100644
index aed0df4a42d3..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  obs-studio,
-  cmake,
-  qt6,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-plugin-countdown";
-  version = "2.2.1";
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchFromGitHub {
-    owner = "ashmanix";
-    repo = "obs-plugin-countdown";
-    tag = finalAttrs.version;
-    hash = "sha256-nWHOraPfFXDJ13uLa5vvKfqXumTa7atUV6qqFHelClQ=";
-  };
-
-  buildInputs = [
-    obs-studio
-    qt6.qtbase
-  ];
-  dontWrapQtApps = true;
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  postInstall = ''
-    rm -rf "$out/obs-plugins" "$out/data"
-  '';
-
-  meta = {
-    description = "OBS plugin that creates countdown timers";
-    homepage = "https://github.com/ashmanix/obs-plugin-countdown";
-    changelog = "https://github.com/ashmanix/obs-plugin-countdown/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown/package.nix
new file mode 100644
index 000000000000..b24993ca3591
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-plugin-countdown/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  obs-studio,
+  cmake,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-plugin-countdown";
+  version = "2.2.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "ashmanix";
+    repo = "obs-plugin-countdown";
+    tag = finalAttrs.version;
+    hash = "sha256-nWHOraPfFXDJ13uLa5vvKfqXumTa7atUV6qqFHelClQ=";
+  };
+
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+  ];
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  postInstall = ''
+    rm -rf "$out/obs-plugins" "$out/data"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OBS plugin that creates countdown timers";
+    homepage = "https://github.com/ashmanix/obs-plugin-countdown";
+    changelog = "https://github.com/ashmanix/obs-plugin-countdown/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      mistyttm
+    ];
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect.nix b/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect.nix
deleted file mode 100644
index 3fd0e9a43226..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-recursion-effect";
-  version = "0.1.0";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-recursion-effect";
-    tag = finalAttrs.version;
-    hash = "sha256-PeWJy423QbX4NULuS15LJ/IR/W+tXCJD9TjZdJOGk6A=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  # Fix OBS API deprecations warnings
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/exeldro/obs-recursion-effect/commit/889a8484d5c0eb33267b44ccda545a8fadc189a5.diff";
-      hash = "sha256-J2GnsoPUTqvEkuBuAae2TrxXMQg0Sm3dq75ZjGN65IE=";
-    })
-  ];
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  meta = {
-    description = "Plugin for OBS Studio to add recursion effect to a source using a filter";
-    homepage = "https://github.com/exeldro/obs-recursion-effect";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect/package.nix
new file mode 100644
index 000000000000..513b6ace18fd
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-recursion-effect/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-recursion-effect";
+  version = "0.1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-recursion-effect";
+    tag = finalAttrs.version;
+    hash = "sha256-PeWJy423QbX4NULuS15LJ/IR/W+tXCJD9TjZdJOGk6A=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  # Fix OBS API deprecations warnings
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/exeldro/obs-recursion-effect/commit/889a8484d5c0eb33267b44ccda545a8fadc189a5.diff";
+      hash = "sha256-J2GnsoPUTqvEkuBuAae2TrxXMQg0Sm3dq75ZjGN65IE=";
+    })
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio to add recursion effect to a source using a filter";
+    homepage = "https://github.com/exeldro/obs-recursion-effect";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix b/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
deleted file mode 100644
index 67e7c18c7d4a..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-replay-source.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation {
-  pname = "obs-replay-source";
-  version = "1.8.1-unstable-2026-09-23";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-replay-source";
-    rev = "842a48eaf74fdaa2a3236ba30c42cf574359970f";
-    hash = "sha256-ZIG+jkq7TiZ+d+bektimPRg4E0YQPUjpowotDJHuigQ=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  meta = {
-    description = "Replay source for OBS studio";
-    homepage = "https://github.com/exeldro/obs-replay-source";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      flexiondotorg
-      pschmitt
-    ];
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-replay-source/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-replay-source/package.nix
new file mode 100644
index 000000000000..826331579cef
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-replay-source/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-replay-source";
+  version = "1.8.1-unstable-2026-09-23";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-replay-source";
+    rev = "842a48eaf74fdaa2a3236ba30c42cf574359970f";
+    hash = "sha256-ZIG+jkq7TiZ+d+bektimPRg4E0YQPUjpowotDJHuigQ=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Replay source for OBS studio";
+    homepage = "https://github.com/exeldro/obs-replay-source";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      pschmitt
+      mistyttm
+    ];
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix b/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix
deleted file mode 100644
index 9c2f57fe72a5..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-retro-effects.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-retro-effects";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "FiniteSingularity";
-    repo = "obs-retro-effects";
-    rev = "${version}";
-    hash = "sha256-bqkviTA8ZjXU5d83/xxp6TNmiM/YuYImRTSneDo3SJ4=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  meta = {
-    description = "Collection of OBS filters to give your stream that retro feel";
-    homepage = "https://github.com/FiniteSingularity/obs-retro-effects";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-retro-effects/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-retro-effects/package.nix
new file mode 100644
index 000000000000..fad4f15cae5a
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-retro-effects/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-retro-effects";
+  version = "1.1.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "FiniteSingularity";
+    repo = "obs-retro-effects";
+    tag = finalAttrs.version;
+    hash = "sha256-bqkviTA8ZjXU5d83/xxp6TNmiM/YuYImRTSneDo3SJ4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Collection of OBS filters to give your stream that retro feel";
+    homepage = "https://github.com/FiniteSingularity/obs-retro-effects";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix b/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix
deleted file mode 100644
index 10586836face..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-rgb-levels";
-  version = "1.0.3";
-
-  src = fetchFromGitHub {
-    owner = "wimpysworld";
-    repo = "obs-rgb-levels";
-    rev = version;
-    hash = "sha256-DXrDyIBe2tp+9M39PLDf/AmX7lBa2teduBC8FG0IK7Y=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  meta = {
-    description = "Simple OBS Studio filter to adjust RGB levels";
-    homepage = "https://github.com/wimpysworld/obs-rgb-levels";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels/package.nix
new file mode 100644
index 000000000000..2ac087a39841
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-rgb-levels/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-rgb-levels";
+  version = "1.0.3";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "wimpysworld";
+    repo = "obs-rgb-levels";
+    tag = finalAttrs.version;
+    hash = "sha256-DXrDyIBe2tp+9M39PLDf/AmX7lBa2teduBC8FG0IK7Y=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple OBS Studio filter to adjust RGB levels";
+    homepage = "https://github.com/wimpysworld/obs-rgb-levels";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
deleted file mode 100644
index 945e740063f6..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-scale-to-sound";
-  version = "1.2.5";
-
-  src = fetchFromGitHub {
-    owner = "dimtpap";
-    repo = "obs-scale-to-sound";
-    tag = version;
-    hash = "sha256-El5lwQfc33H9KvjttJyjakzRizjLoGz2MbkiRm4zm8E=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ obs-studio ];
-
-  cmakeFlags = [
-    "-DBUILD_OUT_OF_TREE=On"
-  ];
-
-  meta = {
-    description = "OBS filter plugin that scales a source reactively to sound levels";
-    homepage = "https://github.com/dimtpap/obs-scale-to-sound";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound/package.nix
new file mode 100644
index 000000000000..16911b912da4
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scale-to-sound/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-scale-to-sound";
+  version = "1.2.5";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dimtpap";
+    repo = "obs-scale-to-sound";
+    tag = finalAttrs.version;
+    hash = "sha256-El5lwQfc33H9KvjttJyjakzRizjLoGz2MbkiRm4zm8E=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ obs-studio ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OBS filter plugin that scales a source reactively to sound levels";
+    homepage = "https://github.com/dimtpap/obs-scale-to-sound";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
deleted file mode 100644
index c8b83d7fb599..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-  qt6,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-shaderfilter";
-  version = "2.6.1";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-shaderfilter";
-    rev = version;
-    hash = "sha256-wlilfhytjG5qQvdbOEE75T/jWr160KBwTGI8cZ06ihQ=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    obs-studio
-    qt6.qtbase
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=deprecated-declarations";
-
-  cmakeFlags = [
-    "-DBUILD_OUT_OF_TREE=On"
-  ];
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    rm -rf $out/obs-plugins
-    mv $out/data $out/share/obs
-  '';
-
-  meta = {
-    description = "OBS Studio filter for applying an arbitrary shader to a source";
-    homepage = "https://github.com/exeldro/obs-shaderfilter";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter/package.nix
new file mode 100644
index 000000000000..929cbf73aaa5
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-shaderfilter";
+  version = "2.6.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-shaderfilter";
+    tag = finalAttrs.version;
+    hash = "sha256-wlilfhytjG5qQvdbOEE75T/jWr160KBwTGI8cZ06ihQ=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers -Wno-error=deprecated-declarations";
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  dontWrapQtApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OBS Studio filter for applying an arbitrary shader to a source";
+    homepage = "https://github.com/exeldro/obs-shaderfilter";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-clone.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-clone.nix
deleted file mode 100644
index 7386583deb62..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-clone.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-source-clone";
-  version = "0.2.3";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-source-clone";
-    tag = finalAttrs.version;
-    hash = "sha256-jJC3rbDfmeqE1LoPzfpXSSSX+PZeEU6FC9XBIbBAbck=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ obs-studio ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
-  ];
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  meta = {
-    description = "Plugin for OBS Studio to clone sources";
-    homepage = "https://github.com/exeldro/obs-source-clone";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-clone/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-clone/package.nix
new file mode 100644
index 000000000000..a4d68965635e
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-clone/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-source-clone";
+  version = "0.2.3";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-source-clone";
+    tag = finalAttrs.version;
+    hash = "sha256-jJC3rbDfmeqE1LoPzfpXSSSX+PZeEU6FC9XBIbBAbck=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ obs-studio ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio to clone sources";
+    homepage = "https://github.com/exeldro/obs-source-clone";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
deleted file mode 100644
index a0beedf39aad..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-record.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-source-record";
-  version = "0.4.8";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-source-record";
-    rev = version;
-    hash = "sha256-EykXa+7iVTnyCbT8rmadF3OP9Dmc1A4zxi4RukhuZ8s=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=deprecated-declarations" ];
-
-  cmakeFlags = [ "-DBUILD_OUT_OF_TREE=On" ];
-
-  postInstall = ''
-    rm -rf $out/{data,obs-plugins}
-  '';
-
-  meta = {
-    description = "OBS Studio plugin to make sources available to record via a filter";
-    homepage = "https://github.com/exeldro/obs-source-record";
-    maintainers = with lib.maintainers; [
-      robbins
-      elzorrorebelde
-    ];
-    license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-record/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-record/package.nix
new file mode 100644
index 000000000000..0900aec23aa1
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-record/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-source-record";
+  version = "0.4.8";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-source-record";
+    tag = finalAttrs.version;
+    hash = "sha256-EykXa+7iVTnyCbT8rmadF3OP9Dmc1A4zxi4RukhuZ8s=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=deprecated-declarations" ];
+
+  cmakeFlags = [ (lib.cmakeBool "BUILD_OUT_OF_TREE" true) ];
+
+  postInstall = ''
+    rm -rf $out/{data,obs-plugins}
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OBS Studio plugin to make sources available to record via a filter";
+    homepage = "https://github.com/exeldro/obs-source-record";
+    maintainers = with lib.maintainers; [
+      robbins
+      elzorrorebelde
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
deleted file mode 100644
index c9466dc528f4..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-source-switcher";
-  version = "0.4.4";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-source-switcher";
-    tag = finalAttrs.version;
-    hash = "sha256-XLeDFyb75gipHakYPMa3hRjlSF/20Tq+Dks3qw9c6iA=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ obs-studio ];
-
-  cmakeFlags = [ "-DBUILD_OUT_OF_TREE=On" ];
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  meta = {
-    description = "Plugin for OBS Studio to switch between a list of sources";
-    homepage = "https://github.com/exeldro/obs-source-switcher";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-source-switcher/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher/package.nix
new file mode 100644
index 000000000000..f9cde23862b7
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-source-switcher/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-source-switcher";
+  version = "0.4.4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-source-switcher";
+    tag = finalAttrs.version;
+    hash = "sha256-XLeDFyb75gipHakYPMa3hRjlSF/20Tq+Dks3qw9c6iA=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ obs-studio ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio to switch between a list of sources";
+    homepage = "https://github.com/exeldro/obs-source-switcher";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
deleted file mode 100644
index 003a4755f22e..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-stroke-glow-shadow";
-  version = "1.6.1";
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchFromGitHub {
-    owner = "FiniteSingularity";
-    repo = "obs-stroke-glow-shadow";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-h0AYCN0BhOi2jtmFXAMdarl/D55I4sR/mlVip9NgeJ4=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  meta = {
-    description = "OBS plugin to provide efficient Stroke, Glow, and Shadow effects on masked sources";
-    homepage = "https://github.com/FiniteSingularity/obs-stroke-glow-shadow";
-    changelog = "https://github.com/FiniteSingularity/obs-stroke-glow-shadow/releases/tag/${finalAttrs.src.tag}";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow/package.nix
new file mode 100644
index 000000000000..edcb1a26270b
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-stroke-glow-shadow/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-stroke-glow-shadow";
+  version = "1.6.1";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "FiniteSingularity";
+    repo = "obs-stroke-glow-shadow";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h0AYCN0BhOi2jtmFXAMdarl/D55I4sR/mlVip9NgeJ4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OBS plugin to provide efficient Stroke, Glow, and Shadow effects on masked sources";
+    homepage = "https://github.com/FiniteSingularity/obs-stroke-glow-shadow";
+    changelog = "https://github.com/FiniteSingularity/obs-stroke-glow-shadow/releases/tag/${finalAttrs.src.tag}";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
index faa8262b5486..ec887a51be9a 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
@@ -7,14 +7,16 @@
   obs-studio,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "obs-teleport";
   version = "0.8.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "fzwoch";
     repo = "obs-teleport";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-tGVtTVk20LqTi/dzgZUeXxTAWFh0YGho8Ch4CIfCVyM=";
   };
 
@@ -53,8 +55,8 @@ buildGoModule rec {
   meta = {
     description = "OBS Studio plugin for an open NDI-like replacement";
     homepage = "https://github.com/fzwoch/obs-teleport";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ mistyttm ];
     license = lib.licenses.gpl2Plus;
     platforms = obs-studio.meta.platforms;
   };
-}
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-text-pthread.nix b/pkgs/applications/video/obs-studio/plugins/obs-text-pthread.nix
deleted file mode 100644
index 6a948f24a7af..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-text-pthread.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  cairo,
-  obs-studio,
-  pango,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-text-pthread";
-  version = "2.1.0";
-
-  src = fetchFromGitHub {
-    owner = "norihiro";
-    repo = "obs-text-pthread";
-    rev = version;
-    hash = "sha256-Br7cX1/7VYIruLA5107+PjTMNEFAE2P/cvmu5EuXbWI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    cairo
-    obs-studio
-    pango
-  ];
-
-  postInstall = ''
-    mkdir $out/lib $out/share
-    mv $out/obs-plugins/64bit $out/lib/obs-plugins
-    rm -rf $out/obs-plugins
-    mv $out/data $out/share/obs
-  '';
-
-  meta = {
-    description = "Rich text source plugin for OBS Studio";
-    homepage = "https://github.com/norihiro/obs-text-pthread";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-text-pthread/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-text-pthread/package.nix
new file mode 100644
index 000000000000..c14d226932c2
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-text-pthread/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  cairo,
+  obs-studio,
+  pango,
+  pkg-config,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-text-pthread";
+  version = "2.1.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "norihiro";
+    repo = "obs-text-pthread";
+    tag = finalAttrs.version;
+    hash = "sha256-Br7cX1/7VYIruLA5107+PjTMNEFAE2P/cvmu5EuXbWI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    cairo
+    obs-studio
+    pango
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rich text source plugin for OBS Studio";
+    homepage = "https://github.com/norihiro/obs-text-pthread";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix b/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix
deleted file mode 100644
index a9ae4b82e971..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-  qt6,
-}:
-
-stdenv.mkDerivation {
-  pname = "obs-transition-table";
-  version = "0.2.7-unstable-2024-11-27";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-transition-table";
-    rev = "976fe236dac7082b6c953f950fcb9e50495ce624";
-    hash = "sha256-TPRqKjEXdvjv+RfHTaeeO4GHur2j/+onehcu0I/HdD0=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    obs-studio
-    qt6.qtbase
-  ];
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  meta = {
-    description = "Plugin for OBS Studio to add a Transition Table to the tools menu";
-    homepage = "https://github.com/exeldro/obs-transition-table";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix
new file mode 100644
index 000000000000..d896d54811ff
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-transition-table/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  qt6,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-transition-table";
+  version = "0.2.7-unstable-2024-11-27";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-transition-table";
+    rev = "976fe236dac7082b6c953f950fcb9e50495ce624";
+    hash = "sha256-TPRqKjEXdvjv+RfHTaeeO4GHur2j/+onehcu0I/HdD0=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Plugin for OBS Studio to add a Transition Table to the tools menu";
+    homepage = "https://github.com/exeldro/obs-transition-table";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-tuna/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-tuna/package.nix
index 530ff2f073d1..dea230c497c6 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-tuna/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-tuna/package.nix
@@ -12,12 +12,16 @@
   libmpdclient,
   taglib,
   utf8cpp,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-tuna";
   version = "1.9.12";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -47,11 +51,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Song information plugin for obs-studio";
     homepage = "https://github.com/univrsal/tuna";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ shortcord ];
-    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      shortcord
+      mistyttm
+    ];
+    inherit (obs-studio.meta) platforms;
   };
 })
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix
index 840c5a50ac76..54bbc2172efe 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix
@@ -8,16 +8,20 @@
   meson,
   ninja,
   obs-studio,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "obs-vaapi";
   version = "0.4.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "fzwoch";
     repo = "obs-vaapi";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-ykiLsHL3hoe0ibxMxp4zrqeSeQfgnJfNg7Yb5i9HDJQ=";
   };
 
@@ -26,6 +30,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
   ];
+
   buildInputs = with gst_all_1; [
     gstreamer
     gst-plugins-base
@@ -33,37 +38,41 @@ stdenv.mkDerivation rec {
     pciutils
   ];
 
-  # - We need "getLib" instead of default derivation, otherwise it brings gstreamer-bin;
-  # - without gst-plugins-base it won't even show proper errors in logs;
-  # - Without gst-plugins-bad it won't find element "vapostproc";
-  # Tip: "could not link appsrc to videoconvert1" can mean a lot of things, enable GST_DEBUG=2 for help.
-  passthru.obsWrapperArguments =
-    let
-      gstreamerHook =
-        package: "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${lib.getLib package}/lib/gstreamer-1.0";
-    in
-    with gst_all_1;
-    map gstreamerHook [
-      gstreamer
-      gst-plugins-base
-      gst-plugins-bad
-    ];
-
   # Fix output directory
   postInstall = ''
     mkdir $out/lib/obs-plugins
     mv $out/lib/obs-vaapi.so $out/lib/obs-plugins/
   '';
 
+  # - We need "getLib" instead of default derivation, otherwise it brings gstreamer-bin;
+  # - without gst-plugins-base it won't even show proper errors in logs;
+  # - Without gst-plugins-bad it won't find element "vapostproc";
+  # Tip: "could not link appsrc to videoconvert1" can mean a lot of things, enable GST_DEBUG=2 for help.
+  passthru = {
+    updateScript = nix-update-script { };
+    obsWrapperArguments =
+      let
+        gstreamerHook =
+          package: "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${lib.getLib package}/lib/gstreamer-1.0";
+      in
+      with gst_all_1;
+      map gstreamerHook [
+        gstreamer
+        gst-plugins-base
+        gst-plugins-bad
+      ];
+  };
+
   meta = {
     description = "OBS Studio VAAPI support via GStreamer";
     homepage = "https://github.com/fzwoch/obs-vaapi";
-    changelog = "https://github.com/fzwoch/obs-vaapi/releases/tag/${version}";
+    changelog = "https://github.com/fzwoch/obs-vaapi/releases/tag/${finalAttrs.version}";
     maintainers = with lib.maintainers; [
       ahuzik
       pedrohlc
+      mistyttm
     ];
     license = lib.licenses.gpl2Plus;
     inherit (obs-studio.meta) platforms;
   };
-}
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
index c98baca53447..295c663826a4 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas/package.nix
@@ -34,15 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_OUT_OF_TREE" true)
     (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=deprecated-declarations")
+    (lib.cmakeBool "LINUX_PORTABLE" false)
   ];
 
   dontWrapQtApps = true;
 
-  postInstall = ''
-    rm -rf $out/data
-    rm -rf $out/obs-plugins
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -51,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       flexiondotorg
       jonhermansen
+      mistyttm
     ];
     license = lib.licenses.gpl2Plus;
     inherit (obs-studio.meta) platforms;
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix
deleted file mode 100644
index f9cc9c765baa..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-vintage-filter";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "cg2121";
-    repo = "obs-vintage-filter";
-    rev = version;
-    hash = "sha256-K7AxvwVLe4G+75aY430lygSRB7rMtsGi17pGzdygEac=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  postInstall = ''
-    mkdir $out/lib $out/share
-    mv $out/obs-plugins/64bit $out/lib/obs-plugins
-    rm -rf $out/obs-plugins
-    mv $out/data $out/share/obs
-  '';
-
-  meta = {
-    description = "OBS Studio filter where the source can be set to be black & white or sepia";
-    homepage = "https://github.com/cg2121/obs-vintage-filter";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter/package.nix
new file mode 100644
index 000000000000..59f420ce790c
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vintage-filter/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-vintage-filter";
+  version = "1.0.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "cg2121";
+    repo = "obs-vintage-filter";
+    tag = finalAttrs.version;
+    hash = "sha256-K7AxvwVLe4G+75aY430lygSRB7rMtsGi17pGzdygEac=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OBS Studio filter where the source can be set to be black & white or sepia";
+    homepage = "https://github.com/cg2121/obs-vintage-filter";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
deleted file mode 100644
index a1d3e122a61c..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  ninja,
-  wayland,
-  wayland-scanner,
-  obs-studio,
-  libffi,
-  libx11,
-  libxau,
-  libxdmcp,
-  libxcb,
-  vulkan-headers,
-  vulkan-loader,
-  libGL,
-  pkgsi686Linux,
-}:
-let
-  obs-vkcapture32 = pkgsi686Linux.obs-studio-plugins.obs-vkcapture;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-vkcapture";
-  version = "1.5.6";
-
-  src = fetchFromGitHub {
-    owner = "nowrep";
-    repo = "obs-vkcapture";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-G3nqr6bT27TfqmUp1RJ3+pnN2Nccb57u8hGMPslIQiI=";
-  };
-
-  cmakeFlags = lib.optionals stdenv.hostPlatform.isi686 [
-    # We don't want to build the plugin for 32bit. The library integrates with
-    # the 64bit plugin but it's necessary to be loaded into 32bit games.
-    "-DBUILD_PLUGIN=OFF"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    wayland-scanner
-  ];
-  buildInputs = [
-    libGL
-    libffi
-    libx11
-    libxau
-    libxdmcp
-    libxcb
-    vulkan-headers
-    vulkan-loader
-    wayland
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isi686) [
-    obs-studio
-  ];
-
-  postPatch = ''
-    substituteInPlace src/glinject.c \
-      --replace "libGLX.so.0" "${lib.getLib libGL}/lib/libGLX.so.0" \
-      --replace "libX11.so.6" "${lib.getLib libx11}/lib/libX11.so.6" \
-      --replace "libX11-xcb.so.1" "${lib.getLib libx11}/lib/libX11-xcb.so.1" \
-      --replace "libxcb-dri3.so.0" "${lib.getLib libxcb}/lib/libxcb-dri3.so.0" \
-      --replace "libEGL.so.1" "${lib.getLib libGL}/lib/libEGL.so.1" \
-      --replace "libvulkan.so.1" "${lib.getLib vulkan-loader}/lib/libvulkan.so.1"
-  '';
-
-  # Support 32bit Vulkan applications by linking in the 32bit Vulkan layer and
-  # the wrapper executables. Note that vkcapture and glcapture are themselves
-  # wrapper scripts that simply exec gamecapture and print a warning but because
-  # they take gamecapture from PATH, we must link them to the 32 bit gamecapture
-  # directly.
-  postInstall = lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
-    ln -s ${obs-vkcapture32}/share/vulkan/implicit_layer.d/obs_vkcapture_32.json \
-      "$out/share/vulkan/implicit_layer.d/"
-    for bin in ${obs-vkcapture32}/bin/* ; do
-      ln -s ${obs-vkcapture32}/bin/obs-gamecapture "$out/bin/$(basename "$bin")32"
-    done
-  '';
-
-  meta = {
-    description = "OBS Linux Vulkan/OpenGL game capture";
-    homepage = "https://github.com/nowrep/obs-vkcapture";
-    changelog = "https://github.com/nowrep/obs-vkcapture/releases/tag/v${finalAttrs.version}";
-    maintainers = with lib.maintainers; [
-      pedrohlc
-    ];
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture/package.nix
new file mode 100644
index 000000000000..60d1e67eee1b
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  ninja,
+  wayland,
+  wayland-scanner,
+  obs-studio,
+  libffi,
+  libx11,
+  libxau,
+  libxdmcp,
+  libxcb,
+  vulkan-headers,
+  vulkan-loader,
+  libGL,
+  pkgsi686Linux,
+  nix-update-script,
+}:
+let
+  obs-vkcapture32 = pkgsi686Linux.obs-studio-plugins.obs-vkcapture;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-vkcapture";
+  version = "1.5.6";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "nowrep";
+    repo = "obs-vkcapture";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G3nqr6bT27TfqmUp1RJ3+pnN2Nccb57u8hGMPslIQiI=";
+  };
+
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isi686 [
+    # We don't want to build the plugin for 32bit. The library integrates with
+    # the 64bit plugin but it's necessary to be loaded into 32bit games.
+    (lib.cmakeBool "BUILD_PLUGIN" false)
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    wayland-scanner
+  ];
+  buildInputs = [
+    libGL
+    libffi
+    libx11
+    libxau
+    libxdmcp
+    libxcb
+    vulkan-headers
+    vulkan-loader
+    wayland
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isi686) [
+    obs-studio
+  ];
+
+  postPatch = ''
+    substituteInPlace src/glinject.c \
+      --replace-fail "libGLX.so.0" "${lib.getLib libGL}/lib/libGLX.so.0" \
+      --replace-fail "libX11.so.6" "${lib.getLib libx11}/lib/libX11.so.6" \
+      --replace-fail "libX11-xcb.so.1" "${lib.getLib libx11}/lib/libX11-xcb.so.1" \
+      --replace-fail "libxcb-dri3.so.0" "${lib.getLib libxcb}/lib/libxcb-dri3.so.0" \
+      --replace-fail "libEGL.so.1" "${lib.getLib libGL}/lib/libEGL.so.1" \
+      --replace-fail "libvulkan.so.1" "${lib.getLib vulkan-loader}/lib/libvulkan.so.1"
+  '';
+
+  # Support 32bit Vulkan applications by linking in the 32bit Vulkan layer and
+  # the wrapper executables. Note that vkcapture and glcapture are themselves
+  # wrapper scripts that simply exec gamecapture and print a warning but because
+  # they take gamecapture from PATH, we must link them to the 32 bit gamecapture
+  # directly.
+  postInstall = lib.optionalString (stdenv.hostPlatform.system == "x86_64-linux") ''
+    ln -s ${obs-vkcapture32}/share/vulkan/implicit_layer.d/obs_vkcapture_32.json \
+      "$out/share/vulkan/implicit_layer.d/"
+    for bin in ${obs-vkcapture32}/bin/* ; do
+      ln -s ${obs-vkcapture32}/bin/obs-gamecapture "$out/bin/$(basename "$bin")32"
+    done
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OBS Linux Vulkan/OpenGL game capture";
+    homepage = "https://github.com/nowrep/obs-vkcapture";
+    changelog = "https://github.com/nowrep/obs-vkcapture/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [
+      pedrohlc
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vnc.nix b/pkgs/applications/video/obs-studio/plugins/obs-vnc.nix
deleted file mode 100644
index cc5a8b6ac332..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-vnc.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-  pkg-config,
-  libvncserver,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-vnc";
-  version = "0.6.2";
-
-  src = fetchFromGitHub {
-    owner = "norihiro";
-    repo = "obs-vnc";
-    tag = finalAttrs.version;
-    hash = "sha256-bveTfyhHH7RAM24Lp0mWlt52ao9Rn6vCuKjfQH+B8Rw=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    libvncserver
-    obs-studio
-  ];
-
-  postInstall = ''
-    mkdir $out/lib $out/share
-    mv $out/obs-plugins/64bit $out/lib/obs-plugins
-    rm -rf $out/obs-plugins
-    mv $out/data $out/share/obs
-  '';
-
-  meta = {
-    description = "VNC viewer integrated into OBS Studio as a source plugin";
-    homepage = "https://github.com/norihiro/obs-vnc";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vnc/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vnc/package.nix
new file mode 100644
index 000000000000..5c460237b15f
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vnc/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  pkg-config,
+  libvncserver,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-vnc";
+  version = "0.6.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "norihiro";
+    repo = "obs-vnc";
+    tag = finalAttrs.version;
+    hash = "sha256-bveTfyhHH7RAM24Lp0mWlt52ao9Rn6vCuKjfQH+B8Rw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    libvncserver
+    obs-studio
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+
+  meta = {
+    description = "VNC viewer integrated into OBS Studio as a source plugin";
+    homepage = "https://github.com/norihiro/obs-vnc";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/package.nix
index d6306767d5d5..53b32a6310aa 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/package.nix
@@ -8,14 +8,17 @@
   qt6,
   nix-update-script,
 }:
-stdenv.mkDerivation (finalAttr: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "obs-wayland-hotkeys";
   version = "1.1.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "leia-uwu";
     repo = "obs-wayland-hotkeys";
-    tag = "v${finalAttr.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-m/AW2glyxJLPWcptZYbZ9Befm4gNmD1V3JDC8hjKtkA=";
   };
 
@@ -36,7 +39,10 @@ stdenv.mkDerivation (finalAttr: {
   meta = {
     description = "OBS Studio plugin to integrate OBS hotkeys with the Wayland global shortcuts portal";
     homepage = "https://github.com/leia-uwu/obs-wayland-hotkeys";
-    maintainers = with lib.maintainers; [ terrorw0lf ];
+    maintainers = with lib.maintainers; [
+      terrorw0lf
+      mistyttm
+    ];
     license = lib.licenses.gpl2;
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix b/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix
deleted file mode 100644
index d0d5b69d0ffb..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  asio,
-  obs-studio,
-  qt6,
-  websocketpp,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-websocket";
-  version = "4.9.1-compat";
-
-  src = fetchFromGitHub {
-    owner = "obsproject";
-    repo = "obs-websocket";
-    rev = version;
-    hash = "sha256-cHsJxoQjwbWLxiHgIa3Es0mu62vyLCAd1wULeZqZsJM=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    asio
-    obs-studio
-    qt6.qtbase
-    websocketpp
-  ];
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    mkdir $out/lib $out/share
-    mv $out/obs-plugins/64bit $out/lib/obs-plugins
-    rm -rf $out/obs-plugins
-    mv $out/data $out/share/obs
-  '';
-
-  meta = {
-    description = "Legacy websocket 4.9.1 protocol support for OBS Studio 28 or above";
-    homepage = "https://github.com/obsproject/obs-websocket";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-websocket/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-websocket/package.nix
new file mode 100644
index 000000000000..f34e91a24173
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-websocket/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  asio,
+  obs-studio,
+  qt6,
+  websocketpp,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-websocket";
+  version = "4.9.1-compat";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "obsproject";
+    repo = "obs-websocket";
+    tag = finalAttrs.version;
+    hash = "sha256-cHsJxoQjwbWLxiHgIa3Es0mu62vyLCAd1wULeZqZsJM=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    asio
+    obs-studio
+    qt6.qtbase
+    websocketpp
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "LINUX_PORTABLE" false)
+  ];
+
+  meta = {
+    description = "Legacy websocket 4.9.1 protocol support for OBS Studio 28 or above";
+    homepage = "https://github.com/obsproject/obs-websocket";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/pixel-art.nix b/pkgs/applications/video/obs-studio/plugins/pixel-art.nix
deleted file mode 100644
index abdc52829bdb..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/pixel-art.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pixel-art";
-  version = "0.0.4";
-
-  src = fetchFromGitHub {
-    owner = "dspstanky";
-    repo = "pixel-art";
-    rev = version;
-    hash = "sha256-7o63e7nK/JsK2SQg0AzUYcc4ZsPx0lt8gtAQm8Zy+9w=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ obs-studio ];
-
-  meta = {
-    description = "OBS Plugin that can be used to create retro-inspired pixel art visuals";
-    homepage = "https://github.com/dspstanky/pixel-art";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Only;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/pixel-art/package.nix b/pkgs/applications/video/obs-studio/plugins/pixel-art/package.nix
new file mode 100644
index 000000000000..970dd4317317
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/pixel-art/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pixel-art";
+  version = "0.0.4";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "dspstanky";
+    repo = "pixel-art";
+    tag = finalAttrs.version;
+    hash = "sha256-7o63e7nK/JsK2SQg0AzUYcc4ZsPx0lt8gtAQm8Zy+9w=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ obs-studio ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OBS Plugin that can be used to create retro-inspired pixel art visuals";
+    homepage = "https://github.com/dspstanky/pixel-art";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
+    license = lib.licenses.gpl2Only;
+    inherit (obs-studio.meta) platforms;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/waveform/package.nix b/pkgs/applications/video/obs-studio/plugins/waveform/package.nix
index 00da28e8e36d..70eaee598280 100644
--- a/pkgs/applications/video/obs-studio/plugins/waveform/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/waveform/package.nix
@@ -6,17 +6,21 @@
   obs-studio,
   pkg-config,
   fftwFloat,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "waveform";
   version = "1.8.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     fetchSubmodules = true;
     owner = "phandasm";
     repo = "waveform";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Bg1n1yV4JzNFEXFNayNa1exsSZhmRJ0RLHDjLWmqGZE=";
   };
 
@@ -24,7 +28,7 @@ stdenv.mkDerivation rec {
     substituteInPlace \
       src/source.hpp src/source.cpp src/source_generic.cpp \
       src/source_avx2.cpp src/source_avx.cpp \
-      --replace circlebuf deque
+      --replace-fail circlebuf deque
   '';
 
   nativeBuildInputs = [
@@ -34,9 +38,9 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     mkdir -p $out/lib $out/share/obs/obs-plugins
-    mv $out/${pname}/bin/64bit $out/lib/obs-plugins
-    mv $out/${pname}/data $out/share/obs/obs-plugins/${pname}
-    rm -rf $out/${pname}
+    mv $out/${finalAttrs.pname}/bin/64bit $out/lib/obs-plugins
+    mv $out/${finalAttrs.pname}/data $out/share/obs/obs-plugins/${finalAttrs.pname}
+    rm -rf $out/${finalAttrs.pname}
   '';
 
   buildInputs = [
@@ -44,12 +48,17 @@ stdenv.mkDerivation rec {
     fftwFloat
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Audio spectral analysis plugin for OBS";
     homepage = "https://github.com/phandasm/waveform";
-    maintainers = with lib.maintainers; [ matthewcroughan ];
+    maintainers = with lib.maintainers; [
+      matthewcroughan
+      mistyttm
+    ];
     license = lib.licenses.gpl3;
     # Hard coded x86_64 support
     platforms = [ "x86_64-linux" ];
   };
-}
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/wlrobs.nix b/pkgs/applications/video/obs-studio/plugins/wlrobs.nix
deleted file mode 100644
index d77e494a71b0..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/wlrobs.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromSourcehut,
-  meson,
-  pkg-config,
-  ninja,
-  wayland,
-  obs-studio,
-  libx11,
-}:
-
-stdenv.mkDerivation {
-  pname = "wlrobs";
-  version = "unstable-2024-12-24";
-
-  src = fetchFromSourcehut {
-    vc = "hg";
-    owner = "~scoopta";
-    repo = "wlrobs";
-    rev = "b8668b4d6d6d33e3de86ce3fa4331249bc0abc8b";
-    hash = "sha256-gqGnDrfID5hTcpX3EkSGg4yDwa/ZKCQCqJ3feq44I1I=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-  ];
-  buildInputs = [
-    wayland
-    obs-studio
-    libx11
-  ];
-
-  meta = {
-    description = "Obs-studio plugin that allows you to screen capture on wlroots based wayland compositors";
-    homepage = "https://hg.sr.ht/~scoopta/wlrobs";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/wlrobs/package.nix b/pkgs/applications/video/obs-studio/plugins/wlrobs/package.nix
new file mode 100644
index 000000000000..b14eaddd71fd
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/wlrobs/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromSourcehut,
+  meson,
+  pkg-config,
+  ninja,
+  wayland,
+  obs-studio,
+  libx11,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "wlrobs";
+  version = "unstable-2024-12-24";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromSourcehut {
+    vc = "hg";
+    owner = "~scoopta";
+    repo = "wlrobs";
+    rev = "b8668b4d6d6d33e3de86ce3fa4331249bc0abc8b";
+    hash = "sha256-gqGnDrfID5hTcpX3EkSGg4yDwa/ZKCQCqJ3feq44I1I=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ];
+  buildInputs = [
+    wayland
+    obs-studio
+    libx11
+  ];
+
+  meta = {
+    description = "Obs-studio plugin that allows you to screen capture on wlroots based wayland compositors";
+    homepage = "https://hg.sr.ht/~scoopta/wlrobs";
+    maintainers = with lib.maintainers; [ mistyttm ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+  };
+})
