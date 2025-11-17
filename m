From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clight,clight-gui,clightd: migrate to pkgs/by-name, modernize
Date: Mon, 17 Nov 2025 15:03:07 +0000
Message-ID: <462596.patch.64e6e3f26a74@nixpkgs.nixlore.dev>
In-Reply-To: <462596@nixpkgs.nixlore.dev>
References: <462596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462596/commits/64e6e3f26a748bef854b6ffca49048a49bbeabf7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Moved clight, clight-gui, and clightd from pkgs/applications/misc/clight/
  into pkgs/by-name/cl/.
- Updated derivations to use `stdenv.mkDerivation (finalAttrs: { ... })`
  style instead of `rec`.
- Switched from `rev`/`sha256` to `tag`/`hash` in fetchFromGitHub.
- Applied `libsForQt5` consistently for clight-gui buildInputs and hooks.
- Added postPatch to clight-gui to require cmake >= 3.10.
- Adjusted `meta` blocks to avoid `with lib;` and use explicit `lib.*`.
- Removed old package references from all-packages.nix.
---
 pkgs/applications/misc/clight/clight-gui.nix |  41 -------
 pkgs/applications/misc/clight/clightd.nix    | 111 -------------------
 pkgs/applications/misc/clight/default.nix    |  68 ------------
 pkgs/by-name/cl/clight-gui/package.nix       |  45 ++++++++
 pkgs/by-name/cl/clight/package.nix           |  68 ++++++++++++
 pkgs/by-name/cl/clightd/package.nix          | 111 +++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   6 -
 7 files changed, 224 insertions(+), 226 deletions(-)
 delete mode 100644 pkgs/applications/misc/clight/clight-gui.nix
 delete mode 100644 pkgs/applications/misc/clight/clightd.nix
 delete mode 100644 pkgs/applications/misc/clight/default.nix
 create mode 100644 pkgs/by-name/cl/clight-gui/package.nix
 create mode 100644 pkgs/by-name/cl/clight/package.nix
 create mode 100644 pkgs/by-name/cl/clightd/package.nix

