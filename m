From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gst_all_1.*: move to top level
Date: Mon, 16 Nov 2026 03:02:59 +0000
Message-ID: <588864.patch.86978761f20f@nixpkgs.nixlore.dev>
In-Reply-To: <588864@nixpkgs.nixlore.dev>
References: <588864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588864/commits/86978761f20fc3c2ad0508796fbee06ef3b40277
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this leaves an alias behind and also doesn't change any references in the tree
the treewide renaming and package set deprecation will be done in a later commit

this shouldn't create any rebuilds
---
 pkgs/by-name/gs/gst-devtools/package.nix      | 139 ++++++
 .../gs/gst-editing-services/package.nix       | 100 ++++
 pkgs/by-name/gs/gst-libav/package.nix         |  80 ++++
 .../gs/gst-plugins-bad/fix-paths.patch        |  48 ++
 pkgs/by-name/gs/gst-plugins-bad/package.nix   | 448 ++++++++++++++++++
 pkgs/by-name/gs/gst-plugins-base/package.nix  | 245 ++++++++++
 pkgs/by-name/gs/gst-plugins-good/package.nix  | 313 ++++++++++++
 .../gs/gst-plugins-good/souploader.diff       |  13 +
 .../gs/gst-plugins-rs/doctest-fixes.patch     |  98 ++++
 pkgs/by-name/gs/gst-plugins-rs/package.nix    | 367 ++++++++++++++
 pkgs/by-name/gs/gst-plugins-ugly/package.nix  | 131 +++++
 pkgs/by-name/gs/gst-rtsp-server/package.nix   |  91 ++++
 pkgs/by-name/gs/gstreamer/package.nix         | 184 +++++++
 pkgs/by-name/gs/gstreamer/setup-hook.sh       |   8 +
 pkgs/by-name/gs/gstreamermm/package.nix       |  74 +++
 .../libraries/gstreamer/bad/default.nix       | 448 ------------------
 .../libraries/gstreamer/bad/fix-paths.patch   |  48 --
 .../libraries/gstreamer/base/default.nix      | 245 ----------
 .../libraries/gstreamer/core/default.nix      | 184 -------
 .../libraries/gstreamer/core/setup-hook.sh    |   8 -
 .../libraries/gstreamer/default.nix           |  77 ++-
 .../libraries/gstreamer/devtools/default.nix  | 139 ------
 .../libraries/gstreamer/ges/default.nix       | 100 ----
 .../libraries/gstreamer/good/default.nix      | 313 ------------
 .../libraries/gstreamer/good/souploader.diff  |  13 -
 .../gstreamer/gstreamermm/default.nix         |  74 ---
 .../gstreamer/icamerasrc/default.nix          |   4 +-
 .../libraries/gstreamer/libav/default.nix     |  80 ----
 .../libraries/gstreamer/rs/default.nix        | 367 --------------
 .../gstreamer/rs/doctest-fixes.patch          |  98 ----
 .../gstreamer/rtsp-server/default.nix         |  91 ----
 .../libraries/gstreamer/ugly/default.nix      | 131 -----
 pkgs/top-level/all-packages.nix               |  25 +
 33 files changed, 2400 insertions(+), 2384 deletions(-)
 create mode 100644 pkgs/by-name/gs/gst-devtools/package.nix
 create mode 100644 pkgs/by-name/gs/gst-editing-services/package.nix
 create mode 100644 pkgs/by-name/gs/gst-libav/package.nix
 create mode 100644 pkgs/by-name/gs/gst-plugins-bad/fix-paths.patch
 create mode 100644 pkgs/by-name/gs/gst-plugins-bad/package.nix
 create mode 100644 pkgs/by-name/gs/gst-plugins-base/package.nix
 create mode 100644 pkgs/by-name/gs/gst-plugins-good/package.nix
 create mode 100644 pkgs/by-name/gs/gst-plugins-good/souploader.diff
 create mode 100644 pkgs/by-name/gs/gst-plugins-rs/doctest-fixes.patch
 create mode 100644 pkgs/by-name/gs/gst-plugins-rs/package.nix
 create mode 100644 pkgs/by-name/gs/gst-plugins-ugly/package.nix
 create mode 100644 pkgs/by-name/gs/gst-rtsp-server/package.nix
 create mode 100644 pkgs/by-name/gs/gstreamer/package.nix
 create mode 100644 pkgs/by-name/gs/gstreamer/setup-hook.sh
 create mode 100644 pkgs/by-name/gs/gstreamermm/package.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/bad/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/bad/fix-paths.patch
 delete mode 100644 pkgs/development/libraries/gstreamer/base/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/core/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/core/setup-hook.sh
 delete mode 100644 pkgs/development/libraries/gstreamer/devtools/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/ges/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/good/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/good/souploader.diff
 delete mode 100644 pkgs/development/libraries/gstreamer/gstreamermm/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/libav/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/rs/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/rs/doctest-fixes.patch
 delete mode 100644 pkgs/development/libraries/gstreamer/rtsp-server/default.nix
 delete mode 100644 pkgs/development/libraries/gstreamer/ugly/default.nix

