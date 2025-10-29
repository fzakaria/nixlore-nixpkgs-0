From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opentrack: move to by-name, clean up
Date: Wed, 29 Oct 2025 16:30:17 +0000
Message-ID: <456771.patch.c38cd91cbba2@nixpkgs.nixlore.dev>
In-Reply-To: <456771@nixpkgs.nixlore.dev>
References: <456771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456771/commits/c38cd91cbba253b965631f63f3c3212cf3bd326b
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/opentrack/aruco.nix   |  41 -------
 pkgs/applications/misc/opentrack/default.nix | 111 ------------------
 pkgs/by-name/op/opentrack/aruco.nix          |  42 +++++++
 pkgs/by-name/op/opentrack/package.nix        | 113 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 -
 5 files changed, 155 insertions(+), 154 deletions(-)
 delete mode 100644 pkgs/applications/misc/opentrack/aruco.nix
 delete mode 100644 pkgs/applications/misc/opentrack/default.nix
 create mode 100644 pkgs/by-name/op/opentrack/aruco.nix
 create mode 100644 pkgs/by-name/op/opentrack/package.nix

diff --git a/pkgs/applications/misc/opentrack/aruco.nix b/pkgs/applications/misc/opentrack/aruco.nix
deleted file mode 100644
index 291ff7ad24f9..000000000000
--- a/pkgs/applications/misc/opentrack/aruco.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  fetchFromGitHub,
-  opencv4,
-}:
-
-stdenv.mkDerivation {
-  pname = "opentrack-aruco";
-  version = "unstable-20190303";
-
-  src = fetchFromGitHub {
-    owner = "opentrack";
-    repo = "aruco";
-    rev = "12dc60efd61149227bd05c805208d9bcce308f6d";
-    sha256 = "0gkrixgfbpg8pls4qqilphbz4935mg5z4p18a0vv6kclmfccw9ad";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ opencv4 ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wall -Wextra -Wpedantic -ffast-math -O3";
-
-  preInstall = ''
-    mkdir -p $out/include/aruco
-  '';
-
-  # copy headers required by main package
-  postInstall = ''
-    cp $src/src/*.h $out/include/aruco
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/opentrack/aruco";
-    description = "C++ library for detection of AR markers based on OpenCV";
-    license = licenses.isc;
-    maintainers = with maintainers; [ zaninime ];
-  };
-}
diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
deleted file mode 100644
index 097378626fe3..000000000000
--- a/pkgs/applications/misc/opentrack/default.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  pkgs,
-  mkDerivation,
-  lib,
-  callPackage,
-  fetchzip,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  ninja,
-  copyDesktopItems,
-  qtbase,
-  qttools,
-  opencv4,
-  procps,
-  eigen,
-  libXdmcp,
-  libevdev,
-  makeDesktopItem,
-  fetchurl,
-  fetchpatch,
-  wineWowPackages,
-  onnxruntime,
-}:
-let
-  version = "2023.3.0";
-
-  aruco = callPackage ./aruco.nix { };
-
-  # license.txt inside the zip file is MIT
-  xplaneSdk = fetchzip {
-    url = "https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sdk_zip_files/XPSDK401.zip";
-    hash = "sha256-tUT9yV1949QVr5VebU/7esg7wwWkyak2TSA/kQSrbeo=";
-  };
-in
-mkDerivation {
-  pname = "opentrack";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "opentrack";
-    repo = "opentrack";
-    rev = "opentrack-${version}";
-    hash = "sha256-C0jLS55DcLJh/e5yM8kLG7fhhKvBNllv5HkfCWRIfc4=";
-  };
-
-  patches = [
-    # https://github.com/opentrack/opentrack/pull/1754
-    (fetchpatch {
-      url = "https://github.com/opentrack/opentrack/commit/d501d7e0b237ed0c305525788b423d842ffa356d.patch";
-      hash = "sha256-XMGHV78vt/Xn3hS+4V//pqtsdBQCfJPjIXxfwtdXX+Q=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    ninja
-    copyDesktopItems
-  ];
-  buildInputs = [
-    qtbase
-    qttools
-    opencv4
-    procps
-    eigen
-    libXdmcp
-    libevdev
-    aruco
-    onnxruntime
-  ]
-  ++ lib.optionals pkgs.stdenv.targetPlatform.isx86_64 [ wineWowPackages.stable ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wall -Wextra -Wpedantic -ffast-math -O3";
-  dontWrapQtApps = true;
-
-  cmakeFlags = [
-    "-GNinja"
-    "-DCMAKE_BUILD_TYPE=Release"
-    "-DSDK_ARUCO_LIBPATH=${aruco}/lib/libaruco.a"
-    "-DSDK_XPLANE=${xplaneSdk}"
-  ]
-  ++ lib.optionals pkgs.stdenv.targetPlatform.isx86_64 [ "-DSDK_WINE=ON" ];
-
-  postInstall = ''
-    wrapQtApp $out/bin/opentrack
-  '';
-
-  desktopItems = [
-    (makeDesktopItem rec {
-      name = "opentrack";
-      exec = "opentrack";
-      icon = fetchurl {
-        url = "https://github.com/opentrack/opentrack/raw/opentrack-${version}/gui/images/opentrack.png";
-        hash = "sha256-9k3jToEpdW14ErbNGHM4c0x/LH7k14RmtvY4dOYnITQ=";
-      };
-      desktopName = name;
-      genericName = "Head tracking software";
-      categories = [ "Utility" ];
-    })
-  ];
-
-  meta = {
-    homepage = "https://github.com/opentrack/opentrack";
-    description = "Head tracking software for MS Windows, Linux, and Apple OSX";
-    mainProgram = "opentrack";
-    changelog = "https://github.com/opentrack/opentrack/releases/tag/${version}";
-    license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ zaninime ];
-  };
-}
diff --git a/pkgs/by-name/op/opentrack/aruco.nix b/pkgs/by-name/op/opentrack/aruco.nix
new file mode 100644
index 000000000000..7fabda370d71
--- /dev/null
+++ b/pkgs/by-name/op/opentrack/aruco.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  opencv4,
+  opentrack,
+}:
+
+stdenv.mkDerivation {
+  pname = "opentrack-aruco";
+  version = "0-unstable-2022-03-10";
+
+  src = fetchFromGitHub {
+    owner = "opentrack";
+    repo = "aruco";
+    rev = "e08d336bd2c70859efd19622582817fe8eabe714";
+    hash = "sha256-Wf5y//vxRWIZfOxwgZsPPTsUHliA3cbt2FOjouh4/rQ=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ opencv4 ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wall -Wextra -Wpedantic -ffast-math -O3";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dt $out/include/aruco ./src/include/aruco/*
+    install -Dt $out/lib ./src/libaruco.a
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/opentrack/aruco";
+    description = "C++ library for detection of AR markers based on OpenCV";
+    license = lib.licenses.isc;
+    maintainers = opentrack.meta.maintainers;
+  };
+}
diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
new file mode 100644
index 000000000000..27a8cb50c47a
--- /dev/null
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -0,0 +1,113 @@
+{
+  stdenv,
+  lib,
+  callPackage,
+  fetchzip,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  ninja,
+  copyDesktopItems,
+  qt5,
+  opencv4,
+  procps,
+  eigen,
+  libXdmcp,
+  libevdev,
+  makeDesktopItem,
+  fetchpatch,
+  wineWowPackages,
+  onnxruntime,
+  withWine ? stdenv.targetPlatform.isx86_64,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opentrack";
+  version = "2023.3.0";
+
+  src = fetchFromGitHub {
+    owner = "opentrack";
+    repo = "opentrack";
+    tag = "opentrack-${finalAttrs.version}";
+    hash = "sha256-C0jLS55DcLJh/e5yM8kLG7fhhKvBNllv5HkfCWRIfc4=";
+  };
+
+  patches = [
+    # https://github.com/opentrack/opentrack/pull/1754
+    (fetchpatch {
+      url = "https://github.com/opentrack/opentrack/commit/d501d7e0b237ed0c305525788b423d842ffa356d.patch";
+      hash = "sha256-XMGHV78vt/Xn3hS+4V//pqtsdBQCfJPjIXxfwtdXX+Q=";
+    })
+  ];
+
+  aruco = callPackage ./aruco.nix { };
+
+  xplaneSdk = fetchzip {
+    url = "https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sdk_zip_files/XPSDK401.zip";
+    hash = "sha256-tUT9yV1949QVr5VebU/7esg7wwWkyak2TSA/kQSrbeo=";
+    # see license.txt inside the zip file
+    meta.license = lib.licenses.free;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    ninja
+    pkg-config
+    qt5.wrapQtAppsHook
+  ]
+  ++ lib.optionals withWine [ wineWowPackages.stable ];
+
+  buildInputs = [
+    finalAttrs.aruco
+    eigen
+    libXdmcp
+    libevdev
+    onnxruntime
+    opencv4
+    procps
+    qt5.qtbase
+    qt5.qttools
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SDK_WINE" withWine)
+    (lib.cmakeFeature "SDK_ARUCO_LIBPATH" "${finalAttrs.aruco}/lib/libaruco.a")
+    (lib.cmakeFeature "SDK_XPLANE" finalAttrs.xplaneSdk.outPath)
+  ];
+
+  postInstall = ''
+    install -Dt $out/share/icons/hicolor/256x256 $src/gui/images/opentrack.png
+  '';
+
+  # manually wrap just the main binary
+  dontWrapQtApps = true;
+  preFixup = ''
+    wrapQtApp $out/bin/opentrack
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "opentrack";
+      exec = "opentrack";
+      icon = "opentrack";
+      desktopName = "opentrack";
+      genericName = "Head tracking software";
+      categories = [ "Utility" ];
+    })
+  ];
+
+  meta = {
+    homepage = "https://github.com/opentrack/opentrack";
+    description = "Head tracking software for MS Windows, Linux, and Apple OSX";
+    mainProgram = "opentrack";
+    changelog = "https://github.com/opentrack/opentrack/releases";
+    license = lib.licenses.isc;
+    maintainers = [
+      lib.maintainers.nekowinston
+      lib.maintainers.zaninime
+    ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f38323f85cb8..42dfc5a8fda2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3640,8 +3640,6 @@ with pkgs;
 
   sshd-openpgp-auth = callPackage ../by-name/ss/ssh-openpgp-auth/daemon.nix { };
 
-  opentrack = libsForQt5.callPackage ../applications/misc/opentrack { };
-
   openvpn = callPackage ../tools/networking/openvpn { };
 
   openvpn_learnaddress = callPackage ../tools/networking/openvpn/openvpn_learnaddress.nix { };