diff --git a/pkgs/applications/misc/clight/clight-gui.nix b/pkgs/applications/misc/clight/clight-gui.nix
deleted file mode 100644
index 495ebc5024cd..000000000000
--- a/pkgs/applications/misc/clight/clight-gui.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qtbase,
-  qtcharts,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "clight-gui";
-  version = "unstable-2023-02-21";
-
-  src = fetchFromGitHub {
-    owner = "nullobsi";
-    repo = "clight-gui";
-    rev = "29e7216bfcc68135350a695ce446134bcb0463a6";
-    hash = "sha256-U4vaMwnVDZnYLc+K3/yD81Q1vyBL8uSrrhOHbjbox5U=";
-  };
-
-  buildInputs = [
-    qtbase
-    qtcharts
-  ];
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  sourceRoot = "${src.name}/src";
-
-  meta = with lib; {
-    description = "Qt GUI for clight";
-    homepage = "https://github.com/nullobsi/clight-gui";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ nickhu ];
-    mainProgram = "clight-gui";
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/misc/clight/clightd.nix b/pkgs/applications/misc/clight/clightd.nix
deleted file mode 100644
index 53678a29813e..000000000000
--- a/pkgs/applications/misc/clight/clightd.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  dbus,
-  cmake,
-  pkg-config,
-  wayland-scanner,
-  glib,
-  udev,
-  polkit,
-  libusb1,
-  libjpeg,
-  libmodule,
-  libXdmcp,
-  util-linux,
-  libpthreadstubs,
-  enableDdc ? true,
-  ddcutil,
-  enableDpms ? true,
-  libXext,
-  enableGamma ? true,
-  libdrm,
-  libXrandr,
-  libiio,
-  wayland,
-  enableScreen ? true,
-  enableYoctolight ? true,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "clightd";
-  version = "5.9";
-
-  src = fetchFromGitHub {
-    owner = "FedeDP";
-    repo = "Clightd";
-    rev = version;
-    hash = "sha256-LOhBBd7QL5kH4TzMFgrh70C37WsFdsiKArP+tIEiPWo=";
-  };
-
-  # dbus-1.pc has datadir=/etc
-  SYSTEM_BUS_DIR = "${placeholder "out"}/share/dbus-1/system-services";
-  # polkit-gobject-1.pc has prefix=${polkit.out}
-  POLKIT_ACTION_DIR = "${placeholder "out"}/share/polkit-1/actions";
-
-  postPatch = ''
-    sed -i "s@pkg_get_variable(SYSTEM_BUS_DIR.*@set(SYSTEM_BUS_DIR $SYSTEM_BUS_DIR)@" CMakeLists.txt
-    sed -i "s@pkg_get_variable(POLKIT_ACTION_DIR.*@set(POLKIT_ACTION_DIR $POLKIT_ACTION_DIR)@" CMakeLists.txt
-  '';
-
-  cmakeFlags = [
-    "-DSYSTEMD_SERVICE_DIR=${placeholder "out"}/lib/systemd/system"
-    "-DDBUS_CONFIG_DIR=${placeholder "out"}/etc/dbus-1/system.d"
-    # systemd.pc has prefix=${systemd.out}
-    "-DMODULE_LOAD_DIR=${placeholder "out"}/lib/modules-load.d"
-  ]
-  ++ lib.optional enableDdc "-DENABLE_DDC=1"
-  ++ lib.optional enableDpms "-DENABLE_DPMS=1"
-  ++ lib.optional enableGamma "-DENABLE_GAMMA=1"
-  ++ lib.optional enableScreen "-DENABLE_SCREEN=1"
-  ++ lib.optional enableYoctolight "-DENABLE_YOCTOLIGHT=1";
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wayland-scanner
-  ];
-
-  buildInputs = [
-    dbus
-    glib
-    udev
-    polkit
-    libusb1
-    libjpeg
-    libmodule
-    libiio
-
-    libXdmcp
-    util-linux
-    libpthreadstubs
-  ]
-  ++ lib.optionals enableDdc [ ddcutil ]
-  ++ lib.optionals enableDpms [ libXext ]
-  ++ lib.optionals enableGamma [ libXrandr ]
-  ++ lib.optionals (enableDpms || enableGamma || enableScreen) [
-    libdrm
-    wayland
-  ];
-
-  postInstall = ''
-    mkdir -p $out/bin
-    ln -svT $out/libexec/clightd $out/bin/clightd
-  '';
-
-  meta = with lib; {
-    description = "Linux bus interface that changes screen brightness/temperature";
-    mainProgram = "clightd";
-    homepage = "https://github.com/FedeDP/Clightd";
-    platforms = platforms.linux;
-    license = licenses.gpl3;
-    maintainers = with maintainers; [
-      eadwu
-    ];
-  };
-}
diff --git a/pkgs/applications/misc/clight/default.nix b/pkgs/applications/misc/clight/default.nix
deleted file mode 100644
index 9211941c5ebf..000000000000
--- a/pkgs/applications/misc/clight/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  dbus,
-  cmake,
-  pkg-config,
-  bash-completion,
-  gsl,
-  popt,
-  clightd,
-  systemd,
-  libconfig,
-  libmodule,
-  withGeoclue ? true,
-  geoclue2,
-  withUpower ? true,
-  upower,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "clight";
-  version = "4.11";
-
-  src = fetchFromGitHub {
-    owner = "FedeDP";
-    repo = "Clight";
-    rev = version;
-    sha256 = "sha256-Fu38HRP83Yn2jsq9xnCWOXNlV/0hJKD1/cOOp3EV45Q=";
-  };
-
-  nativeBuildInputs = [
-    dbus
-    cmake
-    pkg-config
-    bash-completion
-  ];
-
-  buildInputs = [
-    gsl
-    popt
-    upower
-    clightd
-    systemd
-    geoclue2
-    libconfig
-    libmodule
-  ]
-  ++ lib.optional withGeoclue geoclue2
-  ++ lib.optional withUpower upower;
-
-  cmakeFlags = [
-    "-DSESSION_BUS_DIR=${placeholder "out"}/share/dbus-1/services"
-    "-DBASH_COMPLETIONS_DIR=${placeholder "out"}/share/bash-completions/completions"
-    "-DZSH_COMPLETIONS_DIR=${placeholder "out"}/share/zsh/site-functions"
-  ];
-
-  meta = with lib; {
-    description = "C daemon that turns your webcam into a light sensor";
-    homepage = "https://github.com/FedeDP/Clight";
-    platforms = platforms.linux;
-    license = licenses.gpl3;
-    maintainers = with maintainers; [
-      eadwu
-    ];
-    mainProgram = "clight";
-  };
-}
diff --git a/pkgs/by-name/cl/clight-gui/package.nix b/pkgs/by-name/cl/clight-gui/package.nix
new file mode 100644
index 000000000000..981e6a796028
--- /dev/null
+++ b/pkgs/by-name/cl/clight-gui/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "clight-gui";
+  version = "0-unstable-2023-02-21";
+
+  src = fetchFromGitHub {
+    owner = "nullobsi";
+    repo = "clight-gui";
+    rev = "29e7216bfcc68135350a695ce446134bcb0463a6";
+    hash = "sha256-U4vaMwnVDZnYLc+K3/yD81Q1vyBL8uSrrhOHbjbox5U=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.0)" \
+                     "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  buildInputs = with libsForQt5; [
+    qtbase
+    qtcharts
+  ];
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  meta = {
+    description = "Qt GUI for clight";
+    homepage = "https://github.com/nullobsi/clight-gui";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nickhu ];
+    mainProgram = "clight-gui";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/cl/clight/package.nix b/pkgs/by-name/cl/clight/package.nix
new file mode 100644
index 000000000000..12c3f814fd80
--- /dev/null
+++ b/pkgs/by-name/cl/clight/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  dbus,
+  cmake,
+  pkg-config,
+  bash-completion,
+  gsl,
+  popt,
+  clightd,
+  systemd,
+  libconfig,
+  libmodule,
+  withGeoclue ? true,
+  geoclue2,
+  withUpower ? true,
+  upower,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "clight";
+  version = "4.11";
+
+  src = fetchFromGitHub {
+    owner = "FedeDP";
+    repo = "Clight";
+    tag = finalAttrs.version;
+    hash = "sha256-Fu38HRP83Yn2jsq9xnCWOXNlV/0hJKD1/cOOp3EV45Q=";
+  };
+
+  nativeBuildInputs = [
+    dbus
+    cmake
+    pkg-config
+    bash-completion
+  ];
+
+  buildInputs = [
+    gsl
+    popt
+    upower
+    clightd
+    systemd
+    geoclue2
+    libconfig
+    libmodule
+  ]
+  ++ lib.optional withGeoclue geoclue2
+  ++ lib.optional withUpower upower;
+
+  cmakeFlags = [
+    "-DSESSION_BUS_DIR=${placeholder "out"}/share/dbus-1/services"
+    "-DBASH_COMPLETIONS_DIR=${placeholder "out"}/share/bash-completions/completions"
+    "-DZSH_COMPLETIONS_DIR=${placeholder "out"}/share/zsh/site-functions"
+  ];
+
+  meta = {
+    description = "C daemon that turns your webcam into a light sensor";
+    homepage = "https://github.com/FedeDP/Clight";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      eadwu
+    ];
+    mainProgram = "clight";
+  };
+})
diff --git a/pkgs/by-name/cl/clightd/package.nix b/pkgs/by-name/cl/clightd/package.nix
new file mode 100644
index 000000000000..0d4881e449f0
--- /dev/null
+++ b/pkgs/by-name/cl/clightd/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  dbus,
+  cmake,
+  pkg-config,
+  wayland-scanner,
+  glib,
+  udev,
+  polkit,
+  libusb1,
+  libjpeg,
+  libmodule,
+  libXdmcp,
+  util-linux,
+  libpthreadstubs,
+  enableDdc ? true,
+  ddcutil,
+  enableDpms ? true,
+  libXext,
+  enableGamma ? true,
+  libdrm,
+  libXrandr,
+  libiio,
+  wayland,
+  enableScreen ? true,
+  enableYoctolight ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "clightd";
+  version = "5.9";
+
+  src = fetchFromGitHub {
+    owner = "FedeDP";
+    repo = "Clightd";
+    tag = finalAttrs.version;
+    hash = "sha256-LOhBBd7QL5kH4TzMFgrh70C37WsFdsiKArP+tIEiPWo=";
+  };
+
+  # dbus-1.pc has datadir=/etc
+  SYSTEM_BUS_DIR = "${placeholder "out"}/share/dbus-1/system-services";
+  # polkit-gobject-1.pc has prefix=${polkit.out}
+  POLKIT_ACTION_DIR = "${placeholder "out"}/share/polkit-1/actions";
+
+  postPatch = ''
+    sed -i "s@pkg_get_variable(SYSTEM_BUS_DIR.*@set(SYSTEM_BUS_DIR $SYSTEM_BUS_DIR)@" CMakeLists.txt
+    sed -i "s@pkg_get_variable(POLKIT_ACTION_DIR.*@set(POLKIT_ACTION_DIR $POLKIT_ACTION_DIR)@" CMakeLists.txt
+  '';
+
+  cmakeFlags = [
+    "-DSYSTEMD_SERVICE_DIR=${placeholder "out"}/lib/systemd/system"
+    "-DDBUS_CONFIG_DIR=${placeholder "out"}/etc/dbus-1/system.d"
+    # systemd.pc has prefix=${systemd.out}
+    "-DMODULE_LOAD_DIR=${placeholder "out"}/lib/modules-load.d"
+  ]
+  ++ lib.optional enableDdc "-DENABLE_DDC=1"
+  ++ lib.optional enableDpms "-DENABLE_DPMS=1"
+  ++ lib.optional enableGamma "-DENABLE_GAMMA=1"
+  ++ lib.optional enableScreen "-DENABLE_SCREEN=1"
+  ++ lib.optional enableYoctolight "-DENABLE_YOCTOLIGHT=1";
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = [
+    dbus
+    glib
+    udev
+    polkit
+    libusb1
+    libjpeg
+    libmodule
+    libiio
+
+    libXdmcp
+    util-linux
+    libpthreadstubs
+  ]
+  ++ lib.optionals enableDdc [ ddcutil ]
+  ++ lib.optionals enableDpms [ libXext ]
+  ++ lib.optionals enableGamma [ libXrandr ]
+  ++ lib.optionals (enableDpms || enableGamma || enableScreen) [
+    libdrm
+    wayland
+  ];
+
+  postInstall = ''
+    mkdir -p $out/bin
+    ln -svT $out/libexec/clightd $out/bin/clightd
+  '';
+
+  meta = {
+    description = "Linux bus interface that changes screen brightness/temperature";
+    mainProgram = "clightd";
+    homepage = "https://github.com/FedeDP/Clightd";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      eadwu
+    ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c71f9f91683a..62c69179903a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10721,12 +10721,6 @@ with pkgs;
     inherit (darwin) DarwinTools;
   };
 
-  clight = callPackage ../applications/misc/clight { };
-
-  clight-gui = libsForQt5.callPackage ../applications/misc/clight/clight-gui.nix { };
-
-  clightd = callPackage ../applications/misc/clight/clightd.nix { };
-
   clipgrab = libsForQt5.callPackage ../applications/video/clipgrab { };
 
   cmus = callPackage ../applications/audio/cmus {
