From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] chiaki-ng: modernize, move to by-name/
Date: Fri, 24 Oct 2025 23:58:24 +0000
Message-ID: <455402.patch.aa2106ad9b3f@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/aa2106ad9b3f6f4f1225afa251389913934f9df4
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chiaki-ng/package.nix | 117 ++++++++++++++++++++++++
 pkgs/games/chiaki-ng/default.nix      | 123 --------------------------
 pkgs/top-level/all-packages.nix       |   2 -
 3 files changed, 117 insertions(+), 125 deletions(-)
 create mode 100644 pkgs/by-name/ch/chiaki-ng/package.nix
 delete mode 100644 pkgs/games/chiaki-ng/default.nix

diff --git a/pkgs/by-name/ch/chiaki-ng/package.nix b/pkgs/by-name/ch/chiaki-ng/package.nix
new file mode 100644
index 000000000000..1545b1a40148
--- /dev/null
+++ b/pkgs/by-name/ch/chiaki-ng/package.nix
@@ -0,0 +1,117 @@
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
+  kdePackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chiaki-ng";
+  version = "1.9.9";
+
+  src = fetchFromGitHub {
+    owner = "streetpea";
+    repo = "chiaki-ng";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7pDQnlElnBkW+Nr6R+NaylZbsGH8dB31nd7jxYD66yQ=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    kdePackages.wrapQtAppsHook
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
+    kdePackages.qtbase
+    kdePackages.qtmultimedia
+    kdePackages.qtsvg
+    kdePackages.qtdeclarative
+    kdePackages.qtwayland
+    kdePackages.qtwebengine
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
+  meta = {
+    homepage = "https://streetpea.github.io/chiaki-ng/";
+    description = "Next-Generation of Chiaki (the open-source remote play client for PlayStation)";
+    # Includes OpenSSL linking exception that we currently have no way
+    # to represent.
+    #
+    # See also: <https://github.com/spdx/license-list-XML/issues/939>
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ devusb ];
+    platforms = lib.platforms.linux;
+    mainProgram = "chiaki";
+  };
+})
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 413f0c04ceec..30891541bbd1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13078,8 +13078,6 @@ with pkgs;
 
   cataclysm-dda-git = cataclysmDDA.git.tiles;
 
-  chiaki-ng = kdePackages.callPackage ../games/chiaki-ng { };
-
   cockatrice = libsForQt5.callPackage ../games/cockatrice {
     protobuf = protobuf_21;
   };
