From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/32] mixxx: move to by-name/
Date: Tue, 21 Oct 2025 00:10:36 +0000
Message-ID: <454032.patch.c8a90d6bb490@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/c8a90d6bb4906539aea1a1935148081d452ab162
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mixxx/default.nix | 163 ----------------------
 pkgs/by-name/mi/mixxx/package.nix         | 158 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   2 -
 3 files changed, 158 insertions(+), 165 deletions(-)
 delete mode 100644 pkgs/applications/audio/mixxx/default.nix
 create mode 100644 pkgs/by-name/mi/mixxx/package.nix

diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
deleted file mode 100644
index 82bd51e8ad17..000000000000
--- a/pkgs/applications/audio/mixxx/default.nix
+++ /dev/null
@@ -1,163 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  chromaprint,
-  cmake,
-  faad2,
-  ffmpeg,
-  fftw,
-  flac,
-  gbenchmark,
-  glibcLocales,
-  gtest,
-  hidapi,
-  lame,
-  libebur128,
-  libdjinterop,
-  libGLU,
-  libid3tag,
-  libkeyfinder,
-  libmad,
-  libmodplug,
-  libopus,
-  libsecret,
-  libshout,
-  libsndfile,
-  libusb1,
-  libvorbis,
-  libxcb,
-  lilv,
-  lv2,
-  microsoft-gsl,
-  mp4v2,
-  opusfile,
-  pkg-config,
-  portaudio,
-  portmidi,
-  protobuf,
-  qt5compat,
-  qtbase,
-  qtdeclarative,
-  qtkeychain,
-  qtsvg,
-  rubberband,
-  serd,
-  sord,
-  soundtouch,
-  sratom,
-  sqlite,
-  taglib,
-  upower,
-  vamp-plugin-sdk,
-  wavpack,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mixxx";
-  version = "2.5.3";
-
-  src = fetchFromGitHub {
-    owner = "mixxxdj";
-    repo = "mixxx";
-    rev = version;
-    hash = "sha256-WmYoblIVygLnjNaFnRoEHmfnQcaBtIVOBZicEwD4NMw=";
-  };
-
-  # Should be removed when bumping to 2.6.x
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-warn "LIBDJINTEROP_VERSION 0.24.3" "LIBDJINTEROP_VERSION 0.26.1"
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    chromaprint
-    faad2
-    ffmpeg
-    fftw
-    flac
-    gbenchmark
-    glibcLocales
-    gtest
-    hidapi
-    lame
-    libebur128
-    libGLU
-    libid3tag
-    libdjinterop
-    libkeyfinder
-    libmad
-    libmodplug
-    libopus
-    libsecret
-    libshout
-    libsndfile
-    libusb1
-    libvorbis
-    libxcb
-    lilv
-    lv2
-    microsoft-gsl
-    mp4v2
-    opusfile
-    portaudio
-    portmidi
-    protobuf
-    qt5compat
-    qtbase
-    qtdeclarative
-    qtkeychain
-    qtsvg
-    rubberband
-    serd
-    sord
-    soundtouch
-    sratom
-    sqlite
-    taglib
-    upower
-    vamp-plugin-sdk
-    wavpack
-  ];
-
-  qtWrapperArgs = [ "--set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive" ];
-
-  # mixxx installs udev rules to DATADIR instead of SYSCONFDIR
-  # let's disable this and install udev rules manually via postInstall
-  # see https://github.com/mixxxdj/mixxx/blob/2.3.5/CMakeLists.txt#L1381-L1392
-  cmakeFlags = [
-    "-DINSTALL_USER_UDEV_RULES=OFF"
-    # "BUILD_TESTING=OFF" must imply "BUILD_BENCH=OFF"
-    "-DBUILD_BENCH=OFF"
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    rules="$src/res/linux/mixxx-usb-uaccess.rules"
-    if [ ! -f "$rules" ]; then
-        echo "$rules is missing, must update the Nix file."
-        exit 1
-    fi
-    mkdir -p "$out/lib/udev/rules.d"
-    cp "$rules" "$out/lib/udev/rules.d/69-mixxx-usb-uaccess.rules"
-  '';
-
-  meta = {
-    homepage = "https://mixxx.org";
-    description = "Digital DJ mixing software";
-    mainProgram = "mixxx";
-    changelog = "https://github.com/mixxxdj/mixxx/blob/${version}/CHANGELOG.md";
-    license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [
-      benley
-      bfortz
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/mi/mixxx/package.nix b/pkgs/by-name/mi/mixxx/package.nix
new file mode 100644
index 000000000000..ee9cbed563a7
--- /dev/null
+++ b/pkgs/by-name/mi/mixxx/package.nix
@@ -0,0 +1,158 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  chromaprint,
+  cmake,
+  faad2,
+  ffmpeg,
+  fftw,
+  flac,
+  gbenchmark,
+  glibcLocales,
+  gtest,
+  hidapi,
+  lame,
+  libebur128,
+  libdjinterop,
+  libGLU,
+  libid3tag,
+  libkeyfinder,
+  libmad,
+  libmodplug,
+  libopus,
+  libsecret,
+  libshout,
+  libsndfile,
+  libusb1,
+  libvorbis,
+  libxcb,
+  lilv,
+  lv2,
+  microsoft-gsl,
+  mp4v2,
+  opusfile,
+  pkg-config,
+  portaudio,
+  portmidi,
+  protobuf,
+  rubberband,
+  serd,
+  sord,
+  soundtouch,
+  sratom,
+  sqlite,
+  taglib,
+  upower,
+  vamp-plugin-sdk,
+  wavpack,
+  kdePackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mixxx";
+  version = "2.5.3";
+
+  src = fetchFromGitHub {
+    owner = "mixxxdj";
+    repo = "mixxx";
+    rev = version;
+    hash = "sha256-WmYoblIVygLnjNaFnRoEHmfnQcaBtIVOBZicEwD4NMw=";
+  };
+
+  # Should be removed when bumping to 2.6.x
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-warn "LIBDJINTEROP_VERSION 0.24.3" "LIBDJINTEROP_VERSION 0.26.1"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    kdePackages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    chromaprint
+    faad2
+    ffmpeg
+    fftw
+    flac
+    gbenchmark
+    glibcLocales
+    gtest
+    hidapi
+    lame
+    libebur128
+    libGLU
+    libid3tag
+    libdjinterop
+    libkeyfinder
+    libmad
+    libmodplug
+    libopus
+    libsecret
+    libshout
+    libsndfile
+    libusb1
+    libvorbis
+    libxcb
+    lilv
+    lv2
+    microsoft-gsl
+    mp4v2
+    opusfile
+    portaudio
+    portmidi
+    protobuf
+    kdePackages.qt5compat
+    kdePackages.qtbase
+    kdePackages.qtdeclarative
+    kdePackages.qtkeychain
+    kdePackages.qtsvg
+    rubberband
+    serd
+    sord
+    soundtouch
+    sratom
+    sqlite
+    taglib
+    upower
+    vamp-plugin-sdk
+    wavpack
+  ];
+
+  qtWrapperArgs = [ "--set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive" ];
+
+  # mixxx installs udev rules to DATADIR instead of SYSCONFDIR
+  # let's disable this and install udev rules manually via postInstall
+  # see https://github.com/mixxxdj/mixxx/blob/2.3.5/CMakeLists.txt#L1381-L1392
+  cmakeFlags = [
+    "-DINSTALL_USER_UDEV_RULES=OFF"
+    # "BUILD_TESTING=OFF" must imply "BUILD_BENCH=OFF"
+    "-DBUILD_BENCH=OFF"
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    rules="$src/res/linux/mixxx-usb-uaccess.rules"
+    if [ ! -f "$rules" ]; then
+        echo "$rules is missing, must update the Nix file."
+        exit 1
+    fi
+    mkdir -p "$out/lib/udev/rules.d"
+    cp "$rules" "$out/lib/udev/rules.d/69-mixxx-usb-uaccess.rules"
+  '';
+
+  meta = {
+    homepage = "https://mixxx.org";
+    description = "Digital DJ mixing software";
+    mainProgram = "mixxx";
+    changelog = "https://github.com/mixxxdj/mixxx/blob/${version}/CHANGELOG.md";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [
+      benley
+      bfortz
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85c68d5e51e4..139fcdbf8766 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11795,8 +11795,6 @@ with pkgs;
 
   minitube = libsForQt5.callPackage ../applications/video/minitube { };
 
-  mixxx = qt6Packages.callPackage ../applications/audio/mixxx { };
-
   mldonkey = callPackage ../applications/networking/p2p/mldonkey {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