diff --git a/pkgs/by-name/gs/gst-devtools/package.nix b/pkgs/by-name/gs/gst-devtools/package.nix
new file mode 100644
index 000000000000..cb156962d183
--- /dev/null
+++ b/pkgs/by-name/gs/gst-devtools/package.nix
@@ -0,0 +1,139 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cairo,
+  meson,
+  ninja,
+  pkg-config,
+  gstreamer,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-rtsp-server,
+  python3,
+  gobject-introspection,
+  rustPlatform,
+  rustc,
+  cargo,
+  json-glib,
+  zstd,
+  # Checks meson.is_cross_build(), so even canExecute isn't enough.
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  hotdoc,
+  directoryListingUpdater,
+  _experimental-update-script-combinators,
+  common-updater-scripts,
+  apple-sdk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gst-devtools";
+  version = "1.28.8";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "https://gstreamer.freedesktop.org/src/gst-devtools/gst-devtools-${finalAttrs.version}.tar.xz";
+    hash = "sha256-qFJ1+R5CGuVcjsCHeUWaP5P2INKswltuZyPvQ1c8a6U=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      src
+      cargoRoot
+      ;
+    name = "gst-devtools-${finalAttrs.version}";
+    hash = "sha256-5VYzDwAMyVN2HR/sS8rCwTR7UW/tt60AS7wZMjx+w74=";
+  };
+
+  separateDebugInfo = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
+  ]
+  ++ lib.optionals enableDocumentation [
+    hotdoc
+  ];
+
+  buildInputs = [
+    cairo
+    python3
+    json-glib
+    zstd
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+    apple-sdk
+  ];
+
+  propagatedBuildInputs = [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-bad
+    gst-rtsp-server
+  ];
+
+  mesonFlags = [
+    (lib.mesonEnable "doc" enableDocumentation)
+    # dots-viewer requires nix 0.23.2, which is too old to build on loongarch64
+    (lib.mesonEnable "dots_viewer" (!stdenv.hostPlatform.isLoongArch64))
+  ];
+
+  cargoRoot = "dots-viewer";
+
+  passthru = {
+    updateScript =
+      let
+        updateSource = directoryListingUpdater { odd-unstable = true; };
+
+        updateLockfile = {
+          command = [
+            "sh"
+            "-c"
+            ''
+              PATH=${
+                lib.makeBinPath [
+                  common-updater-scripts
+                ]
+              }
+              update-source-version gst-devtools --ignore-same-version --source-key=cargoDeps.vendorStaging > /dev/null
+            ''
+          ];
+          # Experimental feature: do not copy!
+          supportedFeatures = [ "silent" ];
+        };
+      in
+      _experimental-update-script-combinators.sequence [
+        updateSource
+        updateLockfile
+      ];
+  };
+
+  preFixup = ''
+    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
+  '';
+
+  meta = {
+    description = "Integration testing infrastructure for the GStreamer framework";
+    homepage = "https://gstreamer.freedesktop.org";
+    license = lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
+    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
+  };
+})
diff --git a/pkgs/by-name/gs/gst-editing-services/package.nix b/pkgs/by-name/gs/gst-editing-services/package.nix
new file mode 100644
index 000000000000..509e1ec181b7
--- /dev/null
+++ b/pkgs/by-name/gs/gst-editing-services/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  bash-completion,
+  gst-plugins-base,
+  gst-plugins-bad,
+  gst-devtools,
+  libxml2,
+  flex,
+  gettext,
+  gobject-introspection,
+  # for passthru.gstreamerCpeParts
+  gstreamer,
+  # Checks meson.is_cross_build(), so even canExecute isn't enough.
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  hotdoc,
+  directoryListingUpdater,
+  apple-sdk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gst-editing-services";
+  version = "1.28.8";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "https://gstreamer.freedesktop.org/src/gst-editing-services/gst-editing-services-${finalAttrs.version}.tar.xz";
+    hash = "sha256-TZPSMJt9AVKc1eM3X5m/fmnC4yz1nORTOzGlxxGbm1g=";
+  };
+
+  separateDebugInfo = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext
+    gobject-introspection
+    python3
+    flex
+  ]
+  ++ lib.optionals enableDocumentation [
+    hotdoc
+  ];
+
+  buildInputs = [
+    bash-completion
+    libxml2
+    gst-devtools
+    python3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+  ];
+
+  propagatedBuildInputs = [
+    gst-plugins-base
+    gst-plugins-bad
+  ];
+
+  mesonFlags = [
+    (lib.mesonEnable "doc" enableDocumentation)
+    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
+  ];
+
+  postPatch = ''
+    patchShebangs \
+      scripts/extract-release-date-from-doap-file.py
+  '';
+
+  preFixup = ''
+    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
+  '';
+
+  passthru = {
+    updateScript = directoryListingUpdater { odd-unstable = true; };
+  };
+
+  meta = {
+    description = "Library for creation of audio/video non-linear editors";
+    mainProgram = "ges-launch-1.0";
+    homepage = "https://gstreamer.freedesktop.org";
+    license = lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
+    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
+  };
+})
diff --git a/pkgs/by-name/gs/gst-libav/package.nix b/pkgs/by-name/gs/gst-libav/package.nix
new file mode 100644
index 000000000000..230908466b2e
--- /dev/null
+++ b/pkgs/by-name/gs/gst-libav/package.nix
@@ -0,0 +1,80 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  gstreamer,
+  gst-plugins-base,
+  gettext,
+  ffmpeg-headless,
+  # Checks meson.is_cross_build(), so even canExecute isn't enough.
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  hotdoc,
+  directoryListingUpdater,
+  apple-sdk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gst-libav";
+  version = "1.28.8";
+
+  src = fetchurl {
+    url = "https://gstreamer.freedesktop.org/src/gst-libav/gst-libav-${finalAttrs.version}.tar.xz";
+    hash = "sha256-mK09f4kyxJXiaHCJA/HDOI1fJqDbNHJ6n4Ye4jtyQXc=";
+  };
+
+  separateDebugInfo = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gettext
+    pkg-config
+    python3
+  ]
+  ++ lib.optionals enableDocumentation [
+    hotdoc
+  ];
+
+  buildInputs = [
+    gstreamer
+    gst-plugins-base
+    ffmpeg-headless
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+  ];
+
+  mesonFlags = lib.mapAttrsToList lib.mesonEnable {
+    doc = enableDocumentation;
+    tests = finalAttrs.finalPackage.doCheck;
+  };
+
+  postPatch = ''
+    patchShebangs \
+      scripts/extract-release-date-from-doap-file.py
+  '';
+
+  preFixup = ''
+    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
+  '';
+
+  passthru = {
+    updateScript = directoryListingUpdater { odd-unstable = true; };
+  };
+
+  meta = {
+    description = "FFmpeg plugin for GStreamer";
+    homepage = "https://gstreamer.freedesktop.org";
+    license = lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
+    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
+  };
+})
diff --git a/pkgs/by-name/gs/gst-plugins-bad/fix-paths.patch b/pkgs/by-name/gs/gst-plugins-bad/fix-paths.patch
new file mode 100644
index 000000000000..207ed16aa0b0
--- /dev/null
+++ b/pkgs/by-name/gs/gst-plugins-bad/fix-paths.patch
@@ -0,0 +1,48 @@
+diff --git a/gst-libs/gst/cuda/gstcudaloader.cpp b/gst-libs/gst/cuda/gstcudaloader.cpp
+index 11718b8..d4144c1 100644
+--- a/gst-libs/gst/cuda/gstcudaloader.cpp
++++ b/gst-libs/gst/cuda/gstcudaloader.cpp
+@@ -229,6 +229,11 @@ gst_cuda_load_library_once_func (void)
+       "CUDA plugin loader");
+ 
+   module = g_module_open (filename, G_MODULE_BIND_LAZY);
++
++  if (module == nullptr) {
++    module = g_module_open ("@driverLink@/lib/" CUDA_LIBNAME, G_MODULE_BIND_LAZY);
++  }
++
+   if (module == nullptr) {
+     GST_WARNING ("Could not open library %s, %s", filename, g_module_error ());
+     return;
+diff --git a/sys/nvcodec/gstcuvidloader.c b/sys/nvcodec/gstcuvidloader.c
+index c51a428..ea0e1b5 100644
+--- a/sys/nvcodec/gstcuvidloader.c
++++ b/sys/nvcodec/gstcuvidloader.c
+@@ -87,6 +87,11 @@ gst_cuvid_load_library (guint api_major_ver, guint api_minor_ver)
+     return TRUE;
+ 
+   module = g_module_open (filename, G_MODULE_BIND_LAZY);
++
++  if (module == NULL) {
++    module = g_module_open ("@driverLink@/lib/" NVCUVID_LIBNAME, G_MODULE_BIND_LAZY);
++  }
++
+   if (module == NULL) {
+     GST_WARNING ("Could not open library %s, %s", filename, g_module_error ());
+     return FALSE;
+diff --git a/sys/nvcodec/gstnvenc.c b/sys/nvcodec/gstnvenc.c
+index c65c85a..57232bb 100644
+--- a/sys/nvcodec/gstnvenc.c
++++ b/sys/nvcodec/gstnvenc.c
+@@ -919,6 +919,11 @@ gst_nvenc_load_library (guint * api_major_ver, guint * api_minor_ver)
+   };
+ 
+   module = g_module_open (NVENC_LIBRARY_NAME, G_MODULE_BIND_LAZY);
++
++  if (module == NULL) {
++    module = g_module_open ("@driverLink@/lib/" NVENC_LIBRARY_NAME, G_MODULE_BIND_LAZY);
++  }
++
+   if (module == NULL) {
+     GST_WARNING ("Could not open library %s, %s",
+         NVENC_LIBRARY_NAME, g_module_error ());
diff --git a/pkgs/by-name/gs/gst-plugins-bad/package.nix b/pkgs/by-name/gs/gst-plugins-bad/package.nix
new file mode 100644
index 000000000000..afc2f15d2800
--- /dev/null
+++ b/pkgs/by-name/gs/gst-plugins-bad/package.nix
@@ -0,0 +1,448 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  replaceVars,
+  meson,
+  ninja,
+  gettext,
+  pkg-config,
+  python3,
+  gst-plugins-base,
+  orc,
+  gstreamer,
+  gobject-introspection,
+  wayland-scanner,
+  enableZbar ? false,
+  faacSupport ? false,
+  faac,
+  opencvSupport ? false,
+  opencv4,
+  faad2,
+  # Enabling lcevcdecoder currently causes issues when attempting to decode regular h264 data
+  # warning: No decoder available for type 'video/x-h264, stream-format=(string)avc, [...], lcevc=(boolean)false, [...]
+  lcevcdecSupport ? false,
+  lcevcdec,
+  ldacbtSupport ? lib.meta.availableOn stdenv.hostPlatform ldacbt,
+  ldacbt,
+  liblc3,
+  libass,
+  lrdf,
+  ladspa-header,
+  lcms2,
+  libnice,
+  webrtcAudioProcessingSupport ? lib.meta.availableOn stdenv.hostPlatform webrtc-audio-processing_1,
+  webrtc-audio-processing_1,
+  lilv,
+  lv2,
+  serd,
+  sord,
+  sratom,
+  libbs2b,
+  libmodplug,
+  libmpeg2,
+  libmicrodns,
+  openjpeg,
+  libopus,
+  librsvg,
+  bluez,
+  chromaprint,
+  curl,
+  fdk_aac,
+  flite,
+  gsm,
+  json-glib,
+  ajaSupport ? lib.meta.availableOn stdenv.hostPlatform libajantv2,
+  libajantv2,
+  libaom,
+  libdc1394,
+  libde265,
+  libdrm,
+  libdvdnav,
+  libdvdread,
+  libgudev,
+  qrencode,
+  libsndfile,
+  libusb1,
+  neon,
+  openal,
+  openexr,
+  openh264Support ? lib.meta.availableOn stdenv.hostPlatform openh264,
+  openh264,
+  libopenmpt,
+  pango,
+  rtmpdump,
+  sbc,
+  soundtouch,
+  spandsp,
+  srtp,
+  zbar,
+  wayland-protocols,
+  wildmidi,
+  svt-av1,
+  fluidsynth,
+  libva,
+  wayland,
+  libwebp,
+  gnutls,
+  mjpegtools,
+  libGL,
+  addDriverRunpath,
+  gtk3,
+  libintl,
+  game-music-emu,
+  openssl,
+  x265,
+  libxml2,
+  srt,
+  vo-aacenc,
+  libfreeaptx,
+  zxing-cpp,
+  usrsctp,
+  directoryListingUpdater,
+  enableGplPlugins ? true,
+  bluezSupport ? stdenv.hostPlatform.isLinux,
+  # Causes every application using GstDeviceMonitor to send mDNS queries every 2 seconds
+  microdnsSupport ? false,
+  # Checks meson.is_cross_build(), so even canExecute isn't enough.
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  hotdoc,
+  # causes gtk4 to depend on gtk3 and makes little sense
+  guiSupport ? false,
+  gst-plugins-bad,
+  apple-sdk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gst-plugins-bad";
+  version = "1.28.8";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "https://gstreamer.freedesktop.org/src/gst-plugins-bad/gst-plugins-bad-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Zw2Ii96CQlebDY6R9gzzN6p74gynwxXr+91uWpIY0QQ=";
+  };
+
+  patches = [
+    # Add fallback paths for nvidia userspace libraries
+    (replaceVars ./fix-paths.patch {
+      inherit (addDriverRunpath) driverLink;
+    })
+  ];
+
+  separateDebugInfo = true;
+
+  __structuredAttrs = true;
+  # Argument list too long
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    orc # for orcc
+    python3
+    gettext
+    gstreamer # for gst-tester-1.0
+    gobject-introspection
+  ]
+  ++ lib.optionals enableDocumentation [
+    hotdoc
+  ]
+  ++ lib.optionals (gst-plugins-base.waylandEnabled && stdenv.hostPlatform.isLinux) [
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    gst-plugins-base
+    orc
+    json-glib
+    lcms2
+    liblc3
+    libass
+    libbs2b
+    libmodplug
+    openjpeg
+    libopenmpt
+    libopus
+    librsvg
+    curl.dev
+    fdk_aac
+    gsm
+    libaom
+    libdc1394
+    libde265
+    libdvdnav
+    libdvdread
+    libnice
+    qrencode
+    libsndfile
+    libusb1
+    neon
+    openal
+    openexr
+    rtmpdump
+    pango
+    soundtouch
+    srtp
+    fluidsynth
+    libwebp
+    gnutls
+    game-music-emu
+    openssl
+    libxml2
+    libintl
+    srt
+    vo-aacenc
+    libfreeaptx
+    zxing-cpp
+    usrsctp
+    wildmidi
+    svt-av1
+  ]
+  ++ lib.optionals opencvSupport [
+    opencv4
+  ]
+  ++ lib.optionals enableZbar [
+    zbar
+  ]
+  ++ lib.optionals faacSupport [
+    faac
+  ]
+  ++ lib.optionals enableGplPlugins [
+    libmpeg2
+    mjpegtools
+    faad2
+    x265
+  ]
+  ++ lib.optionals bluezSupport [
+    bluez
+  ]
+  ++ lib.optionals microdnsSupport [
+    libmicrodns
+  ]
+  ++ lib.optionals openh264Support [
+    openh264
+  ]
+  ++ lib.optionals ajaSupport [
+    libajantv2
+  ]
+  ++ lib.optionals (gst-plugins-base.waylandEnabled && stdenv.hostPlatform.isLinux) [
+    libva # vaapi requires libva -> libdrm -> libpciaccess, which is Linux-only in nixpkgs
+    wayland
+    wayland-protocols
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    # TODO: mjpegtools uint64_t is not compatible with guint64 on Darwin
+    mjpegtools
+
+    chromaprint
+    flite
+    libdrm
+    libgudev
+    sbc
+    spandsp
+
+    # ladspa plug-in
+    ladspa-header
+    lrdf # TODO: make build on Darwin
+
+    # lv2 plug-in
+    lilv
+    lv2
+    serd
+    sord
+    sratom
+
+    libGL
+  ]
+  ++ lib.optionals guiSupport [
+    gtk3
+  ]
+  ++ lib.optionals lcevcdecSupport [
+    lcevcdec
+  ]
+  ++ lib.optionals ldacbtSupport [
+    ldacbt
+  ]
+  ++ lib.optionals webrtcAudioProcessingSupport [
+    webrtc-audio-processing_1
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+  ];
+
+  mesonFlags = [
+    "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
+    "-Dglib_debug=disabled" # cast checks should be disabled on stable releases
+
+    "-Damfcodec=disabled" # Windows-only
+    "-Dandroidmedia=disabled" # Requires Android system.
+    "-Davtp=disabled"
+    "-Dcuda-nvmm=disabled"
+    "-Ddirectshow=disabled" # Windows-only
+    "-Dqt6d3d11=disabled" # Windows-only
+    "-Ddts=disabled" # required `libdca` library not packaged in nixpkgs as of writing, and marked as "BIG FAT WARNING: libdca is still in early development"
+    "-Dzbar=${if enableZbar then "enabled" else "disabled"}"
+    "-Dfaac=${if faacSupport then "enabled" else "disabled"}"
+    "-Diqa=disabled" # required `dssim` library not packaging in nixpkgs as of writing, also this is AGPL so update license when adding support
+    "-Dlcevcencoder=disabled" # not packaged in nixpkgs as of writing
+    "-Dmagicleap=disabled" # required `ml_audio` library not packaged in nixpkgs as of writing
+    "-Dmsdk=disabled" # not packaged in nixpkgs as of writing / no Windows support
+    # As of writing, with `libmpcdec` in `buildInputs` we get
+    #   "Could not find libmpcdec header files, but Musepack was enabled via options"
+    # This is likely because nixpkgs has the header in libmpc/mpcdec.h
+    # instead of mpc/mpcdec.h, like Arch does. The situation is not trivial.
+    # There are apparently 2 things called `libmpcdec` from the same author:
+    #   * http://svn.musepack.net/libmpcdec/trunk/src/
+    #   * http://svn.musepack.net/libmpc/trunk/include/mpc/
+    # Fixing it likely requires to first figure out with upstream which one
+    # is needed, and then patching upstream to find it (though it probably
+    # already works on Arch?).
+    "-Dmusepack=disabled"
+    "-Dnvcomp=disabled"
+    "-Dnvdswrapper=disabled"
+    "-Dopenni2=disabled" # not packaged in nixpkgs as of writing
+    "-Dopensles=disabled" # not packaged in nixpkgs as of writing
+    "-Dsvthevcenc=disabled" # required `SvtHevcEnc` library not packaged in nixpkgs as of writing
+    "-Dsvtjpegxs=disabled" # not packaged in nixpkgs as of writing
+    "-Dteletext=disabled" # required `zvbi` library not packaged in nixpkgs as of writing
+    "-Dtinyalsa=disabled" # not packaged in nixpkgs as of writing
+    "-Dvoamrwbenc=disabled" # required `vo-amrwbenc` library not packaged in nixpkgs as of writing
+    "-Dvulkan=disabled" # Linux-only, and we haven't figured out yet which of the vulkan nixpkgs it needs
+    "-Dwasapi=disabled" # not packaged in nixpkgs as of writing / no Windows support
+    "-Dwasapi2=disabled" # not packaged in nixpkgs as of writing / no Windows support
+    "-Dwpe=disabled" # required `wpe-webkit` library not packaged in nixpkgs as of writing
+    "-Dwpe2=disabled"
+    "-Dgs=disabled" # depends on `google-cloud-cpp`
+    "-Donnx=disabled" # depends on `libonnxruntime` not packaged in nixpkgs as of writing
+    "-Dopenaptx=enabled" # since gstreamer-1.20.1 `libfreeaptx` is supported for circumventing the dubious license conflict with `libopenaptx`
+    "-Dopencv=${if opencvSupport then "enabled" else "disabled"}" # Reduces rebuild size when `config.cudaSupport = true`
+    "-Daja=${if ajaSupport then "enabled" else "disabled"}"
+    "-Dmicrodns=${if microdnsSupport then "enabled" else "disabled"}"
+    "-Dbluez=${if bluezSupport then "enabled" else "disabled"}"
+    (lib.mesonEnable "openh264" openh264Support)
+    (lib.mesonEnable "doc" enableDocumentation)
+    (lib.mesonEnable "directfb" false)
+    (lib.mesonEnable "lcevcdecoder" lcevcdecSupport)
+    (lib.mesonEnable "ldac" ldacbtSupport)
+    (lib.mesonEnable "webrtcdsp" webrtcAudioProcessingSupport)
+    (lib.mesonEnable "isac" webrtcAudioProcessingSupport)
+  ]
+  ++ lib.mapAttrsToList lib.mesonEnable {
+    mpeghdec = false; # mpeghdec not packaged
+    tflite = false;
+  }
+  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
+    "-Ddoc=disabled" # needs gstcuda to be enabled which is Linux-only
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isLinux || !stdenv.hostPlatform.isx86) [
+    "-Dnvcodec=disabled" # Linux-only, broken on non-x86
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isLinux || !gst-plugins-base.waylandEnabled) [
+    "-Dva=disabled" # see comment on `libva` in `buildInputs`
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-Daja=disabled"
+    "-Dchromaprint=disabled"
+    "-Dflite=disabled"
+    "-Dkms=disabled" # renders to libdrm output
+    "-Dlv2=disabled"
+    "-Dsbc=disabled"
+    "-Dspandsp=disabled"
+    "-Ddvb=disabled"
+    "-Dfbdev=disabled"
+    "-Duvcgadget=disabled" # requires gudev
+    "-Duvch264=disabled" # requires gudev
+    "-Dv4l2codecs=disabled" # requires gudev
+    "-Dladspa=disabled" # requires lrdf
+  ]
+  ++
+    lib.optionals
+      (!stdenv.hostPlatform.isLinux || !stdenv.hostPlatform.isx86_64 || !gst-plugins-base.waylandEnabled)
+      [
+        "-Dqsv=disabled" # Linux (and Windows) x86 only, makes va required
+      ]
+  ++ lib.optionals (!gst-plugins-base.glEnabled) [
+    "-Dgl=disabled"
+  ]
+  ++ lib.optionals (!guiSupport) [
+    "-Dgtk3=disabled" # Wayland-based GTK sink
+  ]
+  ++ lib.optionals (!gst-plugins-base.waylandEnabled) [
+    "-Dwayland=disabled"
+  ]
+  ++ lib.optionals (!gst-plugins-base.glEnabled) [
+    # `applemedia/videotexturecache.h` requires `gst/gl/gl.h`,
+    # but its meson build system does not declare the dependency.
+    "-Dapplemedia=disabled"
+  ]
+  ++ (
+    if enableGplPlugins then
+      [
+        "-Dgpl=enabled"
+      ]
+    else
+      [
+        "-Ddts=disabled"
+        "-Dfaad=disabled"
+        "-Diqa=disabled"
+        "-Dmpeg2enc=disabled"
+        "-Dmplex=disabled"
+        "-Dresindvd=disabled"
+        "-Dx265=disabled"
+      ]
+  );
+
+  postPatch = ''
+    patchShebangs \
+      scripts/extract-release-date-from-doap-file.py
+  '';
+
+  # This package has some `_("string literal")` string formats
+  # that trip up clang with format security enabled.
+  hardeningDisable = [ "format" ];
+
+  doCheck = false; # fails 20 out of 58 tests, expensive
+
+  preFixup = ''
+    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
+  '';
+
+  passthru = {
+    tests = {
+      full = gst-plugins-bad.override {
+        enableZbar = true;
+        faacSupport = true;
+        opencvSupport = true;
+      };
+
+      lgplOnly = gst-plugins-bad.override {
+        enableGplPlugins = false;
+      };
+    };
+
+    updateScript = directoryListingUpdater { odd-unstable = true; };
+  };
+
+  meta = {
+    description = "GStreamer Bad Plugins";
+    mainProgram = "gst-transcoder-1.0";
+    homepage = "https://gstreamer.freedesktop.org";
+    longDescription = ''
+      a set of plug-ins that aren't up to par compared to the
+      rest.  They might be close to being good quality, but they're missing
+      something - be it a good code review, some documentation, a set of tests,
+      a real live maintainer, or some actual wide use.
+    '';
+    license = if enableGplPlugins then lib.licenses.gpl2Plus else lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
+    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
+  };
+})
diff --git a/pkgs/by-name/gs/gst-plugins-base/package.nix b/pkgs/by-name/gs/gst-plugins-base/package.nix
new file mode 100644
index 000000000000..01cd296078e3
--- /dev/null
+++ b/pkgs/by-name/gs/gst-plugins-base/package.nix
@@ -0,0 +1,245 @@
+{
+  stdenv,
+  fetchurl,
+  lib,
+  pkg-config,
+  meson,
+  ninja,
+  gettext,
+  python3,
+  gstreamer,
+  graphene,
+  orc,
+  pango,
+  libtheora,
+  libintl,
+  libopus,
+  isocodes,
+  libjpeg,
+  libpng,
+  libvorbis,
+  libGL,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  buildPackages,
+  gobject-introspection,
+  enableX11 ? stdenv.hostPlatform.isLinux,
+  libxext,
+  libxi,
+  libxv,
+  libdrm,
+  enableWayland ? stdenv.hostPlatform.isLinux,
+  wayland-scanner,
+  wayland,
+  wayland-protocols,
+  enableAlsa ? stdenv.hostPlatform.isLinux,
+  alsa-lib,
+  enableCocoa ? stdenv.hostPlatform.isDarwin,
+  enableGl ? (enableX11 || enableWayland || enableCocoa),
+  enableCdparanoia ? (!stdenv.hostPlatform.isDarwin),
+  cdparanoia,
+  glib,
+  testers,
+  # Checks meson.is_cross_build(), so even canExecute isn't enough.
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  hotdoc,
+  directoryListingUpdater,
+  apple-sdk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gst-plugins-base";
+  version = "1.28.8";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  separateDebugInfo = true;
+
+  src = fetchurl {
+    url = "https://gstreamer.freedesktop.org/src/gst-plugins-base/gst-plugins-base-${finalAttrs.version}.tar.xz";
+    hash = "sha256-recOM4H8uwJPHyCqnt6bVlSu7TnVvXCxqY9TAV5QERc=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  depsBuildBuild = [
+    pkg-config
+  ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+    gettext
+    orc
+    glib
+    gstreamer
+  ]
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+  ]
+  ++ lib.optionals enableDocumentation [
+    hotdoc
+  ]
+  ++ lib.optionals enableWayland [
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    graphene
+    orc
+    libtheora
+    libintl
+    libopus
+    isocodes
+    libpng
+    libjpeg
+    libvorbis
+    pango
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libdrm
+    libGL
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+  ]
+  ++ lib.optionals enableAlsa [
+    alsa-lib
+  ]
+  ++ lib.optionals enableX11 [
+    libxext
+    libxi
+    libxv
+  ]
+  ++ lib.optionals enableWayland [
+    wayland
+    wayland-protocols
+  ]
+  ++ lib.optional enableCdparanoia cdparanoia;
+
+  propagatedBuildInputs = [
+    gstreamer
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    libdrm
+  ];
+
+  mesonFlags =
+    let
+      # For a list of choices, see
+      # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/d529453528a5dd11c15eab788cce6676141134b7/subprojects/gst-plugins-base/meson.options#L14-1
+      # unsupported platforms: win32, winrt, android
+      # deprecated/ancient platforms: dispmanx, eagl
+      # TODO: should we add egl, surfaceless, viv-fb, gbm?
+      # (on Linux, autodiscovery would automatically add egl and surfaceless)
+      # 'egl', 'surfaceless', 'viv-fb', 'gbm',
+      enabledGlWinSys =
+        lib.optional enableX11 "x11"
+        ++ lib.optional enableWayland "wayland"
+        ++ lib.optional enableCocoa "cocoa";
+    in
+    lib.mapAttrsToList lib.mesonEnable {
+      orc = true;
+      orc-compiler = true;
+      nls = true;
+
+      glib_debug = false; # cast checks should be disabled on stable releases
+      examples = false; # requires many dependencies and probably not useful for our users
+      introspection = withIntrospection;
+      doc = enableDocumentation;
+
+      tests = finalAttrs.finalPackage.doCheck;
+
+      libvisual = false;
+      tremor = false; # unmaintained in nixpkgs, just use regular libvorbis instead
+      vorbis = true;
+
+      x11 = enableX11;
+      xi = enableX11;
+      xshm = enableX11;
+      xvideo = enableX11;
+
+      # TODO How to disable Wayland?
+      gl = enableGl;
+      alsa = enableAlsa;
+      cdparanoia = enableCdparanoia;
+      drm = !stdenv.hostPlatform.isDarwin;
+    }
+    ++ [ (lib.mesonOption "gl_winsys" (lib.concatStringsSep "," enabledGlWinSys)) ];
+
+  postPatch = ''
+    patchShebangs \
+      scripts/meson-pkg-config-file-fixup.py \
+      scripts/extract-release-date-from-doap-file.py
+  '';
+
+  # This package has some `_("string literal")` string formats
+  # that trip up clang with format security enabled.
+  hardeningDisable = [ "format" ];
+
+  doCheck = false; # fails, wants DRI access for OpenGL
+
+  preFixup = ''
+    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
+  '';
+
+  passthru = {
+    # Downstream `gst-*` packages depending on `gst-plugins-base`
+    # have meson build options like 'gl' etc. that depend
+    # on these features being built in `-base`.
+    # If they are not built here, then the downstream builds
+    # will fail, as they, too, use `-Dauto_features=enabled`
+    # which would enable these options unconditionally.
+    # That means we must communicate to these downstream packages
+    # if the `-base` enabled these options or not, so that
+    # the can enable/disable those features accordingly.
+    # The naming `*Enabled` vs `enable*` is intentional to
+    # distinguish inputs from outputs (what is to be built
+    # vs what was built) and to make them easier to search for.
+    glEnabled = enableGl;
+    waylandEnabled = enableWayland;
+
+    updateScript = directoryListingUpdater { odd-unstable = true; };
+
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
+  };
+
+  meta = {
+    description = "Base GStreamer plug-ins and helper libraries";
+    homepage = "https://gstreamer.freedesktop.org";
+    license = lib.licenses.lgpl2Plus;
+    pkgConfigModules = lib.map (m: "gstreamer-${m}-1.0") (
+      [
+        "allocators"
+        "app"
+        "audio"
+        "fft"
+        "pbutils"
+        "plugins-base"
+        "riff"
+        "rtp"
+        "rtsp"
+        "sdp"
+        "tag"
+      ]
+      ++ lib.optionals enableGl [
+        "gl"
+        "gl-egl"
+        "gl-prototypes"
+      ]
+      ++ lib.optional (enableGl && enableWayland) "gl-wayland"
+      ++ lib.optional (enableGl && enableX11) "gl-x11"
+    );
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
+    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
+  };
+})
diff --git a/pkgs/by-name/gs/gst-plugins-good/package.nix b/pkgs/by-name/gs/gst-plugins-good/package.nix
new file mode 100644
index 000000000000..6d671b4e1c1a
--- /dev/null
+++ b/pkgs/by-name/gs/gst-plugins-good/package.nix
@@ -0,0 +1,313 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  replaceVars,
+  meson,
+  nasm,
+  ninja,
+  pkg-config,
+  python3,
+  gst-plugins-base,
+  orc,
+  bzip2,
+  gettext,
+  libGL,
+  libv4l,
+  libdv,
+  libvpx,
+  libdrm,
+  speex,
+  opencore-amr,
+  flac,
+  taglib,
+  libshout,
+  cairo,
+  gdk-pixbuf,
+  libcaca,
+  libsoup_3,
+  libpulseaudio,
+  libintl,
+  libxml2,
+  lame,
+  mpg123,
+  twolame,
+  gtkSupport ? false,
+  gtk3,
+  qt5Support ? false,
+  qt5,
+  qt6Support ? false,
+  qt6,
+  raspiCameraSupport ? false,
+  libraspberrypi,
+  enableJack ? true,
+  libjack2,
+  enableX11 ? stdenv.hostPlatform.isLinux,
+  libxtst,
+  libxi,
+  libxfixes,
+  libxext,
+  libxdamage,
+  ncurses,
+  enableFireWire ? stdenv.hostPlatform.isLinux,
+  libavc1394,
+  libiec61883,
+  enableOSS ? stdenv.hostPlatform.isLinux,
+  enableWayland ? stdenv.hostPlatform.isLinux,
+  wayland,
+  wayland-protocols,
+  libgudev,
+  wavpack,
+  glib,
+  openssl,
+  # for passthru.gstreamerCpeParts
+  gstreamer,
+  # Checks meson.is_cross_build(), so even canExecute isn't enough.
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  hotdoc,
+  gst-plugins-good,
+  directoryListingUpdater,
+  apple-sdk,
+}:
+
+let
+  # MMAL is not supported on aarch64, see:
+  # https://github.com/raspberrypi/userland/issues/688
+  hostSupportsRaspiCamera = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch32;
+in
+
+assert raspiCameraSupport -> hostSupportsRaspiCamera;
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gst-plugins-good";
+  version = "1.28.8";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "https://gstreamer.freedesktop.org/src/gst-plugins-good/gst-plugins-good-${finalAttrs.version}.tar.xz";
+    hash = "sha256-p2cO2QDT0DvnRNJcGHOyOYlumoLObRf4/rxv/7rulSE=";
+  };
+
+  patches = [
+    # dlopen libsoup_3 with an absolute path
+    (replaceVars ./souploader.diff {
+      nixLibSoup3Path = "${lib.getLib libsoup_3}/lib";
+    })
+  ];
+
+  separateDebugInfo = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  depsBuildBuild = [ pkg-config ];
+
+  nativeBuildInputs = [
+    pkg-config
+    python3
+    meson
+    ninja
+    gettext
+    orc
+    libshout
+    glib
+  ]
+  # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/bb7069bd6fff80e8599d6e79f3f000b83dbce4d6/subprojects/gst-plugins-good/meson.build#L435-443
+  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
+    nasm
+  ]
+  ++ lib.optionals enableDocumentation [
+    hotdoc
+  ]
+  ++ lib.optionals qt5Support (
+    with qt5;
+    [
+      qtbase
+      qttools
+    ]
+  )
+  ++ lib.optionals qt6Support (
+    with qt6;
+    [
+      qtbase
+      qttools
+    ]
+  )
+  ++ lib.optionals enableWayland [
+    wayland-protocols
+  ];
+
+  buildInputs = [
+    gst-plugins-base
+    orc
+    bzip2
+    libdv
+    libvpx
+    speex
+    opencore-amr
+    flac
+    taglib
+    cairo
+    gdk-pixbuf
+    libcaca
+    libsoup_3
+    libshout
+    libxml2
+    lame
+    mpg123
+    twolame
+    libintl
+    ncurses
+    wavpack
+    openssl
+  ]
+  ++ lib.optionals raspiCameraSupport [
+    libraspberrypi
+  ]
+  ++ lib.optionals enableX11 [
+    libxext
+    libxfixes
+    libxdamage
+    libxtst
+    libxi
+  ]
+  ++ lib.optionals gtkSupport [
+    # for gtksink
+    gtk3
+  ]
+  ++ lib.optionals qt5Support (
+    with qt5;
+    [
+      qtbase
+      qtdeclarative
+      qtwayland
+      qtx11extras
+    ]
+  )
+  ++ lib.optionals qt6Support (
+    with qt6;
+    [
+      qtbase
+      qtdeclarative
+      qtwayland
+    ]
+  )
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libdrm
+    libGL
+    libv4l
+    libpulseaudio
+    libgudev
+  ]
+  ++ lib.optionals enableFireWire [
+    libavc1394
+    libiec61883
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+  ]
+  ++ lib.optionals enableWayland [
+    wayland
+  ]
+  ++ lib.optionals enableJack [
+    libjack2
+  ];
+
+  mesonFlags =
+    lib.mapAttrsToList lib.mesonEnable {
+      orc = true;
+      orc-compiler = true;
+      nls = true;
+
+      tests = finalAttrs.finalPackage.doCheck;
+
+      examples = false; # requires many dependencies and probably not useful for our users
+      glib_debug = false; # cast checks should be disabled on stable releases
+      doc = enableDocumentation;
+      asm = true;
+      qt5 = qt5Support;
+      qt6 = qt6Support;
+      gtk3 = gtkSupport;
+      ximagesrc = enableX11; # Linux-only
+      jack = enableJack;
+
+      aalib = false;
+
+      # Linux only
+      dv1394 = enableFireWire;
+      oss = enableOSS;
+      oss4 = enableOSS;
+      pulse = stdenv.hostPlatform.isLinux; # TODO check if we can keep this enabled
+      v4l2 = stdenv.hostPlatform.isLinux;
+      v4l2-gudev = stdenv.hostPlatform.isLinux;
+
+      rpicamsrc = raspiCameraSupport;
+    }
+    ++ lib.optionals raspiCameraSupport [
+      (lib.mesonOption "rpi-header-dir" "${lib.getDev libraspberrypi}/include")
+      (lib.mesonOption "rpi-lib-dir" "${lib.getLib libraspberrypi}/lib")
+    ];
+
+  postPatch = ''
+    patchShebangs \
+      scripts/extract-release-date-from-doap-file.py \
+      ext/qt6/qsb-wrapper.py
+  '';
+
+  env = {
+    NIX_LDFLAGS =
+      # linking error on Darwin and musl systems
+      # https://github.com/NixOS/nixpkgs/pull/70690#issuecomment-553694896
+      lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMusl) "-lncurses";
+  };
+
+  # fails 1 tests with "Unexpected critical/warning: g_object_set_is_valid_property: object class 'GstRtpStorage' has no property named ''"
+  doCheck = false;
+
+  # must be explicitly set since 5590e365
+  dontWrapQtApps = true;
+
+  # Note: gst-plugins-good produces no pkg-config files unless building static libraries
+  preFixup = ''
+    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
+  '';
+
+  passthru = {
+    tests = {
+      gtk = gst-plugins-good.override {
+        gtkSupport = true;
+      };
+      qt5 = gst-plugins-good.override {
+        qt5Support = true;
+      };
+      qt6 = gst-plugins-good.override {
+        qt6Support = true;
+      };
+    }
+    // lib.optionalAttrs hostSupportsRaspiCamera {
+      raspiCamera = gst-plugins-good.override {
+        raspiCameraSupport = true;
+      };
+    };
+
+    updateScript = directoryListingUpdater { odd-unstable = true; };
+  };
+
+  meta = {
+    description = "GStreamer Good Plugins";
+    homepage = "https://gstreamer.freedesktop.org";
+    longDescription = ''
+      a set of plug-ins that we consider to have good quality code,
+      correct functionality, our preferred license (LGPL for the plug-in
+      code, LGPL or LGPL-compatible for the supporting library).
+    '';
+    license = lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
+    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
+  };
+})
diff --git a/pkgs/by-name/gs/gst-plugins-good/souploader.diff b/pkgs/by-name/gs/gst-plugins-good/souploader.diff
new file mode 100644
index 000000000000..56736d12a9ab
--- /dev/null
+++ b/pkgs/by-name/gs/gst-plugins-good/souploader.diff
@@ -0,0 +1,13 @@
+diff --git a/ext/soup/gstsouploader.c b/ext/soup/gstsouploader.c
+index 41f3aa3783..451e15b40d 100644
+--- a/ext/soup/gstsouploader.c
++++ b/ext/soup/gstsouploader.c
+@@ -178,7 +178,7 @@ gst_soup_load_library (void)
+       GST_DEBUG ("LibSoup 2 found");
+     } else {
+       GST_DEBUG ("Trying all libsoups");
+-      libsoup_sonames[0] = LIBSOUP_3_SONAME;
++      libsoup_sonames[0] = "@nixLibSoup3Path@/" LIBSOUP_3_SONAME;
+       libsoup_sonames[1] = LIBSOUP_2_SONAME;
+     }
+ 
diff --git a/pkgs/by-name/gs/gst-plugins-rs/doctest-fixes.patch b/pkgs/by-name/gs/gst-plugins-rs/doctest-fixes.patch
new file mode 100644
index 000000000000..5ada0c1409c5
--- /dev/null
+++ b/pkgs/by-name/gs/gst-plugins-rs/doctest-fixes.patch
@@ -0,0 +1,98 @@
+diff --git a/audio/elevenlabs/src/synthesizer/imp.rs b/audio/elevenlabs/src/synthesizer/imp.rs
+index c31cb4f4d..a55b4fbb6 100644
+--- a/audio/elevenlabs/src/synthesizer/imp.rs
++++ b/audio/elevenlabs/src/synthesizer/imp.rs
+@@ -21,7 +21,7 @@
+ //!
+ //! Example usage with srt file as input:
+ //!
+-//! ```
++//! ```sh
+ //! gst-launch-1.0 filesrc location=/home/meh/Documents/chaplin-fr-shifted.srt ! \
+ //! subparse ! clocksync ! queue ! \
+ //! elevenlabssynthesizer voice-id=kENkNtk0xyzG09WW40xE overflow=shift api-key=XXX ! autoaudiosink
+diff --git a/audio/whisper/src/transcriber/imp.rs b/audio/whisper/src/transcriber/imp.rs
+index 28e5446ce..939a66138 100644
+--- a/audio/whisper/src/transcriber/imp.rs
++++ b/audio/whisper/src/transcriber/imp.rs
+@@ -34,21 +34,21 @@
+  * The element re-exports the features exposed by the whisper-rs crate to select backends, this is
+  * an example for building the element with CUDA support enabled:
+  *
+- * ```
++ * ```sh
+  * cargo build --features=cuda
+  * ```
+  *
+  * You can download models using the [whisper.cpp download script], this is an example for
+  * downloading the large-v3 model:
+  *
+- * ```
++ * ```sh
+  * ./download-ggml-model.sh large-v3
+  * ```
+  *
+  * Equipped with this, this is an example for running live inference with the element introducing a
+  * 6 seconds latency:
+  *
+- * ```
++ * ```sh
+  * gst-launch-1.0 filesrc location=/home/meh/Music/chaplin.wav ! \
+  *   wavparse ! audioconvert ! audioresample ! clocksync ! \
+  *   queue max-size-time=5000000000 max-size-buffers=0 max-size-bytes=0 ! \
+diff --git a/utils/debugseimetainserter/src/debugseimetainserter/mod.rs b/utils/debugseimetainserter/src/debugseimetainserter/mod.rs
+index a1d8d83ed..e090c6afd 100644
+--- a/utils/debugseimetainserter/src/debugseimetainserter/mod.rs
++++ b/utils/debugseimetainserter/src/debugseimetainserter/mod.rs
+@@ -12,7 +12,7 @@
+  * Adds GstVideoSEIUserDataUnregisteredMeta to video buffers for testing SEI insertion.
+  *
+  * ## Example launch line
+- * ```
++ * ```sh
+  * gst-launch-1.0 videotestsrc ! x264enc ! h264parse ! \
+  *   debugseimetainserter uuid=12345678-1234-1234-1234-123456789abc data="test payload" ! \
+  *   h264seiinserter ! filesink location=output.h264
+diff --git a/utils/tracers/src/pipeline_snapshot/imp.rs b/utils/tracers/src/pipeline_snapshot/imp.rs
+index 6e4d5c54e..cccfbdc82 100644
+--- a/utils/tracers/src/pipeline_snapshot/imp.rs
++++ b/utils/tracers/src/pipeline_snapshot/imp.rs
+@@ -33,23 +33,23 @@
+  * - `dot-prefix` (string, default: "pipeline-snapshot-"): when dumping pipelines to a `dot` file each file is named `$prefix$pipeline_name.dot`.
+  * - `dot-ts` (boolean, default: "true"): if the current timestamp should be added as a prefix to each pipeline `dot` file.
+  * - `cleanup-mode` (enum, default: "none"): Determines how .dot files are cleaned up:
+- *     - "initial": Removes all existing .dot files from the target folder when the tracer starts
+- *     - "automatic": Performs cleanup before each snapshot. If folder-mode is enabled, cleans up .dot files within folders.
+- *                    If folder-mode is None, cleans up .dot files directly in the target directory
+- *     - "none": Never removes any .dot files
++ *   - "initial": Removes all existing .dot files from the target folder when the tracer starts
++ *   - "automatic": Performs cleanup before each snapshot. If folder-mode is enabled, cleans up .dot files within folders.
++ *    if folder-mode is None, cleans up .dot files directly in the target directory
++ *   - "none": Never removes any .dot files
+  * - `folder-mode` (enum, default: "none"): Controls how .dot files are organized in folders:
+- *     - "none": All .dot files are stored directly in the target directory without subfolder organization
+- *     - "numbered": Creates a new numbered folder (starting from 0) for each snapshot operation
+- *     - "timed": Creates a new folder named with the current timestamp for each snapshot operation
++ *   - "none": All .dot files are stored directly in the target directory without subfolder organization
++ *   - "numbered": Creates a new numbered folder (starting from 0) for each snapshot operation
++ *   - "timed": Creates a new folder named with the current timestamp for each snapshot operation
+  * - `dots-viewer-websocket-url`: A websocket URL to connect to a dots-viewer server instance,
+- *                                allowing the user to snapshot running pipelines from the web
+-*                                page. To trigger a snapshot, the user should send a json message
+-*                                with the following format:
+-*                                ```json
+-*                                {
+-*                                    "type": "Snapshot"
+-*                                }
+-*                                ```
++ *    allowing the user to snapshot running pipelines from the web
++ *    page. To trigger a snapshot, the user should send a json message
++ *    with the following format:
++ *    ```json
++ *    {
++ *        "type": "Snapshot"
++ *    }
++ *    ```
+  *
+  * Examples:
+  *
diff --git a/pkgs/by-name/gs/gst-plugins-rs/package.nix b/pkgs/by-name/gs/gst-plugins-rs/package.nix
new file mode 100644
index 000000000000..be5b68d06ffd
--- /dev/null
+++ b/pkgs/by-name/gs/gst-plugins-rs/package.nix
@@ -0,0 +1,367 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  rustPlatform,
+  meson,
+  ninja,
+  python3,
+  pkg-config,
+  rustc,
+  cargo,
+  cargo-c,
+  lld,
+  nasm,
+  cmake,
+  libGL,
+  gstreamer,
+  gst-plugins-base,
+  gst-plugins-good,
+  gst-plugins-bad,
+  gst-plugins-ugly,
+  gtk4,
+  cairo,
+  csound,
+  dav1d,
+  libsodium,
+  libwebp,
+  openssl,
+  pango,
+
+  jq,
+  writeTextFile,
+  validatePkgConfig,
+  testers,
+  nix-update-script,
+  # specifies a limited subset of plugins to build (the default `null` means all plugins supported on the stdenv platform)
+  plugins ? null,
+  withGtkPlugins ? true,
+  # Checks meson.is_cross_build(), so even canExecute isn't enough.
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform && plugins == null,
+  hotdoc,
+  apple-sdk,
+}:
+
+let
+  # checked against upstream meson_options.txt in postConfigure
+  # ordered according plugin list in README.md for readability
+  # validate plugin is excluded here and in the verification script below
+  validPlugins = {
+    # generic
+    file = [ ];
+    gopbuffer = [ ];
+    inter = [ ];
+    originalbuffer = [ ];
+    streamgrouper = [ ];
+    sodium = [ libsodium ];
+    threadshare = [ ];
+
+    # net
+    aws = [ openssl ];
+    deepgram = [ ];
+    hlsmultivariantsink = [ ];
+    hlssink3 = [ ];
+    icecast = [ ];
+    mpegtslive = [ ];
+    ndi = [ ];
+    onvif = [ pango ];
+    quinn = [ ];
+    raptorq = [ ];
+    reqwest = [ openssl ];
+    rtp = [ ];
+    rtsp = [ ];
+    webrtc = [
+      gst-plugins-bad
+      openssl
+    ];
+    webrtchttp = [
+      gst-plugins-bad
+      openssl
+    ];
+
+    # audio
+    audiofx = [ ];
+    audioparsers = [ ];
+    claxon = [ ];
+    csound = [ csound ];
+    demucs = [ ];
+    elevenlabs = [ ];
+    lewton = [ ];
+    speechmatics = [ ];
+    spotify = [ ];
+    whisper = [ ];
+
+    # video
+    cdg = [ ];
+    closedcaption = [ pango ];
+    dav1d = [ dav1d ];
+    ffv1 = [ ];
+    gif = [ ];
+    gtk4 = [ gtk4 ];
+    hsv = [ ];
+    png = [ ];
+    rav1e = [ ];
+    skia = [ ];
+    videofx = [ cairo ];
+    # would require libvvdec
+    vvdec = [ ];
+    webp = [ libwebp ];
+
+    # mux
+    flavors = [ ];
+    isobmff = [ ];
+
+    # text
+    textaccumulate = [ ];
+    textahead = [ ];
+    json = [ ];
+    regex = [ ];
+    textwrap = [ ];
+
+    # utils
+    fallbackswitch = [ gtk4 ];
+    livesync = [ gtk4 ];
+    togglerecord = [ gtk4 ];
+    tracers = [ ];
+    uriplaylistbin = [ ];
+    debugseimetainserter = [ ];
+
+    # analytics
+    analytics = [ gst-plugins-bad ];
+    burn = [ ];
+  };
+
+  selectedPlugins =
+    if plugins != null then
+      lib.unique (lib.sort lib.lessThan plugins)
+    else
+      lib.subtractLists (
+        [
+          # tests have weird failure on x86, does not currently work on arm or darwin
+          # csound rust package currently incompatible with csound >= 7.x
+          "csound"
+
+          # test failures
+          "isobmff"
+          "webrtc"
+
+          "vvdec" # libvvdec not currently packaged
+          "skia" # skia-bindings requires configuration to link against system libraries
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+          "raptorq" # pointer alignment failure in tests on aarch64
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          "reqwest" # tests hang on darwin
+          "threadshare" # tests cannot bind to localhost on darwin
+          "uriplaylistbin" # thread reqwest-internal-sync-runtime attempred to create a NULL object (in test_cache)
+          "webp" # not supported on darwin (upstream crate issue)
+        ]
+        ++ lib.optionals (!gst-plugins-base.glEnabled || !withGtkPlugins) [
+          # these require gstreamer-gl
+          "gtk4"
+          "livesync"
+          "fallbackswitch"
+          "togglerecord"
+        ]
+      ) (lib.attrNames validPlugins);
+
+  rsPrefixedPlugins = [
+    "analytics"
+    "audiofx"
+    "audioparsers"
+    "closedcaption"
+    "file"
+    "inter"
+    "onvif"
+    "png"
+    "rtp"
+    "rtsp"
+    "tracers"
+    "videofx"
+    "webp"
+    "webrtc"
+  ];
+
+  pkgConfigName =
+    name:
+    if name == "flavors" then
+      "gstrsflv"
+    else
+      (if lib.elem name rsPrefixedPlugins then "gstrs${name}" else "gst${name}");
+  pkgConfigNames = map pkgConfigName selectedPlugins;
+
+  invalidPlugins = lib.subtractLists (lib.attrNames validPlugins) selectedPlugins;
+
+  validPluginFile = writeTextFile {
+    name = "known-plugin-names.txt";
+    text = lib.concatLines (lib.attrNames validPlugins);
+  };
+
+  # aws-lc-rs has no pregenerated bindings for exotic platforms
+  # https://aws.github.io/aws-lc-rs/platform_support.html
+  # whisper requires bindgen
+  requiresBindgen =
+    !(stdenv.hostPlatform.isx86 || stdenv.hostPlatform.isAarch64) || lib.elem "whisper" selectedPlugins;
+in
+assert lib.assertMsg (invalidPlugins == [ ])
+  "Invalid gst-plugins-rs plugin${
+    lib.optionalString (lib.length invalidPlugins > 1) "s"
+  }: ${lib.concatStringsSep ", " invalidPlugins}";
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gst-plugins-rs";
+  version = "0.15.3";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "gstreamer";
+    repo = "gst-plugins-rs";
+    rev = finalAttrs.version;
+    hash = "sha256-DO5Dk9xjqWTI4ORzlHYPc/O/tyHfSyh7+YCzES5ZiHs=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) src;
+    name = "gst-plugins-rs-${finalAttrs.version}";
+    hash = "sha256-EHikshVeaBzyx9+GBIkOPii63T12BobWdW6nTBLzwU8=";
+  };
+
+  postConfigure = ''
+    meson introspect . --buildoptions | \
+      jq -r 'map(select(.description | test("Build .+ plugin")) | .name | select(. != "validate")) | sort | .[]' \
+      > valid-plugin-names.txt
+    echo "checking for consistency between validPlugins and meson_options.txt"
+    diff -u ${validPluginFile} valid-plugin-names.txt
+  '';
+
+  patches = [
+    ./doctest-fixes.patch
+  ];
+
+  postPatch = ''
+    patchShebangs cargo_wrapper.py dependencies.py
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    rustPlatform.cargoSetupHook
+    meson
+    ninja
+    python3
+    python3.pkgs.tomli
+    pkg-config
+    rustc
+    cargo
+    cargo-c
+    jq
+    nasm
+    validatePkgConfig
+  ]
+  ++ lib.optionals requiresBindgen [
+    cmake
+    rustPlatform.bindgenHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    lld
+  ]
+  ++ lib.optionals enableDocumentation [
+    hotdoc
+  ];
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { NIX_CFLAGS_LINK = "-fuse-ld=lld"; };
+
+  buildInputs = [
+    gstreamer
+    gst-plugins-base
+    libGL
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+  ]
+  ++ lib.concatMap (plugin: lib.getAttr plugin validPlugins) selectedPlugins;
+
+  checkInputs = [
+    gst-plugins-good
+    gst-plugins-bad
+    gst-plugins-ugly
+  ];
+
+  mesonFlags = (map (plugin: lib.mesonEnable plugin true) selectedPlugins) ++ [
+    (lib.mesonOption "sodium-source" "system")
+    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
+    (lib.mesonEnable "doc" enableDocumentation)
+  ];
+
+  # turn off all auto plugins since we use a list of plugins we generate
+  mesonAutoFeatures = "disabled";
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  # csound lib dir must be manually specified for it to build
+  preConfigure = lib.optionalString (lib.elem "csound" selectedPlugins) ''
+    export CSOUND_LIB_DIR=${lib.getLib csound}/lib
+  '';
+
+  mesonCheckFlags = [ "--verbose" ];
+
+  # required for icecast tests
+  __darwinAllowLocalNetworking =
+    finalAttrs.finalPackage.doCheck && lib.elem "icecast" selectedPlugins;
+
+  preCheck = ''
+    # Fontconfig error: No writable cache directories
+    export XDG_CACHE_HOME="$(mktemp -d)"
+    export GST_PLUGIN_PATH="$(realpath "target/${stdenv.hostPlatform.rust.cargoShortTarget}/$cargoBuildType")"
+    export GST_PLUGIN_SCANNER="${lib.getLib gstreamer}/libexec/gstreamer-1.0/gst-plugin-scanner"
+  '';
+
+  postInstall = ''
+    install -Dm444 -t ''${!outputDev}/lib/pkgconfig plugins/gst*.pc
+  '';
+
+  doInstallCheck =
+    (lib.elem "webp" selectedPlugins) && !stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isElf;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    readelf -a $out/lib/gstreamer-1.0/libgstrswebp.so | grep -F 'Shared library: [libwebpdemux.so'
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
+    updateScript = nix-update-script {
+      # use numbered releases rather than gstreamer-* releases
+      # this matches upstream's recommendation: https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/issues/470#note_2202772
+      extraArgs = [
+        "--version-regex"
+        "([0-9.]+)"
+      ];
+    };
+  };
+
+  meta = {
+    description = "GStreamer plugins written in Rust";
+    mainProgram = "gst-webrtc-signalling-server";
+    homepage = "https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs";
+    license = with lib.licenses; [
+      mpl20
+      asl20
+      mit
+      lgpl21Plus
+    ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
+    pkgConfigModules = pkgConfigNames;
+  };
+})
diff --git a/pkgs/by-name/gs/gst-plugins-ugly/package.nix b/pkgs/by-name/gs/gst-plugins-ugly/package.nix
new file mode 100644
index 000000000000..2d9cb0dc2a47
--- /dev/null
+++ b/pkgs/by-name/gs/gst-plugins-ugly/package.nix
@@ -0,0 +1,131 @@
+{
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  gst-plugins-base,
+  orc,
+  gettext,
+  a52dec,
+  libcdio,
+  libdvdread,
+  libmad,
+  libmpeg2,
+  x264,
+  libintl,
+  lib,
+  enableGplPlugins ? true,
+  # only for passthru.gstreamerCpeParts
+  gstreamer,
+  # Checks meson.is_cross_build(), so even canExecute isn't enough.
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  hotdoc,
+  directoryListingUpdater,
+  gst-plugins-ugly,
+  apple-sdk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gst-plugins-ugly";
+  version = "1.28.8";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "https://gstreamer.freedesktop.org/src/gst-plugins-ugly/gst-plugins-ugly-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Ua5TAC47vp7Q8iFQIMWiSL8O1BudmipOECuFg/7athw=";
+  };
+
+  separateDebugInfo = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gettext
+    pkg-config
+    python3
+  ]
+  ++ lib.optionals enableDocumentation [
+    hotdoc
+  ];
+
+  buildInputs = [
+    gst-plugins-base
+    orc
+    libintl
+  ]
+  ++ lib.optionals enableGplPlugins [
+    a52dec
+    libcdio
+    libdvdread
+    libmad
+    libmpeg2
+    x264
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+  ];
+
+  mesonFlags = [
+    "-Dglib_debug=disabled" # cast checks should be disabled on stable releases
+    "-Dsidplay=disabled" # sidplay / sidplay/player.h isn't packaged in nixpkgs as of writing
+    (lib.mesonEnable "doc" enableDocumentation)
+  ]
+  ++ (
+    if enableGplPlugins then
+      [
+        "-Dgpl=enabled"
+      ]
+    else
+      [
+        "-Da52dec=disabled"
+        "-Dcdio=disabled"
+        "-Ddvdread=disabled"
+        "-Dmpeg2dec=disabled"
+        "-Dsidplay=disabled"
+        "-Dx264=disabled"
+      ]
+  );
+
+  postPatch = ''
+    patchShebangs \
+      scripts/extract-release-date-from-doap-file.py
+  '';
+
+  preFixup = ''
+    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
+  '';
+
+  passthru = {
+    tests = {
+      lgplOnly = gst-plugins-ugly.override {
+        enableGplPlugins = false;
+      };
+    };
+
+    updateScript = directoryListingUpdater { odd-unstable = true; };
+  };
+
+  meta = {
+    description = "Gstreamer Ugly Plugins";
+    homepage = "https://gstreamer.freedesktop.org";
+    longDescription = ''
+      a set of plug-ins that have good quality and correct functionality,
+      but distributing them might pose problems.  The license on either
+      the plug-ins or the supporting libraries might not be how we'd
+      like. The code might be widely known to present patent problems.
+    '';
+    license = if enableGplPlugins then lib.licenses.gpl2Plus else lib.licenses.lgpl2Plus;
+    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
+  };
+})
diff --git a/pkgs/by-name/gs/gst-rtsp-server/package.nix b/pkgs/by-name/gs/gst-rtsp-server/package.nix
new file mode 100644
index 000000000000..352b01c36a7f
--- /dev/null
+++ b/pkgs/by-name/gs/gst-rtsp-server/package.nix
@@ -0,0 +1,91 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  gettext,
+  gobject-introspection,
+  gst-plugins-base,
+  gst-plugins-bad,
+  # only for passthru.gstreamerCpeParts
+  gstreamer,
+  # Checks meson.is_cross_build(), so even canExecute isn't enough.
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  hotdoc,
+  directoryListingUpdater,
+  apple-sdk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gst-rtsp-server";
+  version = "1.28.8";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchurl {
+    url = "https://gstreamer.freedesktop.org/src/gst-rtsp-server/gst-rtsp-server-${finalAttrs.version}.tar.xz";
+    hash = "sha256-WRge0hpbwFM/tPd8t7xgBdiTZeg0sMEpSvuatffZb+A=";
+  };
+
+  separateDebugInfo = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gettext
+    gobject-introspection
+    pkg-config
+    python3
+  ]
+  ++ lib.optionals enableDocumentation [
+    hotdoc
+  ];
+
+  buildInputs = [
+    gst-plugins-base
+    gst-plugins-bad
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+  ];
+
+  mesonFlags = [
+    "-Dglib_debug=disabled" # cast checks should be disabled on stable releases
+    "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
+    (lib.mesonEnable "doc" enableDocumentation)
+  ];
+
+  postPatch = ''
+    patchShebangs \
+      scripts/extract-release-date-from-doap-file.py
+  '';
+
+  preFixup = ''
+    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
+  '';
+
+  passthru = {
+    updateScript = directoryListingUpdater { odd-unstable = true; };
+  };
+
+  meta = {
+    description = "GStreamer RTSP server";
+    homepage = "https://gstreamer.freedesktop.org";
+    longDescription = ''
+      A library on top of GStreamer for building an RTSP server.
+    '';
+    license = lib.licenses.lgpl2Plus;
+    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ bkchr ];
+  };
+})
diff --git a/pkgs/by-name/gs/gstreamer/package.nix b/pkgs/by-name/gs/gstreamer/package.nix
new file mode 100644
index 000000000000..4b98206653bb
--- /dev/null
+++ b/pkgs/by-name/gs/gstreamer/package.nix
@@ -0,0 +1,184 @@
+{
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  gettext,
+  bison,
+  flex,
+  python3,
+  glib,
+  makeWrapper,
+  libcap,
+  elfutils, # for libdw
+  bash-completion,
+  lib,
+  testers,
+  rustc,
+  withRust ?
+    lib.any (lib.meta.platformMatch stdenv.hostPlatform) rustc.targetPlatforms
+    && lib.all (p: !lib.meta.platformMatch stdenv.hostPlatform p) rustc.badTargetPlatforms,
+  gobject-introspection,
+  buildPackages,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
+  libunwind,
+  withLibunwind ?
+    lib.meta.availableOn stdenv.hostPlatform libunwind
+    && lib.elem "libunwind" libunwind.meta.pkgConfigModules or [ ],
+  # Checks meson.is_cross_build(), so even canExecute isn't enough.
+  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
+  hotdoc,
+  directoryListingUpdater,
+  apple-sdk,
+}:
+
+let
+  hasElfutils = lib.meta.availableOn stdenv.hostPlatform elfutils;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gstreamer";
+  version = "1.28.8";
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+  ];
+
+  separateDebugInfo = true;
+
+  src = fetchurl {
+    url = "https://gstreamer.freedesktop.org/src/gstreamer/gstreamer-${finalAttrs.version}.tar.xz";
+    hash = "sha256-uqjoaYWtZBfMCtbnt5/yiExnecixx6YkDnEhgiyG5SQ=";
+  };
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext
+    bison
+    flex
+    python3
+    makeWrapper
+    glib
+    bash-completion
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libcap # for setcap binary
+  ]
+  ++ lib.optionals withIntrospection [
+    gobject-introspection
+  ]
+  ++ lib.optionals withRust [
+    rustc
+  ]
+  ++ lib.optionals enableDocumentation [
+    hotdoc
+  ];
+
+  buildInputs = [
+    bash-completion
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libcap
+  ]
+  ++ lib.optionals hasElfutils [
+    elfutils
+  ]
+  ++ lib.optionals withLibunwind [
+    libunwind
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+  ];
+
+  propagatedBuildInputs = [
+    glib
+  ];
+
+  mesonFlags = [
+    "-Dglib_debug=disabled" # cast checks should be disabled on stable releases
+    "-Ddbghelp=disabled" # not needed as we already provide libunwind and libdw, and dbghelp is a fallback to those
+    "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
+    (lib.mesonEnable "ptp-helper" withRust)
+    (lib.mesonEnable "introspection" withIntrospection)
+    (lib.mesonEnable "doc" enableDocumentation)
+    (lib.mesonEnable "libunwind" withLibunwind)
+    (lib.mesonEnable "libdw" (withLibunwind && hasElfutils))
+  ];
+
+  postPatch = ''
+    patchShebangs \
+      gst/parse/get_flex_version.py \
+      gst/parse/gen_grammar.py.in \
+      gst/parse/gen_lex.py.in \
+      libs/gst/helpers/ptp_helper_post_install.sh \
+      scripts/extract-release-date-from-doap-file.py \
+      docs/gst-plugins-doc-cache-generator.py
+  '';
+
+  postInstall = ''
+    for prog in "$bin/bin/"*; do
+        # We can't use --suffix here due to quoting so we craft the export command by hand
+        wrapProgram "$prog" --run 'export GST_PLUGIN_SYSTEM_PATH_1_0=$GST_PLUGIN_SYSTEM_PATH_1_0''${GST_PLUGIN_SYSTEM_PATH_1_0:+:}$(unset _tmp; for profile in $NIX_PROFILES; do _tmp="$profile/lib/gstreamer-1.0''${_tmp:+:}$_tmp"; done; printf '%s' "$_tmp")'
+    done
+  '';
+
+  preFixup = ''
+    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
+    moveToOutput "share/bash-completion" "$bin"
+  '';
+
+  setupHook = ./setup-hook.sh;
+
+  passthru = {
+    tests = {
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
+    updateScript = directoryListingUpdater { odd-unstable = true; };
+
+    # From around version 1.12.0 on, there is a single CPE identifier for all of GStreamer.
+    # FIXME: Should gst-plugins-rs follow the main GStreamer versioning or its own deviating version?
+    gstreamerCpeParts =
+      let
+        commonGstreamerVersion = finalAttrs.version;
+      in
+      version:
+      lib.warnIf (version != commonGstreamerVersion)
+        ''
+          Detected mismatch between common GStreamer version (${commonGstreamerVersion}) and version used for gstreamerCpeParts (${version}).
+          Note that GStreamer uses a common CPE identifier for its components.
+          Having a deviating version is unusual, but may occur e.g. if overriding a subset of GStreamer libraries.
+        ''
+        (
+          lib.meta.cpeFullVersionWithVendor "gstreamer" version
+          // {
+            product = "gstreamer";
+          }
+        );
+  };
+
+  meta = {
+    description = "Open source multimedia framework";
+    homepage = "https://gstreamer.freedesktop.org";
+    license = lib.licenses.lgpl2Plus;
+    pkgConfigModules = [
+      "gstreamer-controller-1.0"
+    ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      AAAAAASomeThingsFailToEvaluate
+    ];
+    identifiers.cpeParts = finalAttrs.passthru.gstreamerCpeParts finalAttrs.version;
+  };
+})
diff --git a/pkgs/by-name/gs/gstreamer/setup-hook.sh b/pkgs/by-name/gs/gstreamer/setup-hook.sh
new file mode 100644
index 000000000000..43d839eac7a7
--- /dev/null
+++ b/pkgs/by-name/gs/gstreamer/setup-hook.sh
@@ -0,0 +1,8 @@
+addGstreamer1LibPath () {
+    if test -d "$1/lib/gstreamer-1.0"
+    then
+        addToSearchPath GST_PLUGIN_SYSTEM_PATH_1_0 "$1/lib/gstreamer-1.0"
+    fi
+}
+
+addEnvHooks "$hostOffset" addGstreamer1LibPath
diff --git a/pkgs/by-name/gs/gstreamermm/package.nix b/pkgs/by-name/gs/gstreamermm/package.nix
new file mode 100644
index 000000000000..eba7e5ff36ea
--- /dev/null
+++ b/pkgs/by-name/gs/gstreamermm/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  file,
+  glibmm_2_4,
+  gst-plugins-base,
+  gnome,
+  apple-sdk,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gstreamermm";
+  version = "1.10.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gstreamermm/${lib.versions.majorMinor finalAttrs.version}/gstreamermm-${finalAttrs.version}.tar.xz";
+    hash = "sha256-vlj+nvfX45JWjshegKhPRzCtv5H7A1X/fXxhZnXqjWA=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "gstreamermm-${finalAttrs.version}.fix-build-against-glib-2.68.patch";
+      url = "https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/37116547fb5f9066978e39b4cf9f79f2154ad425.patch";
+      hash = "sha256-YHtmOiOl4POwas3eWHsew3IyGK7Aq22MweBm3JPwyBM=";
+    })
+  ];
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    file
+  ];
+
+  propagatedBuildInputs = [
+    glibmm_2_4
+    gst-plugins-base
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      attrPath = "gstreamermm";
+      packageName = "gstreamermm";
+      versionPolicy = "odd-unstable";
+    };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+  };
+
+  meta = {
+    description = "C++ interface for GStreamer";
+    homepage = "https://gstreamer.freedesktop.org/bindings/cplusplus.html";
+    license = lib.licenses.lgpl21Plus;
+    pkgConfigModules = [ "gstreamermm-1.0" ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ romildo ];
+  };
+
+})
diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
deleted file mode 100644
index e32271792aa2..000000000000
--- a/pkgs/development/libraries/gstreamer/bad/default.nix
+++ /dev/null
@@ -1,448 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  replaceVars,
-  meson,
-  ninja,
-  gettext,
-  pkg-config,
-  python3,
-  gst-plugins-base,
-  orc,
-  gstreamer,
-  gobject-introspection,
-  wayland-scanner,
-  enableZbar ? false,
-  faacSupport ? false,
-  faac,
-  opencvSupport ? false,
-  opencv4,
-  faad2,
-  # Enabling lcevcdecoder currently causes issues when attempting to decode regular h264 data
-  # warning: No decoder available for type 'video/x-h264, stream-format=(string)avc, [...], lcevc=(boolean)false, [...]
-  lcevcdecSupport ? false,
-  lcevcdec,
-  ldacbtSupport ? lib.meta.availableOn stdenv.hostPlatform ldacbt,
-  ldacbt,
-  liblc3,
-  libass,
-  lrdf,
-  ladspa-header,
-  lcms2,
-  libnice,
-  webrtcAudioProcessingSupport ? lib.meta.availableOn stdenv.hostPlatform webrtc-audio-processing_1,
-  webrtc-audio-processing_1,
-  lilv,
-  lv2,
-  serd,
-  sord,
-  sratom,
-  libbs2b,
-  libmodplug,
-  libmpeg2,
-  libmicrodns,
-  openjpeg,
-  libopus,
-  librsvg,
-  bluez,
-  chromaprint,
-  curl,
-  fdk_aac,
-  flite,
-  gsm,
-  json-glib,
-  ajaSupport ? lib.meta.availableOn stdenv.hostPlatform libajantv2,
-  libajantv2,
-  libaom,
-  libdc1394,
-  libde265,
-  libdrm,
-  libdvdnav,
-  libdvdread,
-  libgudev,
-  qrencode,
-  libsndfile,
-  libusb1,
-  neon,
-  openal,
-  openexr,
-  openh264Support ? lib.meta.availableOn stdenv.hostPlatform openh264,
-  openh264,
-  libopenmpt,
-  pango,
-  rtmpdump,
-  sbc,
-  soundtouch,
-  spandsp,
-  srtp,
-  zbar,
-  wayland-protocols,
-  wildmidi,
-  svt-av1,
-  fluidsynth,
-  libva,
-  wayland,
-  libwebp,
-  gnutls,
-  mjpegtools,
-  libGL,
-  addDriverRunpath,
-  gtk3,
-  libintl,
-  game-music-emu,
-  openssl,
-  x265,
-  libxml2,
-  srt,
-  vo-aacenc,
-  libfreeaptx,
-  zxing-cpp,
-  usrsctp,
-  directoryListingUpdater,
-  enableGplPlugins ? true,
-  bluezSupport ? stdenv.hostPlatform.isLinux,
-  # Causes every application using GstDeviceMonitor to send mDNS queries every 2 seconds
-  microdnsSupport ? false,
-  # Checks meson.is_cross_build(), so even canExecute isn't enough.
-  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
-  hotdoc,
-  # causes gtk4 to depend on gtk3 and makes little sense
-  guiSupport ? false,
-  gst-plugins-bad,
-  apple-sdk_gstreamer,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gst-plugins-bad";
-  version = "1.28.8";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/gst-plugins-bad/gst-plugins-bad-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Zw2Ii96CQlebDY6R9gzzN6p74gynwxXr+91uWpIY0QQ=";
-  };
-
-  patches = [
-    # Add fallback paths for nvidia userspace libraries
-    (replaceVars ./fix-paths.patch {
-      inherit (addDriverRunpath) driverLink;
-    })
-  ];
-
-  separateDebugInfo = true;
-
-  __structuredAttrs = true;
-  # Argument list too long
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    orc # for orcc
-    python3
-    gettext
-    gstreamer # for gst-tester-1.0
-    gobject-introspection
-  ]
-  ++ lib.optionals enableDocumentation [
-    hotdoc
-  ]
-  ++ lib.optionals (gst-plugins-base.waylandEnabled && stdenv.hostPlatform.isLinux) [
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    gst-plugins-base
-    orc
-    json-glib
-    lcms2
-    liblc3
-    libass
-    libbs2b
-    libmodplug
-    openjpeg
-    libopenmpt
-    libopus
-    librsvg
-    curl.dev
-    fdk_aac
-    gsm
-    libaom
-    libdc1394
-    libde265
-    libdvdnav
-    libdvdread
-    libnice
-    qrencode
-    libsndfile
-    libusb1
-    neon
-    openal
-    openexr
-    rtmpdump
-    pango
-    soundtouch
-    srtp
-    fluidsynth
-    libwebp
-    gnutls
-    game-music-emu
-    openssl
-    libxml2
-    libintl
-    srt
-    vo-aacenc
-    libfreeaptx
-    zxing-cpp
-    usrsctp
-    wildmidi
-    svt-av1
-  ]
-  ++ lib.optionals opencvSupport [
-    opencv4
-  ]
-  ++ lib.optionals enableZbar [
-    zbar
-  ]
-  ++ lib.optionals faacSupport [
-    faac
-  ]
-  ++ lib.optionals enableGplPlugins [
-    libmpeg2
-    mjpegtools
-    faad2
-    x265
-  ]
-  ++ lib.optionals bluezSupport [
-    bluez
-  ]
-  ++ lib.optionals microdnsSupport [
-    libmicrodns
-  ]
-  ++ lib.optionals openh264Support [
-    openh264
-  ]
-  ++ lib.optionals ajaSupport [
-    libajantv2
-  ]
-  ++ lib.optionals (gst-plugins-base.waylandEnabled && stdenv.hostPlatform.isLinux) [
-    libva # vaapi requires libva -> libdrm -> libpciaccess, which is Linux-only in nixpkgs
-    wayland
-    wayland-protocols
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    # TODO: mjpegtools uint64_t is not compatible with guint64 on Darwin
-    mjpegtools
-
-    chromaprint
-    flite
-    libdrm
-    libgudev
-    sbc
-    spandsp
-
-    # ladspa plug-in
-    ladspa-header
-    lrdf # TODO: make build on Darwin
-
-    # lv2 plug-in
-    lilv
-    lv2
-    serd
-    sord
-    sratom
-
-    libGL
-  ]
-  ++ lib.optionals guiSupport [
-    gtk3
-  ]
-  ++ lib.optionals lcevcdecSupport [
-    lcevcdec
-  ]
-  ++ lib.optionals ldacbtSupport [
-    ldacbt
-  ]
-  ++ lib.optionals webrtcAudioProcessingSupport [
-    webrtc-audio-processing_1
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_gstreamer
-  ];
-
-  mesonFlags = [
-    "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
-    "-Dglib_debug=disabled" # cast checks should be disabled on stable releases
-
-    "-Damfcodec=disabled" # Windows-only
-    "-Dandroidmedia=disabled" # Requires Android system.
-    "-Davtp=disabled"
-    "-Dcuda-nvmm=disabled"
-    "-Ddirectshow=disabled" # Windows-only
-    "-Dqt6d3d11=disabled" # Windows-only
-    "-Ddts=disabled" # required `libdca` library not packaged in nixpkgs as of writing, and marked as "BIG FAT WARNING: libdca is still in early development"
-    "-Dzbar=${if enableZbar then "enabled" else "disabled"}"
-    "-Dfaac=${if faacSupport then "enabled" else "disabled"}"
-    "-Diqa=disabled" # required `dssim` library not packaging in nixpkgs as of writing, also this is AGPL so update license when adding support
-    "-Dlcevcencoder=disabled" # not packaged in nixpkgs as of writing
-    "-Dmagicleap=disabled" # required `ml_audio` library not packaged in nixpkgs as of writing
-    "-Dmsdk=disabled" # not packaged in nixpkgs as of writing / no Windows support
-    # As of writing, with `libmpcdec` in `buildInputs` we get
-    #   "Could not find libmpcdec header files, but Musepack was enabled via options"
-    # This is likely because nixpkgs has the header in libmpc/mpcdec.h
-    # instead of mpc/mpcdec.h, like Arch does. The situation is not trivial.
-    # There are apparently 2 things called `libmpcdec` from the same author:
-    #   * http://svn.musepack.net/libmpcdec/trunk/src/
-    #   * http://svn.musepack.net/libmpc/trunk/include/mpc/
-    # Fixing it likely requires to first figure out with upstream which one
-    # is needed, and then patching upstream to find it (though it probably
-    # already works on Arch?).
-    "-Dmusepack=disabled"
-    "-Dnvcomp=disabled"
-    "-Dnvdswrapper=disabled"
-    "-Dopenni2=disabled" # not packaged in nixpkgs as of writing
-    "-Dopensles=disabled" # not packaged in nixpkgs as of writing
-    "-Dsvthevcenc=disabled" # required `SvtHevcEnc` library not packaged in nixpkgs as of writing
-    "-Dsvtjpegxs=disabled" # not packaged in nixpkgs as of writing
-    "-Dteletext=disabled" # required `zvbi` library not packaged in nixpkgs as of writing
-    "-Dtinyalsa=disabled" # not packaged in nixpkgs as of writing
-    "-Dvoamrwbenc=disabled" # required `vo-amrwbenc` library not packaged in nixpkgs as of writing
-    "-Dvulkan=disabled" # Linux-only, and we haven't figured out yet which of the vulkan nixpkgs it needs
-    "-Dwasapi=disabled" # not packaged in nixpkgs as of writing / no Windows support
-    "-Dwasapi2=disabled" # not packaged in nixpkgs as of writing / no Windows support
-    "-Dwpe=disabled" # required `wpe-webkit` library not packaged in nixpkgs as of writing
-    "-Dwpe2=disabled"
-    "-Dgs=disabled" # depends on `google-cloud-cpp`
-    "-Donnx=disabled" # depends on `libonnxruntime` not packaged in nixpkgs as of writing
-    "-Dopenaptx=enabled" # since gstreamer-1.20.1 `libfreeaptx` is supported for circumventing the dubious license conflict with `libopenaptx`
-    "-Dopencv=${if opencvSupport then "enabled" else "disabled"}" # Reduces rebuild size when `config.cudaSupport = true`
-    "-Daja=${if ajaSupport then "enabled" else "disabled"}"
-    "-Dmicrodns=${if microdnsSupport then "enabled" else "disabled"}"
-    "-Dbluez=${if bluezSupport then "enabled" else "disabled"}"
-    (lib.mesonEnable "openh264" openh264Support)
-    (lib.mesonEnable "doc" enableDocumentation)
-    (lib.mesonEnable "directfb" false)
-    (lib.mesonEnable "lcevcdecoder" lcevcdecSupport)
-    (lib.mesonEnable "ldac" ldacbtSupport)
-    (lib.mesonEnable "webrtcdsp" webrtcAudioProcessingSupport)
-    (lib.mesonEnable "isac" webrtcAudioProcessingSupport)
-  ]
-  ++ lib.mapAttrsToList lib.mesonEnable {
-    mpeghdec = false; # mpeghdec not packaged
-    tflite = false;
-  }
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-    "-Ddoc=disabled" # needs gstcuda to be enabled which is Linux-only
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux || !stdenv.hostPlatform.isx86) [
-    "-Dnvcodec=disabled" # Linux-only, broken on non-x86
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isLinux || !gst-plugins-base.waylandEnabled) [
-    "-Dva=disabled" # see comment on `libva` in `buildInputs`
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-Daja=disabled"
-    "-Dchromaprint=disabled"
-    "-Dflite=disabled"
-    "-Dkms=disabled" # renders to libdrm output
-    "-Dlv2=disabled"
-    "-Dsbc=disabled"
-    "-Dspandsp=disabled"
-    "-Ddvb=disabled"
-    "-Dfbdev=disabled"
-    "-Duvcgadget=disabled" # requires gudev
-    "-Duvch264=disabled" # requires gudev
-    "-Dv4l2codecs=disabled" # requires gudev
-    "-Dladspa=disabled" # requires lrdf
-  ]
-  ++
-    lib.optionals
-      (!stdenv.hostPlatform.isLinux || !stdenv.hostPlatform.isx86_64 || !gst-plugins-base.waylandEnabled)
-      [
-        "-Dqsv=disabled" # Linux (and Windows) x86 only, makes va required
-      ]
-  ++ lib.optionals (!gst-plugins-base.glEnabled) [
-    "-Dgl=disabled"
-  ]
-  ++ lib.optionals (!guiSupport) [
-    "-Dgtk3=disabled" # Wayland-based GTK sink
-  ]
-  ++ lib.optionals (!gst-plugins-base.waylandEnabled) [
-    "-Dwayland=disabled"
-  ]
-  ++ lib.optionals (!gst-plugins-base.glEnabled) [
-    # `applemedia/videotexturecache.h` requires `gst/gl/gl.h`,
-    # but its meson build system does not declare the dependency.
-    "-Dapplemedia=disabled"
-  ]
-  ++ (
-    if enableGplPlugins then
-      [
-        "-Dgpl=enabled"
-      ]
-    else
-      [
-        "-Ddts=disabled"
-        "-Dfaad=disabled"
-        "-Diqa=disabled"
-        "-Dmpeg2enc=disabled"
-        "-Dmplex=disabled"
-        "-Dresindvd=disabled"
-        "-Dx265=disabled"
-      ]
-  );
-
-  postPatch = ''
-    patchShebangs \
-      scripts/extract-release-date-from-doap-file.py
-  '';
-
-  # This package has some `_("string literal")` string formats
-  # that trip up clang with format security enabled.
-  hardeningDisable = [ "format" ];
-
-  doCheck = false; # fails 20 out of 58 tests, expensive
-
-  preFixup = ''
-    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
-  '';
-
-  passthru = {
-    tests = {
-      full = gst-plugins-bad.override {
-        enableZbar = true;
-        faacSupport = true;
-        opencvSupport = true;
-      };
-
-      lgplOnly = gst-plugins-bad.override {
-        enableGplPlugins = false;
-      };
-    };
-
-    updateScript = directoryListingUpdater { odd-unstable = true; };
-  };
-
-  meta = {
-    description = "GStreamer Bad Plugins";
-    mainProgram = "gst-transcoder-1.0";
-    homepage = "https://gstreamer.freedesktop.org";
-    longDescription = ''
-      a set of plug-ins that aren't up to par compared to the
-      rest.  They might be close to being good quality, but they're missing
-      something - be it a good code review, some documentation, a set of tests,
-      a real live maintainer, or some actual wide use.
-    '';
-    license = if enableGplPlugins then lib.licenses.gpl2Plus else lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
-    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
-  };
-})
diff --git a/pkgs/development/libraries/gstreamer/bad/fix-paths.patch b/pkgs/development/libraries/gstreamer/bad/fix-paths.patch
deleted file mode 100644
index 207ed16aa0b0..000000000000
--- a/pkgs/development/libraries/gstreamer/bad/fix-paths.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff --git a/gst-libs/gst/cuda/gstcudaloader.cpp b/gst-libs/gst/cuda/gstcudaloader.cpp
-index 11718b8..d4144c1 100644
---- a/gst-libs/gst/cuda/gstcudaloader.cpp
-+++ b/gst-libs/gst/cuda/gstcudaloader.cpp
-@@ -229,6 +229,11 @@ gst_cuda_load_library_once_func (void)
-       "CUDA plugin loader");
- 
-   module = g_module_open (filename, G_MODULE_BIND_LAZY);
-+
-+  if (module == nullptr) {
-+    module = g_module_open ("@driverLink@/lib/" CUDA_LIBNAME, G_MODULE_BIND_LAZY);
-+  }
-+
-   if (module == nullptr) {
-     GST_WARNING ("Could not open library %s, %s", filename, g_module_error ());
-     return;
-diff --git a/sys/nvcodec/gstcuvidloader.c b/sys/nvcodec/gstcuvidloader.c
-index c51a428..ea0e1b5 100644
---- a/sys/nvcodec/gstcuvidloader.c
-+++ b/sys/nvcodec/gstcuvidloader.c
-@@ -87,6 +87,11 @@ gst_cuvid_load_library (guint api_major_ver, guint api_minor_ver)
-     return TRUE;
- 
-   module = g_module_open (filename, G_MODULE_BIND_LAZY);
-+
-+  if (module == NULL) {
-+    module = g_module_open ("@driverLink@/lib/" NVCUVID_LIBNAME, G_MODULE_BIND_LAZY);
-+  }
-+
-   if (module == NULL) {
-     GST_WARNING ("Could not open library %s, %s", filename, g_module_error ());
-     return FALSE;
-diff --git a/sys/nvcodec/gstnvenc.c b/sys/nvcodec/gstnvenc.c
-index c65c85a..57232bb 100644
---- a/sys/nvcodec/gstnvenc.c
-+++ b/sys/nvcodec/gstnvenc.c
-@@ -919,6 +919,11 @@ gst_nvenc_load_library (guint * api_major_ver, guint * api_minor_ver)
-   };
- 
-   module = g_module_open (NVENC_LIBRARY_NAME, G_MODULE_BIND_LAZY);
-+
-+  if (module == NULL) {
-+    module = g_module_open ("@driverLink@/lib/" NVENC_LIBRARY_NAME, G_MODULE_BIND_LAZY);
-+  }
-+
-   if (module == NULL) {
-     GST_WARNING ("Could not open library %s, %s",
-         NVENC_LIBRARY_NAME, g_module_error ());
diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
deleted file mode 100644
index 356442d62565..000000000000
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ /dev/null
@@ -1,245 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  lib,
-  pkg-config,
-  meson,
-  ninja,
-  gettext,
-  python3,
-  gstreamer,
-  graphene,
-  orc,
-  pango,
-  libtheora,
-  libintl,
-  libopus,
-  isocodes,
-  libjpeg,
-  libpng,
-  libvorbis,
-  libGL,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  buildPackages,
-  gobject-introspection,
-  enableX11 ? stdenv.hostPlatform.isLinux,
-  libxext,
-  libxi,
-  libxv,
-  libdrm,
-  enableWayland ? stdenv.hostPlatform.isLinux,
-  wayland-scanner,
-  wayland,
-  wayland-protocols,
-  enableAlsa ? stdenv.hostPlatform.isLinux,
-  alsa-lib,
-  enableCocoa ? stdenv.hostPlatform.isDarwin,
-  enableGl ? (enableX11 || enableWayland || enableCocoa),
-  enableCdparanoia ? (!stdenv.hostPlatform.isDarwin),
-  cdparanoia,
-  glib,
-  testers,
-  # Checks meson.is_cross_build(), so even canExecute isn't enough.
-  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
-  hotdoc,
-  directoryListingUpdater,
-  apple-sdk_gstreamer,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gst-plugins-base";
-  version = "1.28.8";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  separateDebugInfo = true;
-
-  src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/gst-plugins-base/gst-plugins-base-${finalAttrs.version}.tar.xz";
-    hash = "sha256-recOM4H8uwJPHyCqnt6bVlSu7TnVvXCxqY9TAV5QERc=";
-  };
-
-  __structuredAttrs = true;
-  strictDeps = true;
-  depsBuildBuild = [
-    pkg-config
-  ];
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    python3
-    gettext
-    orc
-    glib
-    gstreamer
-  ]
-  ++ lib.optionals withIntrospection [
-    gobject-introspection
-  ]
-  ++ lib.optionals enableDocumentation [
-    hotdoc
-  ]
-  ++ lib.optionals enableWayland [
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    graphene
-    orc
-    libtheora
-    libintl
-    libopus
-    isocodes
-    libpng
-    libjpeg
-    libvorbis
-    pango
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    libdrm
-    libGL
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_gstreamer
-  ]
-  ++ lib.optionals enableAlsa [
-    alsa-lib
-  ]
-  ++ lib.optionals enableX11 [
-    libxext
-    libxi
-    libxv
-  ]
-  ++ lib.optionals enableWayland [
-    wayland
-    wayland-protocols
-  ]
-  ++ lib.optional enableCdparanoia cdparanoia;
-
-  propagatedBuildInputs = [
-    gstreamer
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    libdrm
-  ];
-
-  mesonFlags =
-    let
-      # For a list of choices, see
-      # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/d529453528a5dd11c15eab788cce6676141134b7/subprojects/gst-plugins-base/meson.options#L14-1
-      # unsupported platforms: win32, winrt, android
-      # deprecated/ancient platforms: dispmanx, eagl
-      # TODO: should we add egl, surfaceless, viv-fb, gbm?
-      # (on Linux, autodiscovery would automatically add egl and surfaceless)
-      # 'egl', 'surfaceless', 'viv-fb', 'gbm',
-      enabledGlWinSys =
-        lib.optional enableX11 "x11"
-        ++ lib.optional enableWayland "wayland"
-        ++ lib.optional enableCocoa "cocoa";
-    in
-    lib.mapAttrsToList lib.mesonEnable {
-      orc = true;
-      orc-compiler = true;
-      nls = true;
-
-      glib_debug = false; # cast checks should be disabled on stable releases
-      examples = false; # requires many dependencies and probably not useful for our users
-      introspection = withIntrospection;
-      doc = enableDocumentation;
-
-      tests = finalAttrs.finalPackage.doCheck;
-
-      libvisual = false;
-      tremor = false; # unmaintained in nixpkgs, just use regular libvorbis instead
-      vorbis = true;
-
-      x11 = enableX11;
-      xi = enableX11;
-      xshm = enableX11;
-      xvideo = enableX11;
-
-      # TODO How to disable Wayland?
-      gl = enableGl;
-      alsa = enableAlsa;
-      cdparanoia = enableCdparanoia;
-      drm = !stdenv.hostPlatform.isDarwin;
-    }
-    ++ [ (lib.mesonOption "gl_winsys" (lib.concatStringsSep "," enabledGlWinSys)) ];
-
-  postPatch = ''
-    patchShebangs \
-      scripts/meson-pkg-config-file-fixup.py \
-      scripts/extract-release-date-from-doap-file.py
-  '';
-
-  # This package has some `_("string literal")` string formats
-  # that trip up clang with format security enabled.
-  hardeningDisable = [ "format" ];
-
-  doCheck = false; # fails, wants DRI access for OpenGL
-
-  preFixup = ''
-    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
-  '';
-
-  passthru = {
-    # Downstream `gst-*` packages depending on `gst-plugins-base`
-    # have meson build options like 'gl' etc. that depend
-    # on these features being built in `-base`.
-    # If they are not built here, then the downstream builds
-    # will fail, as they, too, use `-Dauto_features=enabled`
-    # which would enable these options unconditionally.
-    # That means we must communicate to these downstream packages
-    # if the `-base` enabled these options or not, so that
-    # the can enable/disable those features accordingly.
-    # The naming `*Enabled` vs `enable*` is intentional to
-    # distinguish inputs from outputs (what is to be built
-    # vs what was built) and to make them easier to search for.
-    glEnabled = enableGl;
-    waylandEnabled = enableWayland;
-
-    updateScript = directoryListingUpdater { odd-unstable = true; };
-
-    tests.pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-      versionCheck = true;
-    };
-  };
-
-  meta = {
-    description = "Base GStreamer plug-ins and helper libraries";
-    homepage = "https://gstreamer.freedesktop.org";
-    license = lib.licenses.lgpl2Plus;
-    pkgConfigModules = lib.map (m: "gstreamer-${m}-1.0") (
-      [
-        "allocators"
-        "app"
-        "audio"
-        "fft"
-        "pbutils"
-        "plugins-base"
-        "riff"
-        "rtp"
-        "rtsp"
-        "sdp"
-        "tag"
-      ]
-      ++ lib.optionals enableGl [
-        "gl"
-        "gl-egl"
-        "gl-prototypes"
-      ]
-      ++ lib.optional (enableGl && enableWayland) "gl-wayland"
-      ++ lib.optional (enableGl && enableX11) "gl-x11"
-    );
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
-    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
-  };
-})
diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
deleted file mode 100644
index b5eef4373452..000000000000
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ /dev/null
@@ -1,184 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  gettext,
-  bison,
-  flex,
-  python3,
-  glib,
-  makeWrapper,
-  libcap,
-  elfutils, # for libdw
-  bash-completion,
-  lib,
-  testers,
-  rustc,
-  withRust ?
-    lib.any (lib.meta.platformMatch stdenv.hostPlatform) rustc.targetPlatforms
-    && lib.all (p: !lib.meta.platformMatch stdenv.hostPlatform p) rustc.badTargetPlatforms,
-  gobject-introspection,
-  buildPackages,
-  withIntrospection ?
-    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
-    && stdenv.hostPlatform.emulatorAvailable buildPackages,
-  libunwind,
-  withLibunwind ?
-    lib.meta.availableOn stdenv.hostPlatform libunwind
-    && lib.elem "libunwind" libunwind.meta.pkgConfigModules or [ ],
-  # Checks meson.is_cross_build(), so even canExecute isn't enough.
-  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
-  hotdoc,
-  directoryListingUpdater,
-  apple-sdk_gstreamer,
-}:
-
-let
-  hasElfutils = lib.meta.availableOn stdenv.hostPlatform elfutils;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gstreamer";
-  version = "1.28.8";
-
-  outputs = [
-    "bin"
-    "out"
-    "dev"
-  ];
-
-  separateDebugInfo = true;
-
-  src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/gstreamer/gstreamer-${finalAttrs.version}.tar.xz";
-    hash = "sha256-uqjoaYWtZBfMCtbnt5/yiExnecixx6YkDnEhgiyG5SQ=";
-  };
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  __structuredAttrs = true;
-  strictDeps = true;
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gettext
-    bison
-    flex
-    python3
-    makeWrapper
-    glib
-    bash-completion
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libcap # for setcap binary
-  ]
-  ++ lib.optionals withIntrospection [
-    gobject-introspection
-  ]
-  ++ lib.optionals withRust [
-    rustc
-  ]
-  ++ lib.optionals enableDocumentation [
-    hotdoc
-  ];
-
-  buildInputs = [
-    bash-completion
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libcap
-  ]
-  ++ lib.optionals hasElfutils [
-    elfutils
-  ]
-  ++ lib.optionals withLibunwind [
-    libunwind
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_gstreamer
-  ];
-
-  propagatedBuildInputs = [
-    glib
-  ];
-
-  mesonFlags = [
-    "-Dglib_debug=disabled" # cast checks should be disabled on stable releases
-    "-Ddbghelp=disabled" # not needed as we already provide libunwind and libdw, and dbghelp is a fallback to those
-    "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
-    (lib.mesonEnable "ptp-helper" withRust)
-    (lib.mesonEnable "introspection" withIntrospection)
-    (lib.mesonEnable "doc" enableDocumentation)
-    (lib.mesonEnable "libunwind" withLibunwind)
-    (lib.mesonEnable "libdw" (withLibunwind && hasElfutils))
-  ];
-
-  postPatch = ''
-    patchShebangs \
-      gst/parse/get_flex_version.py \
-      gst/parse/gen_grammar.py.in \
-      gst/parse/gen_lex.py.in \
-      libs/gst/helpers/ptp_helper_post_install.sh \
-      scripts/extract-release-date-from-doap-file.py \
-      docs/gst-plugins-doc-cache-generator.py
-  '';
-
-  postInstall = ''
-    for prog in "$bin/bin/"*; do
-        # We can't use --suffix here due to quoting so we craft the export command by hand
-        wrapProgram "$prog" --run 'export GST_PLUGIN_SYSTEM_PATH_1_0=$GST_PLUGIN_SYSTEM_PATH_1_0''${GST_PLUGIN_SYSTEM_PATH_1_0:+:}$(unset _tmp; for profile in $NIX_PROFILES; do _tmp="$profile/lib/gstreamer-1.0''${_tmp:+:}$_tmp"; done; printf '%s' "$_tmp")'
-    done
-  '';
-
-  preFixup = ''
-    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
-    moveToOutput "share/bash-completion" "$bin"
-  '';
-
-  setupHook = ./setup-hook.sh;
-
-  passthru = {
-    tests = {
-      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    };
-    updateScript = directoryListingUpdater { odd-unstable = true; };
-
-    # From around version 1.12.0 on, there is a single CPE identifier for all of GStreamer.
-    # FIXME: Should gst-plugins-rs follow the main GStreamer versioning or its own deviating version?
-    gstreamerCpeParts =
-      let
-        commonGstreamerVersion = finalAttrs.version;
-      in
-      version:
-      lib.warnIf (version != commonGstreamerVersion)
-        ''
-          Detected mismatch between common GStreamer version (${commonGstreamerVersion}) and version used for gstreamerCpeParts (${version}).
-          Note that GStreamer uses a common CPE identifier for its components.
-          Having a deviating version is unusual, but may occur e.g. if overriding a subset of GStreamer libraries.
-        ''
-        (
-          lib.meta.cpeFullVersionWithVendor "gstreamer" version
-          // {
-            product = "gstreamer";
-          }
-        );
-  };
-
-  meta = {
-    description = "Open source multimedia framework";
-    homepage = "https://gstreamer.freedesktop.org";
-    license = lib.licenses.lgpl2Plus;
-    pkgConfigModules = [
-      "gstreamer-controller-1.0"
-    ];
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      AAAAAASomeThingsFailToEvaluate
-    ];
-    identifiers.cpeParts = finalAttrs.passthru.gstreamerCpeParts finalAttrs.version;
-  };
-})
diff --git a/pkgs/development/libraries/gstreamer/core/setup-hook.sh b/pkgs/development/libraries/gstreamer/core/setup-hook.sh
deleted file mode 100644
index 43d839eac7a7..000000000000
--- a/pkgs/development/libraries/gstreamer/core/setup-hook.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-addGstreamer1LibPath () {
-    if test -d "$1/lib/gstreamer-1.0"
-    then
-        addToSearchPath GST_PLUGIN_SYSTEM_PATH_1_0 "$1/lib/gstreamer-1.0"
-    fi
-}
-
-addEnvHooks "$hostOffset" addGstreamer1LibPath
diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
index 33195e8dec01..0db74c9cb410 100644
--- a/pkgs/development/libraries/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/default.nix
@@ -3,56 +3,47 @@
   lib,
   newScope,
   apple-sdk,
