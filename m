From: "4JX" <79868816+4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckb-next: Switch to Qt6
Date: Sat, 27 Sep 2025 15:26:15 +0000
Message-ID: <446679.patch.33f04ffa8457@nixpkgs.nixlore.dev>
In-Reply-To: <446679@nixpkgs.nixlore.dev>
References: <446679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446679/commits/33f04ffa845724086e5d7ab5b92838249d242d71
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move to by-name, and temporarily switch to pinning from a commit to solve the build issue.
---
 pkgs/by-name/ck/ckb-next/install-dirs.patch | 13 ++++
 pkgs/by-name/ck/ckb-next/modprobe.patch     | 26 +++++++
 pkgs/by-name/ck/ckb-next/package.nix        | 80 ++++++++++++++++++++
 pkgs/tools/misc/ckb-next/default.nix        | 83 ---------------------
 pkgs/tools/misc/ckb-next/install-dirs.patch | 13 ----
 pkgs/tools/misc/ckb-next/modprobe.patch     | 26 -------
 pkgs/top-level/all-packages.nix             |  2 -
 7 files changed, 119 insertions(+), 124 deletions(-)
 create mode 100644 pkgs/by-name/ck/ckb-next/install-dirs.patch
 create mode 100644 pkgs/by-name/ck/ckb-next/modprobe.patch
 create mode 100644 pkgs/by-name/ck/ckb-next/package.nix
 delete mode 100644 pkgs/tools/misc/ckb-next/default.nix
 delete mode 100644 pkgs/tools/misc/ckb-next/install-dirs.patch
 delete mode 100644 pkgs/tools/misc/ckb-next/modprobe.patch

