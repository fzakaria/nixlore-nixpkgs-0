From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] chiaki{,-ng}: migrate to pkgs/by-name
Date: Wed, 22 Oct 2025 00:52:28 +0000
Message-ID: <454406.patch.bb302f98c293@nixpkgs.nixlore.dev>
In-Reply-To: <454406@nixpkgs.nixlore.dev>
References: <454406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454406/commits/bb302f98c293549790bd949eee53a3494945fe79
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes chiaki's build with cmake4
---
 pkgs/by-name/ch/chiaki-ng/package.nix | 128 ++++++++++++++++++++++++++
 pkgs/by-name/ch/chiaki/package.nix    |  67 ++++++++++++++
 pkgs/games/chiaki-ng/default.nix      | 123 -------------------------
 pkgs/games/chiaki/default.nix         |  65 -------------
 pkgs/top-level/all-packages.nix       |   4 -
 5 files changed, 195 insertions(+), 192 deletions(-)
 create mode 100644 pkgs/by-name/ch/chiaki-ng/package.nix
 create mode 100644 pkgs/by-name/ch/chiaki/package.nix
 delete mode 100644 pkgs/games/chiaki-ng/default.nix
 delete mode 100644 pkgs/games/chiaki/default.nix

diff --git a/pkgs/by-name/ch/chiaki-ng/package.nix b/pkgs/by-name/ch/chiaki-ng/package.nix
new file mode 100644
index 000000000000..2574a0dd7252
--- /dev/null
+++ b/pkgs/by-name/ch/chiaki-ng/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  pkg-config,
+  protobuf,
+  python3,
+  ffmpeg,
+  libopus,
+  kdePackages,
+  SDL2,
+  libevdev,
+  udev,
+  curlFull,
+  hidapi,
+  json_c,
+  fftw,
+  miniupnpc,
+  nanopb,
+  speexdsp,
+  libplacebo,
+  vulkan-loader,
+  vulkan-headers,
+  libunwind,
+  shaderc,
+  lcms2,
+  libdovi,
+  xxHash,
+}:
+let
+  inherit (kdePackages)
+    qtbase
+    qtdeclarative
+    qtmultimedia
+    qtsvg
+    qtwayland
+    qtwebengine
+    wrapQtAppsHook
+    ;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chiaki-ng";
+  version = "1.9.9";
+
+  src = fetchFromGitHub {
+    owner = "streetpea";
+    repo = "chiaki-ng";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-7pDQnlElnBkW+Nr6R+NaylZbsGH8dB31nd7jxYD66yQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wrapQtAppsHook
+    protobuf
+    python3
+    python3.pkgs.wrapPython
+    python3.pkgs.protobuf
+    python3.pkgs.setuptools
+  ];
+
+  buildInputs = [
+    ffmpeg
+    libopus
+    qtbase
+    qtmultimedia
+    qtsvg
+    qtdeclarative
+    qtwayland
+    qtwebengine
+    protobuf
+    SDL2
+    curlFull
+    hidapi
+    json_c
+    fftw
+    miniupnpc
+    nanopb
+    libevdev
+    udev
+    speexdsp
+    libplacebo
+    vulkan-headers
+    libunwind
+    shaderc
+    lcms2
+    libdovi
+    xxHash
+  ];
+
+  cmakeFlags = [
+    "-Wno-dev"
+    (lib.cmakeFeature "CHIAKI_USE_SYSTEM_CURL" "true")
+  ];
+
+  qtWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib"
+  ];
+
+  pythonPath = [
+    python3.pkgs.requests
+  ];
+
+  postInstall = ''
+    install -Dm755 $src/scripts/psn-account-id.py $out/bin/psn-account-id
+  '';
+
+  postFixup = ''
+    wrapPythonPrograms
+  '';
+
+  meta = with lib; {
+    homepage = "https://streetpea.github.io/chiaki-ng/";
+    description = "Next-Generation of Chiaki (the open-source remote play client for PlayStation)";
+    # Includes OpenSSL linking exception that we currently have no way
+    # to represent.
+    #
+    # See also: <https://github.com/spdx/license-list-XML/issues/939>
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ devusb ];
+    platforms = platforms.linux;
+    mainProgram = "chiaki";
+  };
+})
diff --git a/pkgs/by-name/ch/chiaki/package.nix b/pkgs/by-name/ch/chiaki/package.nix
new file mode 100644
index 000000000000..da06fabb3912
--- /dev/null
+++ b/pkgs/by-name/ch/chiaki/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  cmake,
+  pkg-config,
+  ffmpeg,
+  libopus,
+  libsForQt5,
+  SDL2,
+  libevdev,
+  udev,
+  nanopb,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "chiaki";
+  version = "2.2.0";
+
+  src = fetchgit {
+    url = "https://git.sr.ht/~thestr4ng3r/chiaki";
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-mLx2ygMlIuDJt9iT4nIj/dcLGjMvvmneKd49L7C3BQk=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "VERSION 3.2" "VERSION 3.10"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    ffmpeg
+    libopus
+    libsForQt5.qtbase
+    libsForQt5.qtmultimedia
+    libsForQt5.qtsvg
+    SDL2
+    nanopb
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libevdev
+    udev
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libsForQt5.qtmacextras
+  ];
+
+  doCheck = true;
+
+  installCheckPhase = "$out/bin/chiaki --help";
+
+  meta = with lib; {
+    homepage = "https://git.sr.ht/~thestr4ng3r/chiaki";
+    description = "Free and Open Source PlayStation Remote Play Client";
+    license = licenses.agpl3Only;
+    maintainers = [ ];
+    platforms = platforms.all;
+    mainProgram = "chiaki";
+  };
+}
diff --git a/pkgs/games/chiaki-ng/default.nix b/pkgs/games/chiaki-ng/default.nix
deleted file mode 100644
index 3ec054b901ed..000000000000
--- a/pkgs/games/chiaki-ng/default.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  stdenv,
-  cmake,
-  pkg-config,
-  protobuf,
-  python3,
-  ffmpeg,
-  libopus,
-  wrapQtAppsHook,
-  qtbase,
-  qtmultimedia,
-  qtsvg,
-  qtwayland,
-  qtdeclarative,
-  qtwebengine,
-  SDL2,
-  libevdev,
-  udev,
-  curlFull,
-  hidapi,
-  json_c,
-  fftw,
-  miniupnpc,
-  nanopb,
-  speexdsp,
-  libplacebo,
-  vulkan-loader,
-  vulkan-headers,
-  libunwind,
-  shaderc,
-  lcms2,
-  libdovi,
-  xxHash,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "chiaki-ng";
-  version = "1.9.9";
-
-  src = fetchFromGitHub {
-    owner = "streetpea";
-    repo = "chiaki-ng";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-7pDQnlElnBkW+Nr6R+NaylZbsGH8dB31nd7jxYD66yQ=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-    protobuf
-    python3
-    python3.pkgs.wrapPython
-    python3.pkgs.protobuf
-    python3.pkgs.setuptools
-  ];
-
-  buildInputs = [
-    ffmpeg
-    libopus
-    qtbase
-    qtmultimedia
-    qtsvg
-    qtdeclarative
-    qtwayland
-    qtwebengine
-    protobuf
-    SDL2
-    curlFull
-    hidapi
-    json_c
-    fftw
-    miniupnpc
-    nanopb
-    libevdev
-    udev
-    speexdsp
-    libplacebo
-    vulkan-headers
-    libunwind
-    shaderc
-    lcms2
-    libdovi
-    xxHash
-  ];
-
-  cmakeFlags = [
-    "-Wno-dev"
-    (lib.cmakeFeature "CHIAKI_USE_SYSTEM_CURL" "true")
-  ];
-
-  qtWrapperArgs = [
-    "--prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib"
-  ];
-
-  pythonPath = [
-    python3.pkgs.requests
-  ];
-
-  postInstall = ''
-    install -Dm755 $src/scripts/psn-account-id.py $out/bin/psn-account-id
-  '';
-
-  postFixup = ''
-    wrapPythonPrograms
-  '';
-
-  meta = with lib; {
-    homepage = "https://streetpea.github.io/chiaki-ng/";
-    description = "Next-Generation of Chiaki (the open-source remote play client for PlayStation)";
-    # Includes OpenSSL linking exception that we currently have no way
-    # to represent.
-    #
-    # See also: <https://github.com/spdx/license-list-XML/issues/939>
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ devusb ];
-    platforms = platforms.linux;
-    mainProgram = "chiaki";
-  };
-})
diff --git a/pkgs/games/chiaki/default.nix b/pkgs/games/chiaki/default.nix
deleted file mode 100644
index 608664d61ad5..000000000000
--- a/pkgs/games/chiaki/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  cmake,
-  pkg-config,
-  ffmpeg,
-  libopus,
-  mkDerivation,
-  qtbase,
-  qtmultimedia,
-  qtsvg,
-  SDL2,
-  libevdev,
-  udev,
-  qtmacextras,
-  nanopb,
-}:
-
-mkDerivation rec {
-  pname = "chiaki";
-  version = "2.2.0";
-
-  src = fetchgit {
-    url = "https://git.sr.ht/~thestr4ng3r/chiaki";
-    rev = "v${version}";
-    fetchSubmodules = true;
-    hash = "sha256-mLx2ygMlIuDJt9iT4nIj/dcLGjMvvmneKd49L7C3BQk=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    ffmpeg
-    libopus
-    qtbase
-    qtmultimedia
-    qtsvg
-    SDL2
-    nanopb
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libevdev
-    udev
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    qtmacextras
-  ];
-
-  doCheck = true;
-
-  installCheckPhase = "$out/bin/chiaki --help";
-
-  meta = with lib; {
-    homepage = "https://git.sr.ht/~thestr4ng3r/chiaki";
-    description = "Free and Open Source PlayStation Remote Play Client";
-    license = licenses.agpl3Only;
-    maintainers = [ ];
-    platforms = platforms.all;
-    mainProgram = "chiaki";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70b732c21abb..42ae434c7aad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13222,10 +13222,6 @@ with pkgs;
 
   cataclysm-dda-git = cataclysmDDA.git.tiles;
 
-  chiaki = libsForQt5.callPackage ../games/chiaki { };
-
-  chiaki-ng = kdePackages.callPackage ../games/chiaki-ng { };
-
   cockatrice = libsForQt5.callPackage ../games/cockatrice {
     protobuf = protobuf_21;
   };
