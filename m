From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clementine: migrate to by-name, remove old protobuf
Date: Sat, 11 Apr 2026 22:41:07 +0000
Message-ID: <509109.patch.7cf16e694f01@nixpkgs.nixlore.dev>
In-Reply-To: <509109@nixpkgs.nixlore.dev>
References: <509109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509109/commits/7cf16e694f014969c8e5c0d8cf38f51a61755a39
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/audio/clementine/default.nix | 157 -----------------
 pkgs/by-name/cl/clementine/package.nix        | 158 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  10 --
 3 files changed, 158 insertions(+), 167 deletions(-)
 delete mode 100644 pkgs/applications/audio/clementine/default.nix
 create mode 100644 pkgs/by-name/cl/clementine/package.nix

diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
deleted file mode 100644
index 9f50ae01c971..000000000000
--- a/pkgs/applications/audio/clementine/default.nix
+++ /dev/null
@@ -1,157 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  boost,
-  cmake,
-  chromaprint,
-  gettext,
-  gst_all_1,
-  liblastfm,
-  qtbase,
-  qtx11extras,
-  qttools,
-  taglib_1,
-  fftw,
-  glew,
-  qjson,
-  sqlite,
-  libgpod,
-  libplist,
-  usbmuxd,
-  libmtp,
-  libpulseaudio,
-  gvfs,
-  libcdio,
-  pcre,
-  projectm_3,
-  protobuf,
-  qca-qt5,
-  pkg-config,
-  sparsehash,
-  config,
-  wrapQtAppsHook,
-  gst_plugins,
-  util-linuxMinimal,
-  libunwind,
-  libselinux,
-  elfutils,
-  libsepol,
-  orc,
-  alsa-lib,
-}:
-
-let
-  withIpod = config.clementine.ipod or false;
-  withMTP = config.clementine.mtp or true;
-  withCD = config.clementine.cd or true;
-  withCloud = config.clementine.cloud or true;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "clementine";
-  version = "1.4.1-60-g1a3e8b56f";
-
-  src = fetchFromGitHub {
-    owner = "clementine-player";
-    repo = "Clementine";
-    tag = finalAttrs.version;
-    hash = "sha256-FRgTi1Qxzp0vJASNpyANqh4rJX4caxEr0CZOnTHA3Kw=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-    util-linuxMinimal
-    libunwind
-    libselinux
-    elfutils
-    libsepol
-    orc
-  ];
-
-  buildInputs = [
-    boost
-    chromaprint
-    fftw
-    gettext
-    glew
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gstreamer
-    gvfs
-    liblastfm
-    libpulseaudio
-    pcre
-    projectm_3
-    protobuf
-    qca-qt5
-    qjson
-    qtbase
-    qtx11extras
-    qttools
-    sqlite
-    taglib_1
-    alsa-lib
-  ]
-  # gst_plugins needed for setup-hooks
-  ++ gst_plugins
-  ++ lib.optionals withIpod [
-    libgpod
-    libplist
-    usbmuxd
-  ]
-  ++ lib.optionals withMTP [ libmtp ]
-  ++ lib.optionals withCD [ libcdio ]
-  ++ lib.optionals withCloud [ sparsehash ];
-
-  postPatch = ''
-    sed -i src/CMakeLists.txt \
-      -e 's,-Werror,,g' \
-      -e 's,-Wno-unknown-warning-option,,g' \
-      -e 's,-Wno-unused-private-field,,g'
-    sed -i CMakeLists.txt \
-      -e 's,libprotobuf.a,protobuf,g'
-
-    # CMake 3.0.0 is deprecated and no longer supported by CMake > 4
-    # https://github.com/NixOS/nixpkgs/issues/445447
-    substituteInPlace 3rdparty/{qsqlite,qtsingleapplication,qtiocompressor,qxt}/CMakeLists.txt \
-      cmake/{ParseArguments.cmake,Translations.cmake}                                          \
-      tests/CMakeLists.txt gst/moodbar/CMakeLists.txt                                          \
-      --replace-fail                                                                           \
-        "cmake_minimum_required(VERSION 3.0.0)" \
-        "cmake_minimum_required(VERSION 3.10)"
-    substituteInPlace 3rdparty/libmygpo-qt5/CMakeLists.txt --replace-fail \
-      "cmake_minimum_required( VERSION 3.0.0 FATAL_ERROR )" \
-      "cmake_minimum_required(VERSION 3.10)"
-    substituteInPlace CMakeLists.txt --replace-fail \
-        "cmake_policy(SET CMP0053 OLD)" \
-        ""
-  '';
-
-  preConfigure = ''
-    rm -rf ext/{,lib}clementine-spotifyblob
-  '';
-
-  cmakeFlags = [
-    (lib.cmakeFeature "FORCE_GIT_REVISION" "1.3.1")
-    (lib.cmakeBool "USE_SYSTEM_PROJECTM" true)
-    (lib.cmakeBool "SPOTIFY_BLOB" false)
-  ];
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    wrapQtApp $out/bin/clementine \
-      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
-  '';
-
-  meta = {
-    homepage = "https://www.clementine-player.org";
-    description = "Multiplatform music player";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    mainProgram = "clementine";
-    maintainers = with lib.maintainers; [ ttuegel ];
-  };
-})
diff --git a/pkgs/by-name/cl/clementine/package.nix b/pkgs/by-name/cl/clementine/package.nix
new file mode 100644
index 000000000000..0b93d566a882
--- /dev/null
+++ b/pkgs/by-name/cl/clementine/package.nix
@@ -0,0 +1,158 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  cmake,
+  chromaprint,
+  gettext,
+  gst_all_1,
+  qt5,
+  libsForQt5,
+  taglib_1,
+  fftw,
+  glew,
+  sqlite,
+  libgpod,
+  libplist,
+  usbmuxd,
+  libmtp,
+  libpulseaudio,
+  gvfs,
+  libcdio,
+  pcre,
+  projectm_3,
+  protobuf,
+  pkg-config,
+  sparsehash,
+  config,
+  util-linuxMinimal,
+  libunwind,
+  libselinux,
+  elfutils,
+  libsepol,
+  orc,
+  alsa-lib,
+}:
+
+let
+  withIpod = config.clementine.ipod or false;
+  withMTP = config.clementine.mtp or true;
+  withCD = config.clementine.cd or true;
+  withCloud = config.clementine.cloud or true;
+
+  gst_plugins = with gst_all_1; [
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-ugly
+    gst-libav
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "clementine";
+  version = "1.4.1-60-g1a3e8b56f";
+
+  src = fetchFromGitHub {
+    owner = "clementine-player";
+    repo = "Clementine";
+    tag = finalAttrs.version;
+    hash = "sha256-FRgTi1Qxzp0vJASNpyANqh4rJX4caxEr0CZOnTHA3Kw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt5.wrapQtAppsHook
+    util-linuxMinimal
+    libunwind
+    libselinux
+    elfutils
+    libsepol
+    orc
+  ];
+
+  buildInputs = [
+    boost
+    chromaprint
+    fftw
+    gettext
+    glew
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gstreamer
+    gvfs
+    libsForQt5.liblastfm
+    libpulseaudio
+    pcre
+    projectm_3
+    protobuf
+    libsForQt5.qca-qt5
+    libsForQt5.qjson
+    qt5.qtbase
+    qt5.qtx11extras
+    qt5.qttools
+    sqlite
+    taglib_1
+    alsa-lib
+  ]
+  # gst_plugins needed for setup-hooks
+  ++ gst_plugins
+  ++ lib.optionals withIpod [
+    libgpod
+    libplist
+    usbmuxd
+  ]
+  ++ lib.optionals withMTP [ libmtp ]
+  ++ lib.optionals withCD [ libcdio ]
+  ++ lib.optionals withCloud [ sparsehash ];
+
+  postPatch = ''
+    sed -i src/CMakeLists.txt \
+      -e 's,-Werror,,g' \
+      -e 's,-Wno-unknown-warning-option,,g' \
+      -e 's,-Wno-unused-private-field,,g'
+    sed -i CMakeLists.txt \
+      -e 's,libprotobuf.a,protobuf,g'
+
+    # CMake 3.0.0 is deprecated and no longer supported by CMake > 4
+    # https://github.com/NixOS/nixpkgs/issues/445447
+    substituteInPlace 3rdparty/{qsqlite,qtsingleapplication,qtiocompressor,qxt}/CMakeLists.txt \
+      cmake/{ParseArguments.cmake,Translations.cmake}                                          \
+      tests/CMakeLists.txt gst/moodbar/CMakeLists.txt                                          \
+      --replace-fail                                                                           \
+        "cmake_minimum_required(VERSION 3.0.0)" \
+        "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace 3rdparty/libmygpo-qt5/CMakeLists.txt --replace-fail \
+      "cmake_minimum_required( VERSION 3.0.0 FATAL_ERROR )" \
+      "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace CMakeLists.txt --replace-fail \
+        "cmake_policy(SET CMP0053 OLD)" \
+        ""
+  '';
+
+  preConfigure = ''
+    rm -rf ext/{,lib}clementine-spotifyblob
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeFeature "FORCE_GIT_REVISION" "1.3.1")
+    (lib.cmakeBool "USE_SYSTEM_PROJECTM" true)
+    (lib.cmakeBool "SPOTIFY_BLOB" false)
+  ];
+
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    wrapQtApp $out/bin/clementine \
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0"
+  '';
+
+  meta = {
+    homepage = "https://www.clementine-player.org";
+    description = "Multiplatform music player";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    mainProgram = "clementine";
+    maintainers = with lib.maintainers; [ ttuegel ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 312d732b0ba0..e057d28d0053 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1924,16 +1924,6 @@ with pkgs;
   ceph-client = ceph.client;
   ceph-dev = ceph;
 
-  clementine = libsForQt5.callPackage ../applications/audio/clementine {
-    gst_plugins = with gst_all_1; [
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-ugly
-      gst-libav
-    ];
-    protobuf = protobuf_21;
-  };
-
   inherit (callPackage ../applications/networking/remote/citrix-workspace { })
     citrix_workspace_26_01_0
     citrix_workspace_25_08_10