-  ipu6ep-camera-hal,
-  ipu6epmtl-camera-hal,
-  ipu75xa-camera-hal,
+  gstreamer,
+  gstreamermm,
+  gst-plugins-base,
+  gst-plugins-good,
+  gst-plugins-bad,
+  gst-plugins-ugly,
+  gst-plugins-rs,
+  gst-rtsp-server,
+  gst-libav,
+  gst-devtools,
+  gst-editing-services,
+  icamerasrc-ipu6,
+  icamerasrc-ipu6ep,
+  icamerasrc-ipu6epmtl,
+  icamerasrc-ipu7x,
+  icamerasrc-ipu75xa,
 }:
 
 lib.makeScope newScope (
   self:
-  let
-    inherit (self) callPackage;
-  in
   {
     apple-sdk_gstreamer = apple-sdk;
 
-    gstreamer = callPackage ./core { };
-
-    gstreamermm = callPackage ./gstreamermm { };
-
-    gst-plugins-base = callPackage ./base { };
-
-    gst-plugins-good = callPackage ./good { };
-
-    gst-plugins-bad = callPackage ./bad { };
-
-    gst-plugins-ugly = callPackage ./ugly { };
-
-    gst-plugins-rs = callPackage ./rs { };
-
-    gst-rtsp-server = callPackage ./rtsp-server { };
-
-    gst-libav = callPackage ./libav { };
-
-    gst-devtools = callPackage ./devtools { };
-
-    gst-editing-services = callPackage ./ges { };
-
-    icamerasrc-ipu6 = callPackage ./icamerasrc { };
-    icamerasrc-ipu6ep = callPackage ./icamerasrc {
-      ipu6-camera-hal = ipu6ep-camera-hal;
-    };
-    icamerasrc-ipu6epmtl = callPackage ./icamerasrc {
-      ipu6-camera-hal = ipu6epmtl-camera-hal;
-    };
-
-    icamerasrc-ipu7x = callPackage ./icamerasrc {
-      ipuVariant = "ipu7";
-    };
-    icamerasrc-ipu75xa = callPackage ./icamerasrc {
-      ipuVariant = "ipu7";
-      ipu7x-camera-hal = ipu75xa-camera-hal;
-    };
+    inherit
+      gstreamer
+      gstreamermm
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-bad
+      gst-plugins-ugly
+      gst-plugins-rs
+      gst-rtsp-server
+      gst-libav
+      gst-devtools
+      gst-editing-services
+      icamerasrc-ipu6
+      icamerasrc-ipu6ep
+      icamerasrc-ipu6epmtl
+      icamerasrc-ipu7x
+      icamerasrc-ipu75xa
+      ;
 
     # note: gst-python is in ../../python-modules/gst-python - called under python3Packages
   }
diff --git a/pkgs/development/libraries/gstreamer/devtools/default.nix b/pkgs/development/libraries/gstreamer/devtools/default.nix
deleted file mode 100644
index e1859e586ae6..000000000000
--- a/pkgs/development/libraries/gstreamer/devtools/default.nix
+++ /dev/null
@@ -1,139 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cairo,
-  meson,
-  ninja,
-  pkg-config,
-  gstreamer,
-  gst-plugins-base,
-  gst-plugins-bad,
-  gst-rtsp-server,
-  python3,
-  gobject-introspection,
-  rustPlatform,
-  rustc,
-  cargo,
-  json-glib,
-  zstd,
-  # Checks meson.is_cross_build(), so even canExecute isn't enough.
-  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
-  hotdoc,
-  directoryListingUpdater,
-  _experimental-update-script-combinators,
-  common-updater-scripts,
-  apple-sdk_gstreamer,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gst-devtools";
-  version = "1.28.8";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/gst-devtools/gst-devtools-${finalAttrs.version}.tar.xz";
-    hash = "sha256-qFJ1+R5CGuVcjsCHeUWaP5P2INKswltuZyPvQ1c8a6U=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs)
-      src
-      cargoRoot
-      ;
-    name = "gst-devtools-${finalAttrs.version}";
-    hash = "sha256-5VYzDwAMyVN2HR/sS8rCwTR7UW/tt60AS7wZMjx+w74=";
-  };
-
-  separateDebugInfo = true;
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gobject-introspection
-    rustPlatform.cargoSetupHook
-    rustc
-    cargo
-  ]
-  ++ lib.optionals enableDocumentation [
-    hotdoc
-  ];
-
-  buildInputs = [
-    cairo
-    python3
-    json-glib
-    zstd
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
-    apple-sdk_gstreamer
-  ];
-
-  propagatedBuildInputs = [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-bad
-    gst-rtsp-server
-  ];
-
-  mesonFlags = [
-    (lib.mesonEnable "doc" enableDocumentation)
-    # dots-viewer requires nix 0.23.2, which is too old to build on loongarch64
-    (lib.mesonEnable "dots_viewer" (!stdenv.hostPlatform.isLoongArch64))
-  ];
-
-  cargoRoot = "dots-viewer";
-
-  passthru = {
-    updateScript =
-      let
-        updateSource = directoryListingUpdater { odd-unstable = true; };
-
-        updateLockfile = {
-          command = [
-            "sh"
-            "-c"
-            ''
-              PATH=${
-                lib.makeBinPath [
-                  common-updater-scripts
-                ]
-              }
-              update-source-version gst_all_1.gst-devtools --ignore-same-version --source-key=cargoDeps.vendorStaging > /dev/null
-            ''
-          ];
-          # Experimental feature: do not copy!
-          supportedFeatures = [ "silent" ];
-        };
-      in
-      _experimental-update-script-combinators.sequence [
-        updateSource
-        updateLockfile
-      ];
-  };
-
-  preFixup = ''
-    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
-  '';
-
-  meta = {
-    description = "Integration testing infrastructure for the GStreamer framework";
-    homepage = "https://gstreamer.freedesktop.org";
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
-    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
-  };
-})
diff --git a/pkgs/development/libraries/gstreamer/ges/default.nix b/pkgs/development/libraries/gstreamer/ges/default.nix
deleted file mode 100644
index 81f6a0386be1..000000000000
--- a/pkgs/development/libraries/gstreamer/ges/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  bash-completion,
-  gst-plugins-base,
-  gst-plugins-bad,
-  gst-devtools,
-  libxml2,
-  flex,
-  gettext,
-  gobject-introspection,
-  # for passthru.gstreamerCpeParts
-  gstreamer,
-  # Checks meson.is_cross_build(), so even canExecute isn't enough.
-  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
-  hotdoc,
-  directoryListingUpdater,
-  apple-sdk_gstreamer,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gst-editing-services";
-  version = "1.28.8";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/gst-editing-services/gst-editing-services-${finalAttrs.version}.tar.xz";
-    hash = "sha256-TZPSMJt9AVKc1eM3X5m/fmnC4yz1nORTOzGlxxGbm1g=";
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
-    gettext
-    gobject-introspection
-    python3
-    flex
-  ]
-  ++ lib.optionals enableDocumentation [
-    hotdoc
-  ];
-
-  buildInputs = [
-    bash-completion
-    libxml2
-    gst-devtools
-    python3
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_gstreamer
-  ];
-
-  propagatedBuildInputs = [
-    gst-plugins-base
-    gst-plugins-bad
-  ];
-
-  mesonFlags = [
-    (lib.mesonEnable "doc" enableDocumentation)
-    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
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
-    description = "Library for creation of audio/video non-linear editors";
-    mainProgram = "ges-launch-1.0";
-    homepage = "https://gstreamer.freedesktop.org";
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
-    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
-  };
-})
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
deleted file mode 100644
index 3355f56bde50..000000000000
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ /dev/null
@@ -1,313 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  replaceVars,
-  meson,
-  nasm,
-  ninja,
-  pkg-config,
-  python3,
-  gst-plugins-base,
-  orc,
-  bzip2,
-  gettext,
-  libGL,
-  libv4l,
-  libdv,
-  libvpx,
-  libdrm,
-  speex,
-  opencore-amr,
-  flac,
-  taglib,
-  libshout,
-  cairo,
-  gdk-pixbuf,
-  libcaca,
-  libsoup_3,
-  libpulseaudio,
-  libintl,
-  libxml2,
-  lame,
-  mpg123,
-  twolame,
-  gtkSupport ? false,
-  gtk3,
-  qt5Support ? false,
-  qt5,
-  qt6Support ? false,
-  qt6,
-  raspiCameraSupport ? false,
-  libraspberrypi,
-  enableJack ? true,
-  libjack2,
-  enableX11 ? stdenv.hostPlatform.isLinux,
-  libxtst,
-  libxi,
-  libxfixes,
-  libxext,
-  libxdamage,
-  ncurses,
-  enableFireWire ? stdenv.hostPlatform.isLinux,
-  libavc1394,
-  libiec61883,
-  enableOSS ? stdenv.hostPlatform.isLinux,
-  enableWayland ? stdenv.hostPlatform.isLinux,
-  wayland,
-  wayland-protocols,
-  libgudev,
-  wavpack,
-  glib,
-  openssl,
-  # for passthru.gstreamerCpeParts
-  gstreamer,
-  # Checks meson.is_cross_build(), so even canExecute isn't enough.
-  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
-  hotdoc,
-  gst-plugins-good,
-  directoryListingUpdater,
-  apple-sdk_gstreamer,
-}:
-
-let
-  # MMAL is not supported on aarch64, see:
-  # https://github.com/raspberrypi/userland/issues/688
-  hostSupportsRaspiCamera = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch32;
-in
-
-assert raspiCameraSupport -> hostSupportsRaspiCamera;
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gst-plugins-good";
-  version = "1.28.8";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/gst-plugins-good/gst-plugins-good-${finalAttrs.version}.tar.xz";
-    hash = "sha256-p2cO2QDT0DvnRNJcGHOyOYlumoLObRf4/rxv/7rulSE=";
-  };
-
-  patches = [
-    # dlopen libsoup_3 with an absolute path
-    (replaceVars ./souploader.diff {
-      nixLibSoup3Path = "${lib.getLib libsoup_3}/lib";
-    })
-  ];
-
-  separateDebugInfo = true;
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  depsBuildBuild = [ pkg-config ];
-
-  nativeBuildInputs = [
-    pkg-config
-    python3
-    meson
-    ninja
-    gettext
-    orc
-    libshout
-    glib
-  ]
-  # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/bb7069bd6fff80e8599d6e79f3f000b83dbce4d6/subprojects/gst-plugins-good/meson.build#L435-443
-  ++ lib.optionals stdenv.hostPlatform.isx86_64 [
-    nasm
-  ]
-  ++ lib.optionals enableDocumentation [
-    hotdoc
-  ]
-  ++ lib.optionals qt5Support (
-    with qt5;
-    [
-      qtbase
-      qttools
-    ]
-  )
-  ++ lib.optionals qt6Support (
-    with qt6;
-    [
-      qtbase
-      qttools
-    ]
-  )
-  ++ lib.optionals enableWayland [
-    wayland-protocols
-  ];
-
-  buildInputs = [
-    gst-plugins-base
-    orc
-    bzip2
-    libdv
-    libvpx
-    speex
-    opencore-amr
-    flac
-    taglib
-    cairo
-    gdk-pixbuf
-    libcaca
-    libsoup_3
-    libshout
-    libxml2
-    lame
-    mpg123
-    twolame
-    libintl
-    ncurses
-    wavpack
-    openssl
-  ]
-  ++ lib.optionals raspiCameraSupport [
-    libraspberrypi
-  ]
-  ++ lib.optionals enableX11 [
-    libxext
-    libxfixes
-    libxdamage
-    libxtst
-    libxi
-  ]
-  ++ lib.optionals gtkSupport [
-    # for gtksink
-    gtk3
-  ]
-  ++ lib.optionals qt5Support (
-    with qt5;
-    [
-      qtbase
-      qtdeclarative
-      qtwayland
-      qtx11extras
-    ]
-  )
-  ++ lib.optionals qt6Support (
-    with qt6;
-    [
-      qtbase
-      qtdeclarative
-      qtwayland
-    ]
-  )
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libdrm
-    libGL
-    libv4l
-    libpulseaudio
-    libgudev
-  ]
-  ++ lib.optionals enableFireWire [
-    libavc1394
-    libiec61883
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_gstreamer
-  ]
-  ++ lib.optionals enableWayland [
-    wayland
-  ]
-  ++ lib.optionals enableJack [
-    libjack2
-  ];
-
-  mesonFlags =
-    lib.mapAttrsToList lib.mesonEnable {
-      orc = true;
-      orc-compiler = true;
-      nls = true;
-
-      tests = finalAttrs.finalPackage.doCheck;
-
-      examples = false; # requires many dependencies and probably not useful for our users
-      glib_debug = false; # cast checks should be disabled on stable releases
-      doc = enableDocumentation;
-      asm = true;
-      qt5 = qt5Support;
-      qt6 = qt6Support;
-      gtk3 = gtkSupport;
-      ximagesrc = enableX11; # Linux-only
-      jack = enableJack;
-
-      aalib = false;
-
-      # Linux only
-      dv1394 = enableFireWire;
-      oss = enableOSS;
-      oss4 = enableOSS;
-      pulse = stdenv.hostPlatform.isLinux; # TODO check if we can keep this enabled
-      v4l2 = stdenv.hostPlatform.isLinux;
-      v4l2-gudev = stdenv.hostPlatform.isLinux;
-
-      rpicamsrc = raspiCameraSupport;
-    }
-    ++ lib.optionals raspiCameraSupport [
-      (lib.mesonOption "rpi-header-dir" "${lib.getDev libraspberrypi}/include")
-      (lib.mesonOption "rpi-lib-dir" "${lib.getLib libraspberrypi}/lib")
-    ];
-
-  postPatch = ''
-    patchShebangs \
-      scripts/extract-release-date-from-doap-file.py \
-      ext/qt6/qsb-wrapper.py
-  '';
-
-  env = {
-    NIX_LDFLAGS =
-      # linking error on Darwin and musl systems
-      # https://github.com/NixOS/nixpkgs/pull/70690#issuecomment-553694896
-      lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMusl) "-lncurses";
-  };
-
-  # fails 1 tests with "Unexpected critical/warning: g_object_set_is_valid_property: object class 'GstRtpStorage' has no property named ''"
-  doCheck = false;
-
-  # must be explicitly set since 5590e365
-  dontWrapQtApps = true;
-
-  # Note: gst-plugins-good produces no pkg-config files unless building static libraries
-  preFixup = ''
-    moveToOutput "lib/gstreamer-1.0/pkgconfig" "$dev"
-  '';
-
-  passthru = {
-    tests = {
-      gtk = gst-plugins-good.override {
-        gtkSupport = true;
-      };
-      qt5 = gst-plugins-good.override {
-        qt5Support = true;
-      };
-      qt6 = gst-plugins-good.override {
-        qt6Support = true;
-      };
-    }
-    // lib.optionalAttrs hostSupportsRaspiCamera {
-      raspiCamera = gst-plugins-good.override {
-        raspiCameraSupport = true;
-      };
-    };
-
-    updateScript = directoryListingUpdater { odd-unstable = true; };
-  };
-
-  meta = {
-    description = "GStreamer Good Plugins";
-    homepage = "https://gstreamer.freedesktop.org";
-    longDescription = ''
-      a set of plug-ins that we consider to have good quality code,
-      correct functionality, our preferred license (LGPL for the plug-in
-      code, LGPL or LGPL-compatible for the supporting library).
-    '';
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
-    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
-  };
-})
diff --git a/pkgs/development/libraries/gstreamer/good/souploader.diff b/pkgs/development/libraries/gstreamer/good/souploader.diff
deleted file mode 100644
index 56736d12a9ab..000000000000
--- a/pkgs/development/libraries/gstreamer/good/souploader.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/ext/soup/gstsouploader.c b/ext/soup/gstsouploader.c
-index 41f3aa3783..451e15b40d 100644
---- a/ext/soup/gstsouploader.c
-+++ b/ext/soup/gstsouploader.c
-@@ -178,7 +178,7 @@ gst_soup_load_library (void)
-       GST_DEBUG ("LibSoup 2 found");
-     } else {
-       GST_DEBUG ("Trying all libsoups");
--      libsoup_sonames[0] = LIBSOUP_3_SONAME;
-+      libsoup_sonames[0] = "@nixLibSoup3Path@/" LIBSOUP_3_SONAME;
-       libsoup_sonames[1] = LIBSOUP_2_SONAME;
-     }
- 
diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
deleted file mode 100644
index 891cfb19c8e8..000000000000
--- a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  file,
-  glibmm_2_4,
-  gst_all_1,
-  gnome,
-  apple-sdk_gstreamer,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gstreamermm";
-  version = "1.10.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gstreamermm/${lib.versions.majorMinor finalAttrs.version}/gstreamermm-${finalAttrs.version}.tar.xz";
-    hash = "sha256-vlj+nvfX45JWjshegKhPRzCtv5H7A1X/fXxhZnXqjWA=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "gstreamermm-${finalAttrs.version}.fix-build-against-glib-2.68.patch";
-      url = "https://gitlab.gnome.org/GNOME/gstreamermm/-/commit/37116547fb5f9066978e39b4cf9f79f2154ad425.patch";
-      hash = "sha256-YHtmOiOl4POwas3eWHsew3IyGK7Aq22MweBm3JPwyBM=";
-    })
-  ];
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_gstreamer
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    file
-  ];
-
-  propagatedBuildInputs = [
-    glibmm_2_4
-    gst_all_1.gst-plugins-base
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      attrPath = "gst_all_1.gstreamermm";
-      packageName = "gstreamermm";
-      versionPolicy = "odd-unstable";
-    };
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-  };
-
-  meta = {
-    description = "C++ interface for GStreamer";
-    homepage = "https://gstreamer.freedesktop.org/bindings/cplusplus.html";
-    license = lib.licenses.lgpl21Plus;
-    pkgConfigModules = [ "gstreamermm-1.0" ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ romildo ];
-  };
-
-})
diff --git a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
index 6f734ae68aca..a80e83f3ac9a 100644
--- a/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
+++ b/pkgs/development/libraries/gstreamer/icamerasrc/default.nix
@@ -10,7 +10,7 @@
   ipuVariant ? "ipu6",
   libdrm,
   libva,
