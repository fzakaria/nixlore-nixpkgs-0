From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencpn: migrate to by-name
Date: Tue, 14 Apr 2026 22:04:12 +0000
Message-ID: <510108.patch.00b4c7d531e0@nixpkgs.nixlore.dev>
In-Reply-To: <510108@nixpkgs.nixlore.dev>
References: <510108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510108/commits/00b4c7d531e02d2c3a9cfa8f76a6fc95c23e202f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/opencpn/default.nix | 163 ---------------------
 pkgs/by-name/op/opencpn/package.nix        | 163 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |   4 -
 3 files changed, 163 insertions(+), 167 deletions(-)
 delete mode 100644 pkgs/applications/misc/opencpn/default.nix
 create mode 100644 pkgs/by-name/op/opencpn/package.nix

diff --git a/pkgs/applications/misc/opencpn/default.nix b/pkgs/applications/misc/opencpn/default.nix
deleted file mode 100644
index 6fe8c40be81f..000000000000
--- a/pkgs/applications/misc/opencpn/default.nix
+++ /dev/null
@@ -1,163 +0,0 @@
-{
-  stdenv,
-  lib,
-  DarwinTools,
-  alsa-utils,
-  at-spi2-core,
-  cmake,
-  curl,
-  dbus,
-  elfutils,
-  fetchFromGitHub,
-  flac,
-  gitMinimal,
-  wrapGAppsHook3,
-  glew,
-  gtest,
-  jasper,
-  lame,
-  libGLU,
-  libarchive,
-  libdatrie,
-  libepoxy,
-  libexif,
-  libogg,
-  libopus,
-  libselinux,
-  libsepol,
-  libsndfile,
-  libthai,
-  libunarr,
-  libusb1,
-  libvorbis,
-  libxkbcommon,
-  lsb-release,
-  lz4,
-  libmpg123,
-  makeWrapper,
-  pkg-config,
-  portaudio,
-  rapidjson,
-  shapelib,
-  sqlite,
-  tinyxml,
-  util-linux,
-  wxwidgets_3_2,
-  libxtst,
-  libxdmcp,
-  xz,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "opencpn";
-  version = "5.14.0";
-
-  src = fetchFromGitHub {
-    owner = "OpenCPN";
-    repo = "OpenCPN";
-    rev = "Release_${finalAttrs.version}";
-    hash = "sha256-2yCVv1wRkmRJ2FBwg1CJ9xkXUPx0TPSkRHiNZXaMJZQ=";
-  };
-
-  patches = [
-  ];
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    sed -i '/fixup_bundle/d; /NO_DEFAULT_PATH/d' CMakeLists.txt
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    gtest
-    wrapGAppsHook3
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    lsb-release
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    DarwinTools
-    makeWrapper
-  ];
-
-  buildInputs = [
-    at-spi2-core
-    curl
-    dbus
-    flac
-    gitMinimal
-    shapelib
-  ]
-  ++ [
-    glew
-    jasper
-    libGLU
-    libarchive
-    libdatrie
-    libepoxy
-    libexif
-    libogg
-    libopus
-    libsndfile
-    libthai
-    libunarr
-    libusb1
-    libvorbis
-    libxkbcommon
-    lz4
-    libmpg123
-    portaudio
-    rapidjson
-    sqlite
-    tinyxml
-    wxwidgets_3_2
-    xz
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    alsa-utils
-    libselinux
-    libsepol
-    util-linux
-    libxdmcp
-    libxtst
-  ]
-  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
-    elfutils
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    lame
-  ];
-
-  cmakeFlags = [
-    "-DOCPN_BUNDLE_DOCS=true"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    # Override OpenCPN platform detection.
-    "-DOCPN_TARGET_TUPLE=unknown;unknown;${stdenv.hostPlatform.linuxArch}"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    lib.optionals (!stdenv.hostPlatform.isx86) [
-      "-DSQUISH_USE_SSE=0"
-    ]
-  );
-
-  postInstall = lib.optionals stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    mv $out/bin/OpenCPN.app $out/Applications
-    makeWrapper $out/Applications/OpenCPN.app/Contents/MacOS/OpenCPN $out/bin/opencpn
-  '';
-
-  doCheck = true;
-
-  meta = {
-    description = "Concise ChartPlotter/Navigator";
-    maintainers = with lib.maintainers; [
-      kragniz
-      lovesegfault
-    ];
-    platforms = lib.platforms.unix;
-    license = lib.licenses.gpl2Plus;
-    homepage = "https://opencpn.org/";
-  };
-})
diff --git a/pkgs/by-name/op/opencpn/package.nix b/pkgs/by-name/op/opencpn/package.nix
new file mode 100644
index 000000000000..7a24815f0e6e
--- /dev/null
+++ b/pkgs/by-name/op/opencpn/package.nix
@@ -0,0 +1,163 @@
+{
+  stdenv,
+  lib,
+  darwin,
+  alsa-utils,
+  at-spi2-core,
+  cmake,
+  curl,
+  dbus,
+  elfutils,
+  fetchFromGitHub,
+  flac,
+  gitMinimal,
+  wrapGAppsHook3,
+  glew,
+  gtest,
+  jasper,
+  lame,
+  libGLU,
+  libarchive,
+  libdatrie,
+  libepoxy,
+  libexif,
+  libogg,
+  libopus,
+  libselinux,
+  libsepol,
+  libsndfile,
+  libthai,
+  libunarr,
+  libusb1,
+  libvorbis,
+  libxkbcommon,
+  lsb-release,
+  lz4,
+  libmpg123,
+  makeWrapper,
+  pkg-config,
+  portaudio,
+  rapidjson,
+  shapelib,
+  sqlite,
+  tinyxml,
+  util-linux,
+  wxwidgets_3_2,
+  libxtst,
+  libxdmcp,
+  xz,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opencpn";
+  version = "5.14.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenCPN";
+    repo = "OpenCPN";
+    rev = "Release_${finalAttrs.version}";
+    hash = "sha256-2yCVv1wRkmRJ2FBwg1CJ9xkXUPx0TPSkRHiNZXaMJZQ=";
+  };
+
+  patches = [
+  ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    sed -i '/fixup_bundle/d; /NO_DEFAULT_PATH/d' CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    gtest
+    wrapGAppsHook3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    lsb-release
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.DarwinTools
+    makeWrapper
+  ];
+
+  buildInputs = [
+    at-spi2-core
+    curl
+    dbus
+    flac
+    gitMinimal
+    shapelib
+  ]
+  ++ [
+    glew
+    jasper
+    libGLU
+    libarchive
+    libdatrie
+    libepoxy
+    libexif
+    libogg
+    libopus
+    libsndfile
+    libthai
+    libunarr
+    libusb1
+    libvorbis
+    libxkbcommon
+    lz4
+    libmpg123
+    portaudio
+    rapidjson
+    sqlite
+    tinyxml
+    wxwidgets_3_2
+    xz
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-utils
+    libselinux
+    libsepol
+    util-linux
+    libxdmcp
+    libxtst
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
+    elfutils
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    lame
+  ];
+
+  cmakeFlags = [
+    "-DOCPN_BUNDLE_DOCS=true"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    # Override OpenCPN platform detection.
+    "-DOCPN_TARGET_TUPLE=unknown;unknown;${stdenv.hostPlatform.linuxArch}"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals (!stdenv.hostPlatform.isx86) [
+      "-DSQUISH_USE_SSE=0"
+    ]
+  );
+
+  postInstall = lib.optionals stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    mv $out/bin/OpenCPN.app $out/Applications
+    makeWrapper $out/Applications/OpenCPN.app/Contents/MacOS/OpenCPN $out/bin/opencpn
+  '';
+
+  doCheck = true;
+
+  meta = {
+    description = "Concise ChartPlotter/Navigator";
+    maintainers = with lib.maintainers; [
+      kragniz
+      lovesegfault
+    ];
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl2Plus;
+    homepage = "https://opencpn.org/";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b248a673f435..a4c68c8505cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9686,10 +9686,6 @@ with pkgs;
   obs-studio-plugins = recurseIntoAttrs (callPackage ../applications/video/obs-studio/plugins { });
   wrapOBS = callPackage ../applications/video/obs-studio/wrapper.nix { };
 
-  opencpn = callPackage ../applications/misc/opencpn {
-    inherit (darwin) DarwinTools;
-  };
-
   open-music-kontrollers = recurseIntoAttrs {
     eteroj = callPackage ../applications/audio/open-music-kontrollers/eteroj.nix { };
     jit = callPackage ../applications/audio/open-music-kontrollers/jit.nix { };
