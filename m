From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obs-studio-plugins: Prepare for transition to packagesFromDirectoryRecursive
Date: Fri, 26 Jun 2026 17:57:17 +0000
Message-ID: <535755.patch.8cb17c8015ae@nixpkgs.nixlore.dev>
In-Reply-To: <535755@nixpkgs.nixlore.dev>
References: <535755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535755/commits/8cb17c8015ae9757ce0df878fb87c73daf0de818
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly just some mechanical find-and-replace with the following
commands(run from the `plugins/` directory:

```sh
  # qtbase -> qt6.qtbase
  find ./ -type f -exec sed -i -e 's/qtbase,/qt6,/g' {} \;
  find ./ -type f -exec sed -i -e 's/qtbase/qt6.qtbase/g' {} \;
  # <package>/default.nix -> <package>/package.nix, as required by
packagesFromDirectoryRecursive
  find ./ -name 'default.nix' -exec bash -c 'mv $0 ${0/default/package}'
{} \;
  # Rename since ez solution
  mv ./package.nix ./default.nix
```

You'll also need to remove `wrapQtAppsHook` from obs-tuna and use
`qt6.wrapQtAppsHook` instead.(I did this manually.) There's also the
change in obs-vkcapture.nix which I hope is self-explanatory, and is
gated behind x86_64-linux so doesn't impact other platforms
---
 .../advanced-scene-switcher/default.nix       | 94 -------------------
 .../advanced-scene-switcher/package.nix       | 94 +++++++++++++++++++
 .../obs-studio/plugins/distroav/default.nix   | 61 ------------
 .../obs-studio/plugins/distroav/package.nix   | 61 ++++++++++++
 .../plugins/droidcam-obs/default.nix          | 75 ---------------
 .../plugins/droidcam-obs/package.nix          | 75 +++++++++++++++
 .../obs-studio/plugins/input-overlay.nix      |  4 +-
 .../plugins/obs-aitum-multistream.nix         |  4 +-
 .../plugins/obs-backgroundremoval/default.nix | 59 ------------
 .../plugins/obs-backgroundremoval/package.nix | 59 ++++++++++++
 .../obs-studio/plugins/obs-color-monitor.nix  |  4 +-
 .../obs-studio/plugins/obs-freeze-filter.nix  |  4 +-
 .../plugins/obs-hyperion/default.nix          | 59 ------------
 .../plugins/obs-hyperion/package.nix          | 59 ++++++++++++
 .../plugins/obs-livesplit-one/default.nix     | 48 ----------
 .../plugins/obs-livesplit-one/package.nix     | 48 ++++++++++
 .../plugins/obs-media-controls/default.nix    | 46 ---------
 .../plugins/obs-media-controls/package.nix    | 46 +++++++++
 .../plugins/obs-multi-rtmp/default.nix        | 61 ------------
 .../plugins/obs-multi-rtmp/package.nix        | 61 ++++++++++++
 .../obs-studio/plugins/obs-shaderfilter.nix   |  4 +-
 .../plugins/obs-teleport/default.nix          | 60 ------------
 .../plugins/obs-teleport/package.nix          | 60 ++++++++++++
 .../plugins/obs-transition-table.nix          |  4 +-
 .../obs-studio/plugins/obs-tuna/default.nix   | 49 ----------
 .../obs-studio/plugins/obs-tuna/package.nix   | 48 ++++++++++
 .../obs-studio/plugins/obs-vaapi/default.nix  | 69 --------------
 .../obs-studio/plugins/obs-vaapi/package.nix  | 69 ++++++++++++++
 .../plugins/obs-vertical-canvas.nix           |  4 +-
 .../obs-studio/plugins/obs-vkcapture.nix      |  5 +-
 .../plugins/obs-wayland-hotkeys/default.nix   | 43 ---------
 .../plugins/obs-wayland-hotkeys/package.nix   | 43 +++++++++
 .../obs-studio/plugins/obs-websocket.nix      |  4 +-
 .../obs-studio/plugins/waveform/default.nix   | 55 -----------
 .../obs-studio/plugins/waveform/package.nix   | 55 +++++++++++
 35 files changed, 798 insertions(+), 796 deletions(-)
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/distroav/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/distroav/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/droidcam-obs/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-media-controls/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-teleport/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-tuna/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-tuna/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-vaapi/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/package.nix
 delete mode 100644 pkgs/applications/video/obs-studio/plugins/waveform/default.nix
 create mode 100644 pkgs/applications/video/obs-studio/plugins/waveform/package.nix

diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
deleted file mode 100644
index df135d161922..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/default.nix
+++ /dev/null
@@ -1,94 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  nix-update-script,
-
-  cmake,
-  ninja,
-
-  alsa-lib,
-  asio,
-  curl,
-  libremidi,
-  nlohmann_json,
-  obs-studio,
-  opencv,
-  procps,
-  qtbase,
-  stdenv,
-  websocketpp,
-  libxscrnsaver,
-  libusb1,
-  pkg-config,
-  # #FIXME: Could not get cmake to pick up on these dependencies
-  # Omitting them prevents cmake from building the OCR video capabilities
-  # Everything else should work it's just missing this one plugin
-  # tesseract,
-  # leptonica,
-}:
-let
-  httplib-src = fetchFromGitHub {
-    owner = "yhirose";
-    repo = "cpp-httplib";
-    rev = "v0.13.3";
-    hash = "sha256-ESaH0+n7ycpOKM+Mnv/UgT16UEx86eFMQDHB3RVmgBw=";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "advanced-scene-switcher";
-  version = "1.36.1";
-
-  src = fetchFromGitHub {
-    owner = "WarmUpTill";
-    repo = "SceneSwitcher";
-    rev = version;
-    hash = "sha256-padrHEGUtgXV0ee5mgIHSLHjh+6npL/vZAEJ8nARML0=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    alsa-lib
-    asio
-    curl
-    libremidi
-    nlohmann_json
-    obs-studio
-    opencv
-    # tesseract
-    # leptonica
-    procps
-    qtbase
-    websocketpp
-    libxscrnsaver
-    libusb1
-  ];
-
-  dontWrapQtApps = true;
-
-  postUnpack = ''
-    cp -r ${httplib-src}/* $sourceRoot/deps/cpp-httplib
-    cp -r ${libremidi.src}/* $sourceRoot/deps/libremidi
-    chmod -R +w $sourceRoot/deps/cpp-httplib
-    chmod -R +w $sourceRoot/deps/libremidi
-  '';
-
-  # PipeWire support currently disabled in libremidi dependency.
-  # see https://github.com/NixOS/nixpkgs/pull/374469
-  cmakeFlags = [ (lib.cmakeBool "LIBREMIDI_NO_PIPEWIRE" true) ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=stringop-overflow -Wno-error=deprecated-declarations";
-
-  passthru.updateScript = nix-update-script { };
-  meta = {
-    description = "Automated scene switcher for OBS Studio";
-    homepage = "https://github.com/WarmUpTill/SceneSwitcher";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ patrickdag ];
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
new file mode 100644
index 000000000000..a0255e3fc909
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/advanced-scene-switcher/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+
+  cmake,
+  ninja,
+
+  alsa-lib,
+  asio,
+  curl,
+  libremidi,
+  nlohmann_json,
+  obs-studio,
+  opencv,
+  procps,
+  qt6,
+  stdenv,
+  websocketpp,
+  libxscrnsaver,
+  libusb1,
+  pkg-config,
+  # #FIXME: Could not get cmake to pick up on these dependencies
+  # Omitting them prevents cmake from building the OCR video capabilities
+  # Everything else should work it's just missing this one plugin
+  # tesseract,
+  # leptonica,
+}:
+let
+  httplib-src = fetchFromGitHub {
+    owner = "yhirose";
+    repo = "cpp-httplib";
+    rev = "v0.13.3";
+    hash = "sha256-ESaH0+n7ycpOKM+Mnv/UgT16UEx86eFMQDHB3RVmgBw=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "advanced-scene-switcher";
+  version = "1.36.1";
+
+  src = fetchFromGitHub {
+    owner = "WarmUpTill";
+    repo = "SceneSwitcher";
+    rev = version;
+    hash = "sha256-padrHEGUtgXV0ee5mgIHSLHjh+6npL/vZAEJ8nARML0=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    asio
+    curl
+    libremidi
+    nlohmann_json
+    obs-studio
+    opencv
+    # tesseract
+    # leptonica
+    procps
+    qt6.qtbase
+    websocketpp
+    libxscrnsaver
+    libusb1
+  ];
+
+  dontWrapQtApps = true;
+
+  postUnpack = ''
+    cp -r ${httplib-src}/* $sourceRoot/deps/cpp-httplib
+    cp -r ${libremidi.src}/* $sourceRoot/deps/libremidi
+    chmod -R +w $sourceRoot/deps/cpp-httplib
+    chmod -R +w $sourceRoot/deps/libremidi
+  '';
+
+  # PipeWire support currently disabled in libremidi dependency.
+  # see https://github.com/NixOS/nixpkgs/pull/374469
+  cmakeFlags = [ (lib.cmakeBool "LIBREMIDI_NO_PIPEWIRE" true) ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=stringop-overflow -Wno-error=deprecated-declarations";
+
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Automated scene switcher for OBS Studio";
+    homepage = "https://github.com/WarmUpTill/SceneSwitcher";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ patrickdag ];
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/distroav/default.nix b/pkgs/applications/video/obs-studio/plugins/distroav/default.nix
deleted file mode 100644
index c223220a29f2..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/distroav/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  obs-studio,
-  cmake,
-  qtbase,
-  ndi-6,
-  curl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "distroav";
-  version = "6.1.1";
-
-  nativeBuildInputs = [
-    cmake
-    qtbase
-  ];
-
-  buildInputs = [
-    obs-studio
-    qtbase
-    ndi-6
-    curl
-  ];
-
-  src = fetchFromGitHub {
-    owner = "DistroAV";
-    repo = "DistroAV";
-    tag = version;
-    hash = "sha256-nbXh6bjpiKbvuntZSnuTWWpmhfAcep7Krjjq8FvbENk=";
-  };
-
-  # Modify plugin-main.cpp file to fix ndi libs path
-  patches = [ ./hardcode-ndi-path.patch ];
-
-  postPatch = ''
-    # Add path (variable added in hardcode-ndi-path.patch
-    substituteInPlace src/plugin-main.cpp --replace-fail "@NDI@" "${ndi-6}"
-
-    # Replace bundled NDI SDK with the upstream version
-    # (This fixes soname issues)
-    rm -rf lib/ndi
-    ln -s ${ndi-6}/include lib/ndi
-  '';
-
-  cmakeFlags = [ "-DENABLE_QT=ON" ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations";
-
-  dontWrapQtApps = true;
-
-  meta = {
-    description = "Network A/V plugin for OBS Studio (formerly obs-ndi)";
-    homepage = "https://github.com/DistroAV/DistroAV";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ globule655 ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/distroav/package.nix b/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
new file mode 100644
index 000000000000..f147e82a68df
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/distroav/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  obs-studio,
+  cmake,
+  qt6,
+  ndi-6,
+  curl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "distroav";
+  version = "6.1.1";
+
+  nativeBuildInputs = [
+    cmake
+    qt6.qtbase
+  ];
+
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+    ndi-6
+    curl
+  ];
+
+  src = fetchFromGitHub {
+    owner = "DistroAV";
+    repo = "DistroAV";
+    tag = version;
+    hash = "sha256-nbXh6bjpiKbvuntZSnuTWWpmhfAcep7Krjjq8FvbENk=";
+  };
+
+  # Modify plugin-main.cpp file to fix ndi libs path
+  patches = [ ./hardcode-ndi-path.patch ];
+
+  postPatch = ''
+    # Add path (variable added in hardcode-ndi-path.patch
+    substituteInPlace src/plugin-main.cpp --replace-fail "@NDI@" "${ndi-6}"
+
+    # Replace bundled NDI SDK with the upstream version
+    # (This fixes soname issues)
+    rm -rf lib/ndi
+    ln -s ${ndi-6}/include lib/ndi
+  '';
+
+  cmakeFlags = [ "-DENABLE_QT=ON" ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-deprecated-declarations";
+
+  dontWrapQtApps = true;
+
+  meta = {
+    description = "Network A/V plugin for OBS Studio (formerly obs-ndi)";
+    homepage = "https://github.com/DistroAV/DistroAV";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ globule655 ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
deleted file mode 100644
index e444787f857c..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  obs-studio,
-  ffmpeg,
-  libjpeg,
-  libimobiledevice,
-  libusbmuxd,
-  libplist,
-  pkg-config,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "droidcam-obs";
-  version = "2.5.1";
-
-  src = fetchFromGitHub {
-    owner = "dev47apps";
-    repo = "droidcam-obs-plugin";
-    tag = finalAttrs.version;
-    hash = "sha256-T7CQrjQK5OV1bgqa2il9snsK7nScuVhV06NuX2SoIeI=";
-  };
-
-  preBuild = ''
-    mkdir ./build
-  '';
-
-  buildInputs = [
-    libjpeg
-    libimobiledevice
-    libusbmuxd
-    libplist
-    obs-studio
-    ffmpeg
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  # Flag reference in regard to:
-  # https://github.com/dev47apps/droidcam-obs-plugin/blob/master/linux/linux.mk
-  makeFlags = [
-    "ALLOW_STATIC=no"
-    "JPEG_DIR=${lib.getDev libjpeg}"
-    "JPEG_LIB=${lib.getLib libjpeg}/lib"
-    "IMOBILEDEV_DIR=${lib.getDev libimobiledevice}"
-    "IMOBILEDEV_DIR=${lib.getLib libimobiledevice}"
-    "LIBOBS_INCLUDES=${obs-studio}/include/obs"
-    "FFMPEG_INCLUDES=${lib.getLib ffmpeg}"
-    "LIBUSBMUXD=libusbmuxd-2.0"
-    "LIBIMOBILEDEV=libimobiledevice-1.0"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/obs/obs-plugins/droidcam-obs
-    mkdir -p $out/lib/obs-plugins
-    cp build/droidcam-obs.so $out/lib/obs-plugins
-    cp -R ./data/locale $out/share/obs/obs-plugins/droidcam-obs/locale
-
-    runHook postInstall
-  '';
-
-  doCheck = false;
-
-  meta = {
-    description = "DroidCam OBS";
-    homepage = "https://github.com/dev47apps/droidcam-obs-plugin";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ NotAShelf ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/package.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/package.nix
new file mode 100644
index 000000000000..e444787f857c
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  obs-studio,
+  ffmpeg,
+  libjpeg,
+  libimobiledevice,
+  libusbmuxd,
+  libplist,
+  pkg-config,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "droidcam-obs";
+  version = "2.5.1";
+
+  src = fetchFromGitHub {
+    owner = "dev47apps";
+    repo = "droidcam-obs-plugin";
+    tag = finalAttrs.version;
+    hash = "sha256-T7CQrjQK5OV1bgqa2il9snsK7nScuVhV06NuX2SoIeI=";
+  };
+
+  preBuild = ''
+    mkdir ./build
+  '';
+
+  buildInputs = [
+    libjpeg
+    libimobiledevice
+    libusbmuxd
+    libplist
+    obs-studio
+    ffmpeg
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  # Flag reference in regard to:
+  # https://github.com/dev47apps/droidcam-obs-plugin/blob/master/linux/linux.mk
+  makeFlags = [
+    "ALLOW_STATIC=no"
+    "JPEG_DIR=${lib.getDev libjpeg}"
+    "JPEG_LIB=${lib.getLib libjpeg}/lib"
+    "IMOBILEDEV_DIR=${lib.getDev libimobiledevice}"
+    "IMOBILEDEV_DIR=${lib.getLib libimobiledevice}"
+    "LIBOBS_INCLUDES=${obs-studio}/include/obs"
+    "FFMPEG_INCLUDES=${lib.getLib ffmpeg}"
+    "LIBUSBMUXD=libusbmuxd-2.0"
+    "LIBIMOBILEDEV=libimobiledevice-1.0"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/obs/obs-plugins/droidcam-obs
+    mkdir -p $out/lib/obs-plugins
+    cp build/droidcam-obs.so $out/lib/obs-plugins
+    cp -R ./data/locale $out/share/obs/obs-plugins/droidcam-obs/locale
+
+    runHook postInstall
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "DroidCam OBS";
+    homepage = "https://github.com/dev47apps/droidcam-obs-plugin";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ NotAShelf ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
index d9c108090eac..8f94f1e2b232 100644
--- a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
+++ b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
@@ -6,7 +6,7 @@
   pkg-config,
   ninja,
   obs-studio,
-  qtbase,
+  qt6,
   libxt,
   libxtst,
   libxi,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     obs-studio
-    qtbase
+    qt6.qtbase
     sdl3
     libx11
     libxau
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix
index 9ced9ed8a86b..a8e289c5cf0c 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-aitum-multistream.nix
@@ -5,7 +5,7 @@
   cmake,
   curl,
   obs-studio,
-  qtbase,
+  qt6,
 }:
 
 stdenv.mkDerivation rec {
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     curl
     obs-studio
-    qtbase
+    qt6.qtbase
   ];
   dontWrapQtApps = true;
 
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
deleted file mode 100644
index d325aa8891aa..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  ninja,
-  pkg-config,
-  obs-studio,
-  onnxruntime,
-  opencv,
-  qt6,
-  curl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-backgroundremoval";
-  version = "1.4.1";
-
-  src = fetchFromGitHub {
-    owner = "occ-ai";
-    repo = "obs-backgroundremoval";
-    tag = version;
-    hash = "sha256-ND4owZCJvJmpuyYY5svGezVvid+Pi9hgU2W8EUv597s=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    obs-studio
-    onnxruntime
-    opencv.cxxdev
-    qt6.qtbase
-    curl
-  ];
-
-  dontWrapQtApps = true;
-
-  cmakeFlags = [
-    "-DUSE_SYSTEM_ONNXRUNTIME=ON"
-    "-DUSE_SYSTEM_OPENCV=ON"
-    "-DENABLE_FRONTEND_API=OFF"
-    "-DENABLE_QT=OFF"
-  ];
-
-  meta = {
-    description = "OBS plugin to replace the background in portrait images and video";
-    homepage = "https://github.com/occ-ai/obs-backgroundremoval";
-    maintainers = with lib.maintainers; [
-      randomizedcoder
-      zahrun
-    ];
-    license = lib.licenses.mit;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
new file mode 100644
index 000000000000..d325aa8891aa
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  obs-studio,
+  onnxruntime,
+  opencv,
+  qt6,
+  curl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obs-backgroundremoval";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "occ-ai";
+    repo = "obs-backgroundremoval";
+    tag = version;
+    hash = "sha256-ND4owZCJvJmpuyYY5svGezVvid+Pi9hgU2W8EUv597s=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    obs-studio
+    onnxruntime
+    opencv.cxxdev
+    qt6.qtbase
+    curl
+  ];
+
+  dontWrapQtApps = true;
+
+  cmakeFlags = [
+    "-DUSE_SYSTEM_ONNXRUNTIME=ON"
+    "-DUSE_SYSTEM_OPENCV=ON"
+    "-DENABLE_FRONTEND_API=OFF"
+    "-DENABLE_QT=OFF"
+  ];
+
+  meta = {
+    description = "OBS plugin to replace the background in portrait images and video";
+    homepage = "https://github.com/occ-ai/obs-backgroundremoval";
+    maintainers = with lib.maintainers; [
+      randomizedcoder
+      zahrun
+    ];
+    license = lib.licenses.mit;
+    inherit (obs-studio.meta) platforms;
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
index 9391b422a092..1ee4883bc3ab 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-color-monitor.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   obs-studio,
-  qtbase,
+  qt6,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     obs-studio
-    qtbase
+    qt6.qtbase
   ];
 
   postInstall = ''
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
index cd9461ab4a88..1986b9154af3 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   obs-studio,
-  qtbase,
+  qt6,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     obs-studio
-    qtbase
+    qt6.qtbase
   ];
 
   postInstall = ''
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix
deleted file mode 100644
index ab8036ac7eaf..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  obs-studio,
-  libGL,
-  qtbase,
-  flatbuffers,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-hyperion";
-  version = "1.0.2";
-
-  src = fetchFromGitHub {
-    owner = "hyperion-project";
-    repo = "hyperion-obs-plugin";
-    rev = version;
-    sha256 = "sha256-UAfjafoZhhhHRSo+eUBLhHaCmn2GYFcYyRb9wHIp/9I=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    flatbuffers
-    pkg-config
-  ];
-  buildInputs = [
-    obs-studio
-    flatbuffers
-    libGL
-    qtbase
-  ];
-
-  dontWrapQtApps = true;
-
-  patches = [ ./check-state-changed.patch ];
-
-  cmakeFlags = [
-    "-DOBS_SOURCE=${obs-studio.src}"
-    "-DGLOBAL_INSTALLATION=ON"
-    "-DUSE_SYSTEM_FLATBUFFERS_LIBS=ON"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" ];
-
-  preConfigure = ''
-    rm -rf external/flatbuffers
-  '';
-
-  meta = {
-    description = "OBS Studio plugin to connect to a Hyperion.ng server";
-    homepage = "https://github.com/hyperion-project/hyperion-obs-plugin";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ algram ];
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
new file mode 100644
index 000000000000..2d6cc89b98ac
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-hyperion/package.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  obs-studio,
+  libGL,
+  qt6,
+  flatbuffers,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obs-hyperion";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "hyperion-project";
+    repo = "hyperion-obs-plugin";
+    rev = version;
+    sha256 = "sha256-UAfjafoZhhhHRSo+eUBLhHaCmn2GYFcYyRb9wHIp/9I=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    flatbuffers
+    pkg-config
+  ];
+  buildInputs = [
+    obs-studio
+    flatbuffers
+    libGL
+    qt6.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  patches = [ ./check-state-changed.patch ];
+
+  cmakeFlags = [
+    "-DOBS_SOURCE=${obs-studio.src}"
+    "-DGLOBAL_INSTALLATION=ON"
+    "-DUSE_SYSTEM_FLATBUFFERS_LIBS=ON"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" ];
+
+  preConfigure = ''
+    rm -rf external/flatbuffers
+  '';
+
+  meta = {
+    description = "OBS Studio plugin to connect to a Hyperion.ng server";
+    homepage = "https://github.com/hyperion-project/hyperion-obs-plugin";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ algram ];
+    inherit (obs-studio.meta) platforms;
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
deleted file mode 100644
index ebb0c3dc863e..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  cmake,
-  fontconfig,
-  obs-studio,
-  pkg-config,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "obs-livesplit-one";
-  version = "0.4.1";
-
-  src = fetchFromGitHub {
-    owner = "LiveSplit";
-    repo = "obs-livesplit-one";
-    rev = "v${version}";
-    sha256 = "sha256-4Ar4ChSl226BVFyAnqpWDLxsZF63bxl++sWD+6aENW8=";
-  };
-
-  cargoHash = "sha256-e0FDa72vzRb5AMVmtkvAkiQ5GUXsq0LekqF+wDYDsr8=";
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [
-    fontconfig
-    obs-studio
-  ];
-
-  postInstall = ''
-    mkdir $out/lib/obs-plugins/
-    mv $out/lib/libobs_livesplit_one.so $out/lib/obs-plugins/obs-livesplit-one.so
-  '';
-
-  meta = {
-    description = "OBS Studio plugin for adding LiveSplit One as a source";
-    homepage = "https://github.com/LiveSplit/obs-livesplit-one";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
-    maintainers = [ lib.maintainers.Bauke ];
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
new file mode 100644
index 000000000000..ebb0c3dc863e
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-livesplit-one/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  fontconfig,
+  obs-studio,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "obs-livesplit-one";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "LiveSplit";
+    repo = "obs-livesplit-one";
+    rev = "v${version}";
+    sha256 = "sha256-4Ar4ChSl226BVFyAnqpWDLxsZF63bxl++sWD+6aENW8=";
+  };
+
+  cargoHash = "sha256-e0FDa72vzRb5AMVmtkvAkiQ5GUXsq0LekqF+wDYDsr8=";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [
+    fontconfig
+    obs-studio
+  ];
+
+  postInstall = ''
+    mkdir $out/lib/obs-plugins/
+    mv $out/lib/libobs_livesplit_one.so $out/lib/obs-plugins/obs-livesplit-one.so
+  '';
+
+  meta = {
+    description = "OBS Studio plugin for adding LiveSplit One as a source";
+    homepage = "https://github.com/LiveSplit/obs-livesplit-one";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = [ lib.maintainers.Bauke ];
+    inherit (obs-studio.meta) platforms;
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-media-controls/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-media-controls/default.nix
deleted file mode 100644
index 61a1936ae9b0..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-media-controls/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-  qtbase,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-media-controls";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "exeldro";
-    repo = "obs-media-controls";
-    tag = finalAttrs.version;
-    hash = "sha256-CElK9e+wpnMiup6DwdQpQfVMm6atXvz+JYHsGnv3lFo=";
-  };
-
-  patches = [
-    # Fix cmake build with qt 6.10
-    # Submitted upstream: https://github.com/exeldro/obs-media-controls/pull/28
-    ./fix-cmake.patch
-  ];
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    obs-studio
-    qtbase
-  ];
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    rm -rf $out/obs-plugins $out/data
-  '';
-
-  meta = {
-    description = "Plugin for OBS Studio to add a Media Controls dock";
-    homepage = "https://github.com/exeldro/obs-media-controls";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix
new file mode 100644
index 000000000000..e36ace4ae2c8
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-media-controls/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-media-controls";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "exeldro";
+    repo = "obs-media-controls";
+    tag = finalAttrs.version;
+    hash = "sha256-CElK9e+wpnMiup6DwdQpQfVMm6atXvz+JYHsGnv3lFo=";
+  };
+
+  patches = [
+    # Fix cmake build with qt 6.10
+    # Submitted upstream: https://github.com/exeldro/obs-media-controls/pull/28
+    ./fix-cmake.patch
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    rm -rf $out/obs-plugins $out/data
+  '';
+
+  meta = {
+    description = "Plugin for OBS Studio to add a Media Controls dock";
+    homepage = "https://github.com/exeldro/obs-media-controls";
+    maintainers = with lib.maintainers; [ flexiondotorg ];
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix
deleted file mode 100644
index 368325107282..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  obs-studio,
-  cmake,
-  qtbase,
-  fetchpatch,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-multi-rtmp";
-  version = "0.6.0.1";
-
-  src = fetchFromGitHub {
-    owner = "sorayuki";
-    repo = "obs-multi-rtmp";
-    rev = version;
-    sha256 = "sha256-MRBQY9m6rj8HVdn58mK/Vh07FSm0EglRUaP20P3FFO4=";
-  };
-
-  patches = [
-    # Fix finding QT. Remove after next release.
-    (fetchpatch {
-      url = "https://github.com/sorayuki/obs-multi-rtmp/commit/a1289fdef404b08a7acbbf0d6d0f93da4c9fc087.patch";
-      hash = "sha256-PDkR315y0iem1+LAqGmiqBFUiMBeEgnFW/xd1W2bAu4=";
-      includes = [ "CMakeLists.txt" ];
-    })
-  ];
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    obs-studio
-    qtbase
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "ENABLE_QT" true)
-    (lib.cmakeBool "ENABLE_FRONTEND_API" true)
-    (lib.cmakeBool "CMAKE_COMPILE_WARNING_AS_ERROR" false)
-  ];
-
-  dontWrapQtApps = true;
-
-  # install dirs changed after 0.5.0.3-OBS30
-  postInstall = ''
-    mkdir -p $out/{lib,share/obs/obs-plugins/}
-    mv $out/dist/obs-multi-rtmp/data $out/share/obs/obs-plugins/obs-multi-rtmp
-    mv $out/dist/obs-multi-rtmp/bin/64bit $out/lib/obs-plugins
-    rm -rf $out/dist
-  '';
-
-  meta = {
-    homepage = "https://github.com/sorayuki/obs-multi-rtmp/";
-    changelog = "https://github.com/sorayuki/obs-multi-rtmp/releases/tag/${version}";
-    description = "Multi-site simultaneous broadcast plugin for OBS Studio";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ jk ];
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
new file mode 100644
index 000000000000..845271956e9f
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  obs-studio,
+  cmake,
+  qt6,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obs-multi-rtmp";
+  version = "0.6.0.1";
+
+  src = fetchFromGitHub {
+    owner = "sorayuki";
+    repo = "obs-multi-rtmp";
+    rev = version;
+    sha256 = "sha256-MRBQY9m6rj8HVdn58mK/Vh07FSm0EglRUaP20P3FFO4=";
+  };
+
+  patches = [
+    # Fix finding QT. Remove after next release.
+    (fetchpatch {
+      url = "https://github.com/sorayuki/obs-multi-rtmp/commit/a1289fdef404b08a7acbbf0d6d0f93da4c9fc087.patch";
+      hash = "sha256-PDkR315y0iem1+LAqGmiqBFUiMBeEgnFW/xd1W2bAu4=";
+      includes = [ "CMakeLists.txt" ];
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "ENABLE_QT" true)
+    (lib.cmakeBool "ENABLE_FRONTEND_API" true)
+    (lib.cmakeBool "CMAKE_COMPILE_WARNING_AS_ERROR" false)
+  ];
+
+  dontWrapQtApps = true;
+
+  # install dirs changed after 0.5.0.3-OBS30
+  postInstall = ''
+    mkdir -p $out/{lib,share/obs/obs-plugins/}
+    mv $out/dist/obs-multi-rtmp/data $out/share/obs/obs-plugins/obs-multi-rtmp
+    mv $out/dist/obs-multi-rtmp/bin/64bit $out/lib/obs-plugins
+    rm -rf $out/dist
+  '';
+
+  meta = {
+    homepage = "https://github.com/sorayuki/obs-multi-rtmp/";
+    changelog = "https://github.com/sorayuki/obs-multi-rtmp/releases/tag/${version}";
+    description = "Multi-site simultaneous broadcast plugin for OBS Studio";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ jk ];
+    inherit (obs-studio.meta) platforms;
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
index aadef36a609a..bdd327bf2833 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-shaderfilter.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   obs-studio,
-  qtbase,
+  qt6,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     obs-studio
-    qtbase
+    qt6.qtbase
   ];
 
   cmakeFlags = [
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-teleport/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-teleport/default.nix
deleted file mode 100644
index dbc76cd68137..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-teleport/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  lib,
-  libjpeg,
-  nix-update-script,
-  obs-studio,
-}:
-
-buildGoModule rec {
-  pname = "obs-teleport";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "fzwoch";
-    repo = "obs-teleport";
-    rev = version;
-    sha256 = "sha256-tGVtTVk20LqTi/dzgZUeXxTAWFh0YGho8Ch4CIfCVyM=";
-  };
-
-  vendorHash = "sha256-scc/ycMZyYhGrt9lpxVwKIGVpF8TNCtld86qHbewGEU=";
-
-  buildInputs = [
-    libjpeg
-    obs-studio
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  env = {
-    CGO_CFLAGS = "-I${obs-studio}/include/obs";
-    CGO_LDFLAGS = "-L${obs-studio}/lib -lobs -lobs-frontend-api";
-  };
-
-  buildPhase = ''
-    runHook preBuild
-
-    go build -buildmode=c-shared -o obs-teleport.so .
-
-    runHook postBuild
-  '';
-
-  postInstall = ''
-    mkdir -p $out/lib/obs-plugins
-    mv obs-teleport.so $out/lib/obs-plugins
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "OBS Studio plugin for an open NDI-like replacement";
-    homepage = "https://github.com/fzwoch/obs-teleport";
-    maintainers = [ ];
-    license = lib.licenses.gpl2Plus;
-    platforms = obs-studio.meta.platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
new file mode 100644
index 000000000000..dbc76cd68137
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-teleport/package.nix
@@ -0,0 +1,60 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  libjpeg,
+  nix-update-script,
+  obs-studio,
+}:
+
+buildGoModule rec {
+  pname = "obs-teleport";
+  version = "0.8.0";
+
+  src = fetchFromGitHub {
+    owner = "fzwoch";
+    repo = "obs-teleport";
+    rev = version;
+    sha256 = "sha256-tGVtTVk20LqTi/dzgZUeXxTAWFh0YGho8Ch4CIfCVyM=";
+  };
+
+  vendorHash = "sha256-scc/ycMZyYhGrt9lpxVwKIGVpF8TNCtld86qHbewGEU=";
+
+  buildInputs = [
+    libjpeg
+    obs-studio
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  env = {
+    CGO_CFLAGS = "-I${obs-studio}/include/obs";
+    CGO_LDFLAGS = "-L${obs-studio}/lib -lobs -lobs-frontend-api";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    go build -buildmode=c-shared -o obs-teleport.so .
+
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    mkdir -p $out/lib/obs-plugins
+    mv obs-teleport.so $out/lib/obs-plugins
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OBS Studio plugin for an open NDI-like replacement";
+    homepage = "https://github.com/fzwoch/obs-teleport";
+    maintainers = [ ];
+    license = lib.licenses.gpl2Plus;
+    platforms = obs-studio.meta.platforms;
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix b/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix
index 07ab3bc0f475..cf5e03bb52e8 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-transition-table.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   obs-studio,
-  qtbase,
+  qt6,
 }:
 
 stdenv.mkDerivation {
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     obs-studio
-    qtbase
+    qt6.qtbase
   ];
 
   dontWrapQtApps = true;
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-tuna/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-tuna/default.nix
deleted file mode 100644
index 52fcc213de1f..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-tuna/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  obs-studio,
-  cmake,
-  zlib,
-  curl,
-  dbus,
-  pkg-config,
-  qtbase,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "obs-tuna";
-  version = "1.9.11";
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    obs-studio
-    qtbase
-    zlib
-    curl
-    dbus
-  ];
-
-  src = fetchFromGitHub {
-    owner = "univrsal";
-    repo = "tuna";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-XB2qQ96HhZRpONE8EOYHbKWvI52EZwkNCyfBv6UkRjU=";
-    fetchSubmodules = true;
-  };
-
-  dontWrapQtApps = true;
-
-  meta = {
-    description = "Song information plugin for obs-studio";
-    homepage = "https://github.com/univrsal/tuna";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ shortcord ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-tuna/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-tuna/package.nix
new file mode 100644
index 000000000000..7a3a774393d3
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-tuna/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  obs-studio,
+  cmake,
+  zlib,
+  curl,
+  dbus,
+  pkg-config,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obs-tuna";
+  version = "1.9.11";
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6.wrapQtAppsHook
+  ];
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+    zlib
+    curl
+    dbus
+  ];
+
+  src = fetchFromGitHub {
+    owner = "univrsal";
+    repo = "tuna";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-XB2qQ96HhZRpONE8EOYHbKWvI52EZwkNCyfBv6UkRjU=";
+    fetchSubmodules = true;
+  };
+
+  dontWrapQtApps = true;
+
+  meta = {
+    description = "Song information plugin for obs-studio";
+    homepage = "https://github.com/univrsal/tuna";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ shortcord ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vaapi/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-vaapi/default.nix
deleted file mode 100644
index 840c5a50ac76..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-vaapi/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gst_all_1,
-  pciutils,
-  pkg-config,
-  meson,
-  ninja,
-  obs-studio,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "obs-vaapi";
-  version = "0.4.2";
-
-  src = fetchFromGitHub {
-    owner = "fzwoch";
-    repo = "obs-vaapi";
-    rev = version;
-    hash = "sha256-ykiLsHL3hoe0ibxMxp4zrqeSeQfgnJfNg7Yb5i9HDJQ=";
-  };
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
-    pciutils
-  ];
-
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
-  # Fix output directory
-  postInstall = ''
-    mkdir $out/lib/obs-plugins
-    mv $out/lib/obs-vaapi.so $out/lib/obs-plugins/
-  '';
-
-  meta = {
-    description = "OBS Studio VAAPI support via GStreamer";
-    homepage = "https://github.com/fzwoch/obs-vaapi";
-    changelog = "https://github.com/fzwoch/obs-vaapi/releases/tag/${version}";
-    maintainers = with lib.maintainers; [
-      ahuzik
-      pedrohlc
-    ];
-    license = lib.licenses.gpl2Plus;
-    inherit (obs-studio.meta) platforms;
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix
new file mode 100644
index 000000000000..840c5a50ac76
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vaapi/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gst_all_1,
+  pciutils,
+  pkg-config,
+  meson,
+  ninja,
+  obs-studio,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obs-vaapi";
+  version = "0.4.2";
+
+  src = fetchFromGitHub {
+    owner = "fzwoch";
+    repo = "obs-vaapi";
+    rev = version;
+    hash = "sha256-ykiLsHL3hoe0ibxMxp4zrqeSeQfgnJfNg7Yb5i9HDJQ=";
+  };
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
+    pciutils
+  ];
+
+  # - We need "getLib" instead of default derivation, otherwise it brings gstreamer-bin;
+  # - without gst-plugins-base it won't even show proper errors in logs;
+  # - Without gst-plugins-bad it won't find element "vapostproc";
+  # Tip: "could not link appsrc to videoconvert1" can mean a lot of things, enable GST_DEBUG=2 for help.
+  passthru.obsWrapperArguments =
+    let
+      gstreamerHook =
+        package: "--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : ${lib.getLib package}/lib/gstreamer-1.0";
+    in
+    with gst_all_1;
+    map gstreamerHook [
+      gstreamer
+      gst-plugins-base
+      gst-plugins-bad
+    ];
+
+  # Fix output directory
+  postInstall = ''
+    mkdir $out/lib/obs-plugins
+    mv $out/lib/obs-vaapi.so $out/lib/obs-plugins/
+  '';
+
+  meta = {
+    description = "OBS Studio VAAPI support via GStreamer";
+    homepage = "https://github.com/fzwoch/obs-vaapi";
+    changelog = "https://github.com/fzwoch/obs-vaapi/releases/tag/${version}";
+    maintainers = with lib.maintainers; [
+      ahuzik
+      pedrohlc
+    ];
+    license = lib.licenses.gpl2Plus;
+    inherit (obs-studio.meta) platforms;
+  };
+}
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
index a77779df1335..735c8f1580ca 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vertical-canvas.nix
@@ -5,7 +5,7 @@
   cmake,
   curl,
   obs-studio,
-  qtbase,
+  qt6,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     curl
     obs-studio
-    qtbase
+    qt6.qtbase
   ];
 
   cmakeFlags = [
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
index f04d28bf9f66..a1d3e122a61c 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
@@ -16,8 +16,11 @@
   vulkan-headers,
   vulkan-loader,
   libGL,
-  obs-vkcapture32,
+  pkgsi686Linux,
 }:
+let
+  obs-vkcapture32 = pkgsi686Linux.obs-studio-plugins.obs-vkcapture;
+in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-vkcapture";
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix
deleted file mode 100644
index c42e363cc7e9..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-  pkg-config,
-  qtbase,
-  nix-update-script,
-}:
-stdenv.mkDerivation (finalAttr: {
-  pname = "obs-wayland-hotkeys";
-  version = "1.1.1";
-
-  src = fetchFromGitHub {
-    owner = "leia-uwu";
-    repo = "obs-wayland-hotkeys";
-    tag = "v${finalAttr.version}";
-    hash = "sha256-m/AW2glyxJLPWcptZYbZ9Befm4gNmD1V3JDC8hjKtkA=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    obs-studio
-    qtbase
-  ];
-
-  dontWrapQtApps = true;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "OBS Studio plugin to integrate OBS hotkeys with the Wayland global shortcuts portal";
-    homepage = "https://github.com/leia-uwu/obs-wayland-hotkeys";
-    maintainers = with lib.maintainers; [ terrorw0lf ];
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/package.nix
new file mode 100644
index 000000000000..d6306767d5d5
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/obs-wayland-hotkeys/package.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  pkg-config,
+  qt6,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttr: {
+  pname = "obs-wayland-hotkeys";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "leia-uwu";
+    repo = "obs-wayland-hotkeys";
+    tag = "v${finalAttr.version}";
+    hash = "sha256-m/AW2glyxJLPWcptZYbZ9Befm4gNmD1V3JDC8hjKtkA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    obs-studio
+    qt6.qtbase
+  ];
+
+  dontWrapQtApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "OBS Studio plugin to integrate OBS hotkeys with the Wayland global shortcuts portal";
+    homepage = "https://github.com/leia-uwu/obs-wayland-hotkeys";
+    maintainers = with lib.maintainers; [ terrorw0lf ];
+    license = lib.licenses.gpl2;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix b/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix
index 8bf98ce01875..532742f3a1b0 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-websocket.nix
@@ -5,7 +5,7 @@
   cmake,
   asio,
   obs-studio,
-  qtbase,
+  qt6,
   websocketpp,
 }:
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     asio
     obs-studio
-    qtbase
+    qt6.qtbase
     websocketpp
   ];
 
diff --git a/pkgs/applications/video/obs-studio/plugins/waveform/default.nix b/pkgs/applications/video/obs-studio/plugins/waveform/default.nix
deleted file mode 100644
index 00da28e8e36d..000000000000
--- a/pkgs/applications/video/obs-studio/plugins/waveform/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  obs-studio,
-  pkg-config,
-  fftwFloat,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "waveform";
-  version = "1.8.1";
-
-  src = fetchFromGitHub {
-    fetchSubmodules = true;
-    owner = "phandasm";
-    repo = "waveform";
-    rev = "v${version}";
-    hash = "sha256-Bg1n1yV4JzNFEXFNayNa1exsSZhmRJ0RLHDjLWmqGZE=";
-  };
-
-  postPatch = ''
-    substituteInPlace \
-      src/source.hpp src/source.cpp src/source_generic.cpp \
-      src/source_avx2.cpp src/source_avx.cpp \
-      --replace circlebuf deque
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  postFixup = ''
-    mkdir -p $out/lib $out/share/obs/obs-plugins
-    mv $out/${pname}/bin/64bit $out/lib/obs-plugins
-    mv $out/${pname}/data $out/share/obs/obs-plugins/${pname}
-    rm -rf $out/${pname}
-  '';
-
-  buildInputs = [
-    obs-studio
-    fftwFloat
-  ];
-
-  meta = {
-    description = "Audio spectral analysis plugin for OBS";
-    homepage = "https://github.com/phandasm/waveform";
-    maintainers = with lib.maintainers; [ matthewcroughan ];
-    license = lib.licenses.gpl3;
-    # Hard coded x86_64 support
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/applications/video/obs-studio/plugins/waveform/package.nix b/pkgs/applications/video/obs-studio/plugins/waveform/package.nix
new file mode 100644
index 000000000000..00da28e8e36d
--- /dev/null
+++ b/pkgs/applications/video/obs-studio/plugins/waveform/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  obs-studio,
+  pkg-config,
+  fftwFloat,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "waveform";
+  version = "1.8.1";
+
+  src = fetchFromGitHub {
+    fetchSubmodules = true;
+    owner = "phandasm";
+    repo = "waveform";
+    rev = "v${version}";
+    hash = "sha256-Bg1n1yV4JzNFEXFNayNa1exsSZhmRJ0RLHDjLWmqGZE=";
+  };
+
+  postPatch = ''
+    substituteInPlace \
+      src/source.hpp src/source.cpp src/source_generic.cpp \
+      src/source_avx2.cpp src/source_avx.cpp \
+      --replace circlebuf deque
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  postFixup = ''
+    mkdir -p $out/lib $out/share/obs/obs-plugins
+    mv $out/${pname}/bin/64bit $out/lib/obs-plugins
+    mv $out/${pname}/data $out/share/obs/obs-plugins/${pname}
+    rm -rf $out/${pname}
+  '';
+
+  buildInputs = [
+    obs-studio
+    fftwFloat
+  ];
+
+  meta = {
+    description = "Audio spectral analysis plugin for OBS";
+    homepage = "https://github.com/phandasm/waveform";
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    license = lib.licenses.gpl3;
+    # Hard coded x86_64 support
+    platforms = [ "x86_64-linux" ];
+  };
+}