-  apple-sdk_gstreamer,
+  apple-sdk,
 }:
 let
   ipu-camera-hal =
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libva
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_gstreamer
+    apple-sdk
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
diff --git a/pkgs/development/libraries/gstreamer/libav/default.nix b/pkgs/development/libraries/gstreamer/libav/default.nix
deleted file mode 100644
index ec64a8646acd..000000000000
--- a/pkgs/development/libraries/gstreamer/libav/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  gstreamer,
-  gst-plugins-base,
-  gettext,
-  ffmpeg-headless,
-  # Checks meson.is_cross_build(), so even canExecute isn't enough.
-  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
-  hotdoc,
-  directoryListingUpdater,
-  apple-sdk_gstreamer,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gst-libav";
-  version = "1.28.8";
-
-  src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/gst-libav/gst-libav-${finalAttrs.version}.tar.xz";
-    hash = "sha256-mK09f4kyxJXiaHCJA/HDOI1fJqDbNHJ6n4Ye4jtyQXc=";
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
-    gettext
-    pkg-config
-    python3
-  ]
-  ++ lib.optionals enableDocumentation [
-    hotdoc
-  ];
-
-  buildInputs = [
-    gstreamer
-    gst-plugins-base
-    ffmpeg-headless
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_gstreamer
-  ];
-
-  mesonFlags = lib.mapAttrsToList lib.mesonEnable {
-    doc = enableDocumentation;
-    tests = finalAttrs.finalPackage.doCheck;
-  };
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
-    description = "FFmpeg plugin for GStreamer";
-    homepage = "https://gstreamer.freedesktop.org";
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
-    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
-  };
-})
diff --git a/pkgs/development/libraries/gstreamer/rs/default.nix b/pkgs/development/libraries/gstreamer/rs/default.nix
deleted file mode 100644
index 9beb6afa85d0..000000000000
--- a/pkgs/development/libraries/gstreamer/rs/default.nix
+++ /dev/null
@@ -1,367 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  rustPlatform,
-  meson,
-  ninja,
-  python3,
-  pkg-config,
-  rustc,
-  cargo,
-  cargo-c,
-  lld,
-  nasm,
-  cmake,
-  libGL,
-  gstreamer,
-  gst-plugins-base,
-  gst-plugins-good,
-  gst-plugins-bad,
-  gst-plugins-ugly,
-  gtk4,
-  cairo,
-  csound,
-  dav1d,
-  libsodium,
-  libwebp,
-  openssl,
-  pango,
-
-  jq,
-  writeTextFile,
-  validatePkgConfig,
-  testers,
-  nix-update-script,
-  # specifies a limited subset of plugins to build (the default `null` means all plugins supported on the stdenv platform)
-  plugins ? null,
-  withGtkPlugins ? true,
-  # Checks meson.is_cross_build(), so even canExecute isn't enough.
-  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform && plugins == null,
-  hotdoc,
-  apple-sdk_gstreamer,
-}:
-
-let
-  # checked against upstream meson_options.txt in postConfigure
-  # ordered according plugin list in README.md for readability
-  # validate plugin is excluded here and in the verification script below
-  validPlugins = {
-    # generic
-    file = [ ];
-    gopbuffer = [ ];
-    inter = [ ];
-    originalbuffer = [ ];
-    streamgrouper = [ ];
-    sodium = [ libsodium ];
-    threadshare = [ ];
-
-    # net
-    aws = [ openssl ];
-    deepgram = [ ];
-    hlsmultivariantsink = [ ];
-    hlssink3 = [ ];
-    icecast = [ ];
-    mpegtslive = [ ];
-    ndi = [ ];
-    onvif = [ pango ];
-    quinn = [ ];
-    raptorq = [ ];
-    reqwest = [ openssl ];
-    rtp = [ ];
-    rtsp = [ ];
-    webrtc = [
-      gst-plugins-bad
-      openssl
-    ];
-    webrtchttp = [
-      gst-plugins-bad
-      openssl
-    ];
-
-    # audio
-    audiofx = [ ];
-    audioparsers = [ ];
-    claxon = [ ];
-    csound = [ csound ];
-    demucs = [ ];
-    elevenlabs = [ ];
-    lewton = [ ];
-    speechmatics = [ ];
-    spotify = [ ];
-    whisper = [ ];
-
-    # video
-    cdg = [ ];
-    closedcaption = [ pango ];
-    dav1d = [ dav1d ];
-    ffv1 = [ ];
-    gif = [ ];
-    gtk4 = [ gtk4 ];
-    hsv = [ ];
-    png = [ ];
-    rav1e = [ ];
-    skia = [ ];
-    videofx = [ cairo ];
-    # would require libvvdec
-    vvdec = [ ];
-    webp = [ libwebp ];
-
-    # mux
-    flavors = [ ];
-    isobmff = [ ];
-
-    # text
-    textaccumulate = [ ];
-    textahead = [ ];
-    json = [ ];
-    regex = [ ];
-    textwrap = [ ];
-
-    # utils
-    fallbackswitch = [ gtk4 ];
-    livesync = [ gtk4 ];
-    togglerecord = [ gtk4 ];
-    tracers = [ ];
-    uriplaylistbin = [ ];
-    debugseimetainserter = [ ];
-
-    # analytics
-    analytics = [ gst-plugins-bad ];
-    burn = [ ];
-  };
-
-  selectedPlugins =
-    if plugins != null then
-      lib.unique (lib.sort lib.lessThan plugins)
-    else
-      lib.subtractLists (
-        [
-          # tests have weird failure on x86, does not currently work on arm or darwin
-          # csound rust package currently incompatible with csound >= 7.x
-          "csound"
-
-          # test failures
-          "isobmff"
-          "webrtc"
-
-          "vvdec" # libvvdec not currently packaged
-          "skia" # skia-bindings requires configuration to link against system libraries
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-          "raptorq" # pointer alignment failure in tests on aarch64
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [
-          "reqwest" # tests hang on darwin
-          "threadshare" # tests cannot bind to localhost on darwin
-          "uriplaylistbin" # thread reqwest-internal-sync-runtime attempred to create a NULL object (in test_cache)
-          "webp" # not supported on darwin (upstream crate issue)
-        ]
-        ++ lib.optionals (!gst-plugins-base.glEnabled || !withGtkPlugins) [
-          # these require gstreamer-gl
-          "gtk4"
-          "livesync"
-          "fallbackswitch"
-          "togglerecord"
-        ]
-      ) (lib.attrNames validPlugins);
-
-  rsPrefixedPlugins = [
-    "analytics"
-    "audiofx"
-    "audioparsers"
-    "closedcaption"
-    "file"
-    "inter"
-    "onvif"
-    "png"
-    "rtp"
-    "rtsp"
-    "tracers"
-    "videofx"
-    "webp"
-    "webrtc"
-  ];
-
-  pkgConfigName =
-    name:
-    if name == "flavors" then
-      "gstrsflv"
-    else
-      (if lib.elem name rsPrefixedPlugins then "gstrs${name}" else "gst${name}");
-  pkgConfigNames = map pkgConfigName selectedPlugins;
-
-  invalidPlugins = lib.subtractLists (lib.attrNames validPlugins) selectedPlugins;
-
-  validPluginFile = writeTextFile {
-    name = "known-plugin-names.txt";
-    text = lib.concatLines (lib.attrNames validPlugins);
-  };
-
-  # aws-lc-rs has no pregenerated bindings for exotic platforms
-  # https://aws.github.io/aws-lc-rs/platform_support.html
-  # whisper requires bindgen
-  requiresBindgen =
-    !(stdenv.hostPlatform.isx86 || stdenv.hostPlatform.isAarch64) || lib.elem "whisper" selectedPlugins;
-in
-assert lib.assertMsg (invalidPlugins == [ ])
-  "Invalid gst-plugins-rs plugin${
-    lib.optionalString (lib.length invalidPlugins > 1) "s"
-  }: ${lib.concatStringsSep ", " invalidPlugins}";
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gst-plugins-rs";
-  version = "0.15.3";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitLab {
-    domain = "gitlab.freedesktop.org";
-    owner = "gstreamer";
-    repo = "gst-plugins-rs";
-    rev = finalAttrs.version;
-    hash = "sha256-DO5Dk9xjqWTI4ORzlHYPc/O/tyHfSyh7+YCzES5ZiHs=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src;
-    name = "gst-plugins-rs-${finalAttrs.version}";
-    hash = "sha256-EHikshVeaBzyx9+GBIkOPii63T12BobWdW6nTBLzwU8=";
-  };
-
-  postConfigure = ''
-    meson introspect . --buildoptions | \
-      jq -r 'map(select(.description | test("Build .+ plugin")) | .name | select(. != "validate")) | sort | .[]' \
-      > valid-plugin-names.txt
-    echo "checking for consistency between validPlugins and meson_options.txt"
-    diff -u ${validPluginFile} valid-plugin-names.txt
-  '';
-
-  patches = [
-    ./doctest-fixes.patch
-  ];
-
-  postPatch = ''
-    patchShebangs cargo_wrapper.py dependencies.py
-  '';
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    rustPlatform.cargoSetupHook
-    meson
-    ninja
-    python3
-    python3.pkgs.tomli
-    pkg-config
-    rustc
-    cargo
-    cargo-c
-    jq
-    nasm
-    validatePkgConfig
-  ]
-  ++ lib.optionals requiresBindgen [
-    cmake
-    rustPlatform.bindgenHook
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    lld
-  ]
-  ++ lib.optionals enableDocumentation [
-    hotdoc
-  ];
-
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { NIX_CFLAGS_LINK = "-fuse-ld=lld"; };
-
-  buildInputs = [
-    gstreamer
-    gst-plugins-base
-    libGL
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_gstreamer
-  ]
-  ++ lib.concatMap (plugin: lib.getAttr plugin validPlugins) selectedPlugins;
-
-  checkInputs = [
-    gst-plugins-good
-    gst-plugins-bad
-    gst-plugins-ugly
-  ];
-
-  mesonFlags = (map (plugin: lib.mesonEnable plugin true) selectedPlugins) ++ [
-    (lib.mesonOption "sodium-source" "system")
-    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
-    (lib.mesonEnable "doc" enableDocumentation)
-  ];
-
-  # turn off all auto plugins since we use a list of plugins we generate
-  mesonAutoFeatures = "disabled";
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
-  # csound lib dir must be manually specified for it to build
-  preConfigure = lib.optionalString (lib.elem "csound" selectedPlugins) ''
-    export CSOUND_LIB_DIR=${lib.getLib csound}/lib
-  '';
-
-  mesonCheckFlags = [ "--verbose" ];
-
-  # required for icecast tests
-  __darwinAllowLocalNetworking =
-    finalAttrs.finalPackage.doCheck && lib.elem "icecast" selectedPlugins;
-
-  preCheck = ''
-    # Fontconfig error: No writable cache directories
-    export XDG_CACHE_HOME="$(mktemp -d)"
-    export GST_PLUGIN_PATH="$(realpath "target/${stdenv.hostPlatform.rust.cargoShortTarget}/$cargoBuildType")"
-    export GST_PLUGIN_SCANNER="${lib.getLib gstreamer}/libexec/gstreamer-1.0/gst-plugin-scanner"
-  '';
-
-  postInstall = ''
-    install -Dm444 -t ''${!outputDev}/lib/pkgconfig plugins/gst*.pc
-  '';
-
-  doInstallCheck =
-    (lib.elem "webp" selectedPlugins) && !stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isElf;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    readelf -a $out/lib/gstreamer-1.0/libgstrswebp.so | grep -F 'Shared library: [libwebpdemux.so'
-    runHook postInstallCheck
-  '';
-
-  passthru = {
-    tests.pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-      versionCheck = true;
-    };
-    updateScript = nix-update-script {
-      # use numbered releases rather than gstreamer-* releases
-      # this matches upstream's recommendation: https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs/-/issues/470#note_2202772
-      extraArgs = [
-        "--version-regex"
-        "([0-9.]+)"
-      ];
-    };
-  };
-
-  meta = {
-    description = "GStreamer plugins written in Rust";
-    mainProgram = "gst-webrtc-signalling-server";
-    homepage = "https://gitlab.freedesktop.org/gstreamer/gst-plugins-rs";
-    license = with lib.licenses; [
-      mpl20
-      asl20
-      mit
-      lgpl21Plus
-    ];
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
-    pkgConfigModules = pkgConfigNames;
-  };
-})
diff --git a/pkgs/development/libraries/gstreamer/rs/doctest-fixes.patch b/pkgs/development/libraries/gstreamer/rs/doctest-fixes.patch
deleted file mode 100644
index 5ada0c1409c5..000000000000
--- a/pkgs/development/libraries/gstreamer/rs/doctest-fixes.patch
+++ /dev/null
@@ -1,98 +0,0 @@
-diff --git a/audio/elevenlabs/src/synthesizer/imp.rs b/audio/elevenlabs/src/synthesizer/imp.rs
-index c31cb4f4d..a55b4fbb6 100644
---- a/audio/elevenlabs/src/synthesizer/imp.rs
-+++ b/audio/elevenlabs/src/synthesizer/imp.rs
-@@ -21,7 +21,7 @@
- //!
- //! Example usage with srt file as input:
- //!
--//! ```
-+//! ```sh
- //! gst-launch-1.0 filesrc location=/home/meh/Documents/chaplin-fr-shifted.srt ! \
- //! subparse ! clocksync ! queue ! \
- //! elevenlabssynthesizer voice-id=kENkNtk0xyzG09WW40xE overflow=shift api-key=XXX ! autoaudiosink
-diff --git a/audio/whisper/src/transcriber/imp.rs b/audio/whisper/src/transcriber/imp.rs
-index 28e5446ce..939a66138 100644
---- a/audio/whisper/src/transcriber/imp.rs
-+++ b/audio/whisper/src/transcriber/imp.rs
-@@ -34,21 +34,21 @@
-  * The element re-exports the features exposed by the whisper-rs crate to select backends, this is
-  * an example for building the element with CUDA support enabled:
-  *
-- * ```
-+ * ```sh
-  * cargo build --features=cuda
-  * ```
-  *
-  * You can download models using the [whisper.cpp download script], this is an example for
-  * downloading the large-v3 model:
-  *
-- * ```
-+ * ```sh
-  * ./download-ggml-model.sh large-v3
-  * ```
-  *
-  * Equipped with this, this is an example for running live inference with the element introducing a
-  * 6 seconds latency:
-  *
-- * ```
-+ * ```sh
-  * gst-launch-1.0 filesrc location=/home/meh/Music/chaplin.wav ! \
-  *   wavparse ! audioconvert ! audioresample ! clocksync ! \
-  *   queue max-size-time=5000000000 max-size-buffers=0 max-size-bytes=0 ! \
-diff --git a/utils/debugseimetainserter/src/debugseimetainserter/mod.rs b/utils/debugseimetainserter/src/debugseimetainserter/mod.rs
-index a1d8d83ed..e090c6afd 100644
---- a/utils/debugseimetainserter/src/debugseimetainserter/mod.rs
-+++ b/utils/debugseimetainserter/src/debugseimetainserter/mod.rs
-@@ -12,7 +12,7 @@
-  * Adds GstVideoSEIUserDataUnregisteredMeta to video buffers for testing SEI insertion.
-  *
-  * ## Example launch line
-- * ```
-+ * ```sh
-  * gst-launch-1.0 videotestsrc ! x264enc ! h264parse ! \
-  *   debugseimetainserter uuid=12345678-1234-1234-1234-123456789abc data="test payload" ! \
-  *   h264seiinserter ! filesink location=output.h264
-diff --git a/utils/tracers/src/pipeline_snapshot/imp.rs b/utils/tracers/src/pipeline_snapshot/imp.rs
-index 6e4d5c54e..cccfbdc82 100644
---- a/utils/tracers/src/pipeline_snapshot/imp.rs
-+++ b/utils/tracers/src/pipeline_snapshot/imp.rs
-@@ -33,23 +33,23 @@
-  * - `dot-prefix` (string, default: "pipeline-snapshot-"): when dumping pipelines to a `dot` file each file is named `$prefix$pipeline_name.dot`.
-  * - `dot-ts` (boolean, default: "true"): if the current timestamp should be added as a prefix to each pipeline `dot` file.
-  * - `cleanup-mode` (enum, default: "none"): Determines how .dot files are cleaned up:
-- *     - "initial": Removes all existing .dot files from the target folder when the tracer starts
-- *     - "automatic": Performs cleanup before each snapshot. If folder-mode is enabled, cleans up .dot files within folders.
-- *                    If folder-mode is None, cleans up .dot files directly in the target directory
-- *     - "none": Never removes any .dot files
-+ *   - "initial": Removes all existing .dot files from the target folder when the tracer starts
-+ *   - "automatic": Performs cleanup before each snapshot. If folder-mode is enabled, cleans up .dot files within folders.
-+ *    if folder-mode is None, cleans up .dot files directly in the target directory
-+ *   - "none": Never removes any .dot files
-  * - `folder-mode` (enum, default: "none"): Controls how .dot files are organized in folders:
-- *     - "none": All .dot files are stored directly in the target directory without subfolder organization
-- *     - "numbered": Creates a new numbered folder (starting from 0) for each snapshot operation
-- *     - "timed": Creates a new folder named with the current timestamp for each snapshot operation
-+ *   - "none": All .dot files are stored directly in the target directory without subfolder organization
-+ *   - "numbered": Creates a new numbered folder (starting from 0) for each snapshot operation
-+ *   - "timed": Creates a new folder named with the current timestamp for each snapshot operation
-  * - `dots-viewer-websocket-url`: A websocket URL to connect to a dots-viewer server instance,
-- *                                allowing the user to snapshot running pipelines from the web
--*                                page. To trigger a snapshot, the user should send a json message
--*                                with the following format:
--*                                ```json
--*                                {
--*                                    "type": "Snapshot"
--*                                }
--*                                ```
-+ *    allowing the user to snapshot running pipelines from the web
-+ *    page. To trigger a snapshot, the user should send a json message
-+ *    with the following format:
-+ *    ```json
-+ *    {
-+ *        "type": "Snapshot"
-+ *    }
-+ *    ```
-  *
-  * Examples:
-  *
diff --git a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix b/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
deleted file mode 100644
index e436bd36a00f..000000000000
--- a/pkgs/development/libraries/gstreamer/rtsp-server/default.nix
+++ /dev/null
@@ -1,91 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  gettext,
-  gobject-introspection,
-  gst-plugins-base,
-  gst-plugins-bad,
-  # only for passthru.gstreamerCpeParts
-  gstreamer,
-  # Checks meson.is_cross_build(), so even canExecute isn't enough.
-  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
-  hotdoc,
-  directoryListingUpdater,
-  apple-sdk_gstreamer,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gst-rtsp-server";
-  version = "1.28.8";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/gst-rtsp-server/gst-rtsp-server-${finalAttrs.version}.tar.xz";
-    hash = "sha256-WRge0hpbwFM/tPd8t7xgBdiTZeg0sMEpSvuatffZb+A=";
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
-    gettext
-    gobject-introspection
-    pkg-config
-    python3
-  ]
-  ++ lib.optionals enableDocumentation [
-    hotdoc
-  ];
-
-  buildInputs = [
-    gst-plugins-base
-    gst-plugins-bad
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_gstreamer
-  ];
-
-  mesonFlags = [
-    "-Dglib_debug=disabled" # cast checks should be disabled on stable releases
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
-    description = "GStreamer RTSP server";
-    homepage = "https://gstreamer.freedesktop.org";
-    longDescription = ''
-      A library on top of GStreamer for building an RTSP server.
-    '';
-    license = lib.licenses.lgpl2Plus;
-    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ bkchr ];
-  };
-})
diff --git a/pkgs/development/libraries/gstreamer/ugly/default.nix b/pkgs/development/libraries/gstreamer/ugly/default.nix
deleted file mode 100644
index d31ee06b3440..000000000000
--- a/pkgs/development/libraries/gstreamer/ugly/default.nix
+++ /dev/null
@@ -1,131 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  python3,
-  gst-plugins-base,
-  orc,
-  gettext,
-  a52dec,
-  libcdio,
-  libdvdread,
-  libmad,
-  libmpeg2,
-  x264,
-  libintl,
-  lib,
-  enableGplPlugins ? true,
-  # only for passthru.gstreamerCpeParts
-  gstreamer,
-  # Checks meson.is_cross_build(), so even canExecute isn't enough.
-  enableDocumentation ? stdenv.hostPlatform == stdenv.buildPlatform,
-  hotdoc,
-  directoryListingUpdater,
-  gst-plugins-ugly,
-  apple-sdk_gstreamer,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gst-plugins-ugly";
-  version = "1.28.8";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchurl {
-    url = "https://gstreamer.freedesktop.org/src/gst-plugins-ugly/gst-plugins-ugly-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Ua5TAC47vp7Q8iFQIMWiSL8O1BudmipOECuFg/7athw=";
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
-    gettext
-    pkg-config
-    python3
-  ]
-  ++ lib.optionals enableDocumentation [
-    hotdoc
-  ];
-
-  buildInputs = [
-    gst-plugins-base
-    orc
-    libintl
-  ]
-  ++ lib.optionals enableGplPlugins [
-    a52dec
-    libcdio
-    libdvdread
-    libmad
-    libmpeg2
-    x264
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_gstreamer
-  ];
-
-  mesonFlags = [
-    "-Dglib_debug=disabled" # cast checks should be disabled on stable releases
-    "-Dsidplay=disabled" # sidplay / sidplay/player.h isn't packaged in nixpkgs as of writing
-    (lib.mesonEnable "doc" enableDocumentation)
-  ]
-  ++ (
-    if enableGplPlugins then
-      [
-        "-Dgpl=enabled"
-      ]
-    else
-      [
-        "-Da52dec=disabled"
-        "-Dcdio=disabled"
-        "-Ddvdread=disabled"
-        "-Dmpeg2dec=disabled"
-        "-Dsidplay=disabled"
-        "-Dx264=disabled"
-      ]
-  );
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
-    tests = {
-      lgplOnly = gst-plugins-ugly.override {
-        enableGplPlugins = false;
-      };
-    };
-
-    updateScript = directoryListingUpdater { odd-unstable = true; };
-  };
-
-  meta = {
-    description = "Gstreamer Ugly Plugins";
-    homepage = "https://gstreamer.freedesktop.org";
-    longDescription = ''
-      a set of plug-ins that have good quality and correct functionality,
-      but distributing them might pose problems.  The license on either
-      the plug-ins or the supporting libraries might not be how we'd
-      like. The code might be widely known to present patent problems.
-    '';
-    license = if enableGplPlugins then lib.licenses.gpl2Plus else lib.licenses.lgpl2Plus;
-    identifiers.cpeParts = gstreamer.passthru.gstreamerCpeParts finalAttrs.version;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ AAAAAASomeThingsFailToEvaluate ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84975494cd37..dbe0cb9398a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6747,6 +6747,31 @@ with pkgs;
     theme-spring = callPackage ../servers/icingaweb2/theme-spring { };
   };
 
+  inherit
+    ({
+      icamerasrc-ipu6 = callPackage ../development/libraries/gstreamer/icamerasrc { };
+      icamerasrc-ipu6ep = callPackage ../development/libraries/gstreamer/icamerasrc {
+        ipu6-camera-hal = ipu6ep-camera-hal;
+      };
+      icamerasrc-ipu6epmtl = callPackage ../development/libraries/gstreamer/icamerasrc {
+        ipu6-camera-hal = ipu6epmtl-camera-hal;
+      };
+
+      icamerasrc-ipu7x = callPackage ../development/libraries/gstreamer/icamerasrc {
+        ipuVariant = "ipu7";
+      };
+      icamerasrc-ipu75xa = callPackage ../development/libraries/gstreamer/icamerasrc {
+        ipuVariant = "ipu7";
+        ipu7x-camera-hal = ipu75xa-camera-hal;
+      };
+    })
+    icamerasrc-ipu6
+    icamerasrc-ipu6ep
+    icamerasrc-ipu6epmtl
+    icamerasrc-ipu7x
+    icamerasrc-ipu75xa
+    ;
+
   inspircdMinimal = inspircd.override { extraModules = [ ]; };
 
   inherit (callPackages ../by-name/je/jetty { })