diff --git a/pkgs/by-name/ck/ckb-next/install-dirs.patch b/pkgs/by-name/ck/ckb-next/install-dirs.patch
new file mode 100644
index 000000000000..05a661c7ffc0
--- /dev/null
+++ b/pkgs/by-name/ck/ckb-next/install-dirs.patch
@@ -0,0 +1,13 @@
+diff --git a/src/daemon/CMakeLists.txt b/src/daemon/CMakeLists.txt
+index a04b80c..2969b3b 100644
+--- a/src/daemon/CMakeLists.txt
++++ b/src/daemon/CMakeLists.txt
+@@ -437,7 +437,7 @@ if ("${CKB_NEXT_INIT_SYSTEM}" STREQUAL "launchd")
+ elseif ("${CKB_NEXT_INIT_SYSTEM}" STREQUAL "systemd")
+     install(
+         FILES "${CMAKE_CURRENT_BINARY_DIR}/service/ckb-next-daemon.service"
+-        DESTINATION "${SYSTEMD_UNIT_INSTALL_DIR}"
++        DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/systemd/system"
+         PERMISSIONS
+         OWNER_READ OWNER_WRITE
+         GROUP_READ
diff --git a/pkgs/by-name/ck/ckb-next/modprobe.patch b/pkgs/by-name/ck/ckb-next/modprobe.patch
new file mode 100644
index 000000000000..257683e11f67
--- /dev/null
+++ b/pkgs/by-name/ck/ckb-next/modprobe.patch
@@ -0,0 +1,26 @@
+diff --git a/src/daemon/input_linux.c b/src/daemon/input_linux.c
+index 933e628..c4f97f2 100644
+--- a/src/daemon/input_linux.c
++++ b/src/daemon/input_linux.c
+@@ -70,7 +70,7 @@ int os_inputopen(usbdevice* kb){
+ 
+     // If not available, load the module
+     if(fd < 0){
+-        if(system("modprobe uinput") != 0) {
++        if(system("@kmod@/bin/modprobe uinput") != 0) {
+             ckb_fatal("Failed to load uinput module");
+             return 1;
+         }
+diff --git a/src/gui/mainwindow.cpp b/src/gui/mainwindow.cpp
+index eeadaf8..87de71f 100644
+--- a/src/gui/mainwindow.cpp
++++ b/src/gui/mainwindow.cpp
+@@ -309,7 +309,7 @@ void MainWindow::updateVersion(){
+ #elif defined(Q_OS_LINUX)
+             if(!(QFileInfo("/dev/uinput").exists() || QFileInfo("/dev/input/uinput").exists())){
+                 QProcess modprobe;
+-                modprobe.start("modprobe", QStringList("uinput"));
++                modprobe.start("@kmod@/bin/modprobe", QStringList("uinput"));
+ 
+                 if(!modprobe.waitForFinished())
+                     qDebug() << "Modprobe error";
diff --git a/pkgs/by-name/ck/ckb-next/package.nix b/pkgs/by-name/ck/ckb-next/package.nix
new file mode 100644
index 000000000000..70f4db66cb5d
--- /dev/null
+++ b/pkgs/by-name/ck/ckb-next/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  fetchFromGitHub,
+  replaceVars,
+  udev,
+  stdenv,
+  pkg-config,
+  qt6,
+  qt6Packages,
+  cmake,
+  zlib,
+  kmod,
+  libXdmcp,
+  gnused,
+  withPulseaudio ? stdenv.hostPlatform.isLinux,
+  libpulseaudio,
+  udevCheckHook,
+  wayland-protocols,
+}:
+
+stdenv.mkDerivation {
+  version = "0.6.2-unstable-2025-09-25";
+  pname = "ckb-next";
+
+  src = fetchFromGitHub {
+    owner = "ckb-next";
+    repo = "ckb-next";
+    rev = "4bf942dba5e73c2778ef797b6b8dd6b0239aca9a";
+    hash = "sha256-sKgA1LZXZ64OixhbBWYUyCN4y29DRG0O0b/bAMd1I8M=";
+  };
+
+  buildInputs = [
+    udev
+    qt6.qtbase
+    zlib
+    libXdmcp
+    qt6.qttools
+    qt6Packages.quazip
+    qt6.qtwayland
+    wayland-protocols
+  ]
+  ++ lib.optional withPulseaudio libpulseaudio;
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    pkg-config
+    cmake
+    udevCheckHook
+  ];
+
+  cmakeFlags = [
+    "-DINSTALL_DIR_ANIMATIONS=libexec"
+    "-DUDEV_RULE_DIRECTORY=lib/udev/rules.d"
+    "-DFORCE_INIT_SYSTEM=systemd"
+    "-DDISABLE_UPDATER=1"
+  ];
+
+  patches = [
+    ./install-dirs.patch
+    (replaceVars ./modprobe.patch {
+      inherit kmod;
+    })
+  ];
+
+  doInstallCheck = true;
+
+  postInstall = ''
+    substituteInPlace "$out/lib/udev/rules.d/99-ckb-next-daemon.rules" \
+      --replace-fail "/usr/bin/env sed" "${lib.getExe gnused}"
+  '';
+
+  meta = {
+    description = "Driver and configuration tool for Corsair keyboards and mice";
+    homepage = "https://github.com/ckb-next/ckb-next";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    mainProgram = "ckb-next";
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
deleted file mode 100644
index 61682c9b017c..000000000000
--- a/pkgs/tools/misc/ckb-next/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  wrapQtAppsHook,
-  fetchFromGitHub,
-  replaceVars,
-  udev,
-  stdenv,
-  pkg-config,
-  qtbase,
-  cmake,
-  zlib,
-  kmod,
-  libXdmcp,
-  qttools,
-  qtx11extras,
-  libdbusmenu,
-  gnused,
-  withPulseaudio ? stdenv.hostPlatform.isLinux,
-  libpulseaudio,
-  quazip,
-  udevCheckHook,
-}:
-
-stdenv.mkDerivation rec {
-  version = "0.6.2";
-  pname = "ckb-next";
-
-  src = fetchFromGitHub {
-    owner = "ckb-next";
-    repo = "ckb-next";
-    rev = "v${version}";
-    hash = "sha256-lA1FpUee2SpUQwJotbYhG0QX7LT5l2PP9lJ9F3uNtdU=";
-  };
-
-  buildInputs = [
-    udev
-    qtbase
-    zlib
-    libXdmcp
-    qttools
-    qtx11extras
-    libdbusmenu
-    quazip
-  ]
-  ++ lib.optional withPulseaudio libpulseaudio;
-
-  nativeBuildInputs = [
-    wrapQtAppsHook
-    pkg-config
-    cmake
-    udevCheckHook
-  ];
-
-  cmakeFlags = [
-    "-DINSTALL_DIR_ANIMATIONS=libexec"
-    "-DUDEV_RULE_DIRECTORY=lib/udev/rules.d"
-    "-DFORCE_INIT_SYSTEM=systemd"
-    "-DDISABLE_UPDATER=1"
-  ];
-
-  patches = [
-    ./install-dirs.patch
-    (replaceVars ./modprobe.patch {
-      inherit kmod;
-    })
-  ];
-
-  doInstallCheck = true;
-
-  postInstall = ''
-    substituteInPlace "$out/lib/udev/rules.d/99-ckb-next-daemon.rules" \
-      --replace-fail "/usr/bin/env sed" "${lib.getExe gnused}"
-  '';
-
-  meta = {
-    description = "Driver and configuration tool for Corsair keyboards and mice";
-    homepage = "https://github.com/ckb-next/ckb-next";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    mainProgram = "ckb-next";
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/tools/misc/ckb-next/install-dirs.patch b/pkgs/tools/misc/ckb-next/install-dirs.patch
deleted file mode 100644
index 05a661c7ffc0..000000000000
--- a/pkgs/tools/misc/ckb-next/install-dirs.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/daemon/CMakeLists.txt b/src/daemon/CMakeLists.txt
-index a04b80c..2969b3b 100644
---- a/src/daemon/CMakeLists.txt
-+++ b/src/daemon/CMakeLists.txt
-@@ -437,7 +437,7 @@ if ("${CKB_NEXT_INIT_SYSTEM}" STREQUAL "launchd")
- elseif ("${CKB_NEXT_INIT_SYSTEM}" STREQUAL "systemd")
-     install(
-         FILES "${CMAKE_CURRENT_BINARY_DIR}/service/ckb-next-daemon.service"
--        DESTINATION "${SYSTEMD_UNIT_INSTALL_DIR}"
-+        DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/systemd/system"
-         PERMISSIONS
-         OWNER_READ OWNER_WRITE
-         GROUP_READ
diff --git a/pkgs/tools/misc/ckb-next/modprobe.patch b/pkgs/tools/misc/ckb-next/modprobe.patch
deleted file mode 100644
index 257683e11f67..000000000000
--- a/pkgs/tools/misc/ckb-next/modprobe.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/src/daemon/input_linux.c b/src/daemon/input_linux.c
-index 933e628..c4f97f2 100644
---- a/src/daemon/input_linux.c
-+++ b/src/daemon/input_linux.c
-@@ -70,7 +70,7 @@ int os_inputopen(usbdevice* kb){
- 
-     // If not available, load the module
-     if(fd < 0){
--        if(system("modprobe uinput") != 0) {
-+        if(system("@kmod@/bin/modprobe uinput") != 0) {
-             ckb_fatal("Failed to load uinput module");
-             return 1;
-         }
-diff --git a/src/gui/mainwindow.cpp b/src/gui/mainwindow.cpp
-index eeadaf8..87de71f 100644
---- a/src/gui/mainwindow.cpp
-+++ b/src/gui/mainwindow.cpp
-@@ -309,7 +309,7 @@ void MainWindow::updateVersion(){
- #elif defined(Q_OS_LINUX)
-             if(!(QFileInfo("/dev/uinput").exists() || QFileInfo("/dev/input/uinput").exists())){
-                 QProcess modprobe;
--                modprobe.start("modprobe", QStringList("uinput"));
-+                modprobe.start("@kmod@/bin/modprobe", QStringList("uinput"));
- 
-                 if(!modprobe.waitForFinished())
-                     qDebug() << "Modprobe error";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e256646fa9b..1d744ba764a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2303,8 +2303,6 @@ with pkgs;
 
   cffconvert = python3Packages.toPythonApplication python3Packages.cffconvert;
 
-  ckb-next = libsForQt5.callPackage ../tools/misc/ckb-next { };
-
   clickhouse-lts = callPackage ../by-name/cl/clickhouse/lts.nix { };
 
   cmdpack = callPackages ../tools/misc/cmdpack { };
