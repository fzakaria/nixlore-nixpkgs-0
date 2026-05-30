From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yabause: migrate to pkgs/by-name
Date: Sat, 30 May 2026 22:26:53 +0000
Message-ID: <526152.patch.26d8119a2499@nixpkgs.nixlore.dev>
In-Reply-To: <526152@nixpkgs.nixlore.dev>
References: <526152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526152/commits/26d8119a24991687a9f06be10864aa629de0c1c2
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Fixes-for-Qt-5.11-upgrade.patch      | 67 ------------------
 .../emulators/yabause/default.nix             | 70 -------------------
 .../yabause/linkage-rwx-linux-elf.patch       | 20 ------
 .../0001-Fixes-for-Qt-5.11-upgrade.patch      | 67 ++++++++++++++++++
 .../ya/yabause/linkage-rwx-linux-elf.patch    | 20 ++++++
 pkgs/by-name/ya/yabause/package.nix           | 64 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 --
 7 files changed, 151 insertions(+), 162 deletions(-)
 delete mode 100644 pkgs/applications/emulators/yabause/0001-Fixes-for-Qt-5.11-upgrade.patch
 delete mode 100644 pkgs/applications/emulators/yabause/default.nix
 delete mode 100644 pkgs/applications/emulators/yabause/linkage-rwx-linux-elf.patch
 create mode 100644 pkgs/by-name/ya/yabause/0001-Fixes-for-Qt-5.11-upgrade.patch
 create mode 100644 pkgs/by-name/ya/yabause/linkage-rwx-linux-elf.patch
 create mode 100644 pkgs/by-name/ya/yabause/package.nix

diff --git a/pkgs/applications/emulators/yabause/0001-Fixes-for-Qt-5.11-upgrade.patch b/pkgs/applications/emulators/yabause/0001-Fixes-for-Qt-5.11-upgrade.patch
deleted file mode 100644
index 43539ef4ca58..000000000000
--- a/pkgs/applications/emulators/yabause/0001-Fixes-for-Qt-5.11-upgrade.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-From 3140afd6fb7dad7a25296526a71b005fb9eae048 Mon Sep 17 00:00:00 2001
-From: Samuel Dionne-Riel <samuel@dionne-riel.com>
-Date: Sat, 8 Sep 2018 00:44:08 -0400
-Subject: [PATCH] Fixes for Qt 5.11 upgrade
-
----
- src/qt/ui/UICheatRaw.cpp | 2 --
- src/qt/ui/UICheatRaw.h   | 2 +-
- src/qt/ui/UICheats.cpp   | 2 ++
- src/qt/ui/UIHexInput.h   | 2 ++
- 4 files changed, 5 insertions(+), 3 deletions(-)
-
-diff --git a/src/qt/ui/UICheatRaw.cpp b/src/qt/ui/UICheatRaw.cpp
-index 4ad82d77..3f78486b 100755
---- a/src/qt/ui/UICheatRaw.cpp
-+++ b/src/qt/ui/UICheatRaw.cpp
-@@ -20,8 +20,6 @@
- #include "UIHexInput.h"
- #include "../QtYabause.h"
- 
--#include <QButtonGroup>
--
- UICheatRaw::UICheatRaw( QWidget* p )
- 	: QDialog( p )
- {
-diff --git a/src/qt/ui/UICheatRaw.h b/src/qt/ui/UICheatRaw.h
-index d97b429d..20318c67 100755
---- a/src/qt/ui/UICheatRaw.h
-+++ b/src/qt/ui/UICheatRaw.h
-@@ -21,7 +21,7 @@
- 
- #include "ui_UICheatRaw.h"
- 
--class QButtonGroup;
-+#include <QButtonGroup>
- 
- class UICheatRaw : public QDialog, public Ui::UICheatRaw
- {
-diff --git a/src/qt/ui/UICheats.cpp b/src/qt/ui/UICheats.cpp
-index c6027972..44d341c3 100755
---- a/src/qt/ui/UICheats.cpp
-+++ b/src/qt/ui/UICheats.cpp
-@@ -21,6 +21,8 @@
- #include "UICheatRaw.h"
- #include "../CommonDialogs.h"
- 
-+#include <QButtonGroup>
-+
- UICheats::UICheats( QWidget* p )
- 	: QDialog( p )
- {
-diff --git a/src/qt/ui/UIHexInput.h b/src/qt/ui/UIHexInput.h
-index f333b016..4bd8aed4 100644
---- a/src/qt/ui/UIHexInput.h
-+++ b/src/qt/ui/UIHexInput.h
-@@ -22,6 +22,8 @@
- #include "ui_UIHexInput.h"
- #include "../QtYabause.h"
- 
-+#include <QValidator>
-+
- class HexValidator : public QValidator
- {
-    Q_OBJECT
--- 
-2.16.4
-
diff --git a/pkgs/applications/emulators/yabause/default.nix b/pkgs/applications/emulators/yabause/default.nix
deleted file mode 100644
index 7a41fc71cf02..000000000000
--- a/pkgs/applications/emulators/yabause/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  pkg-config,
-  wrapQtAppsHook,
-  qtbase,
-  qt5,
-  libGLU,
-  libGL,
-  libglut ? null,
-  openal ? null,
-  SDL2 ? null,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "yabause";
-  version = "0.9.15";
-
-  src = fetchurl {
-    url = "https://web.archive.org/web/20250129091147/http://free.downloads.tuxfamily.net/yabause/releases/${version}/yabause-${version}.tar.gz";
-    sha256 = "1cn2rjjb7d9pkr4g5bqz55vd4pzyb7hg94cfmixjkzzkw0zw8d23";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtbase
-    qt5.qtmultimedia
-    libGLU
-    libGL
-    libglut
-    openal
-    SDL2
-  ];
-
-  patches = [
-    ./linkage-rwx-linux-elf.patch
-    # Fixes derived from
-    # https://github.com/Yabause/yabause/commit/06a816c032c6f7fd79ced6e594dd4b33571a0e73
-    ./0001-Fixes-for-Qt-5.11-upgrade.patch
-  ];
-
-  cmakeFlags = [
-    "-DYAB_NETWORK=ON"
-    "-DYAB_OPTIMIZED_DMA=ON"
-    "-DYAB_PORTS=qt"
-    "-DSH2_DYNAREC=OFF" # https://github.com/Yabause/yabause/issues/270
-  ];
-
-  postPatch = ''
-    substituteInPlace {./,src/,src/runner/}CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
-    substituteInPlace src/{c68k,musashi}/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  meta = {
-    description = "Open-source Sega Saturn emulator";
-    mainProgram = "yabause";
-    homepage = "https://yabause.org/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/applications/emulators/yabause/linkage-rwx-linux-elf.patch b/pkgs/applications/emulators/yabause/linkage-rwx-linux-elf.patch
deleted file mode 100644
index bb0491b373f8..000000000000
--- a/pkgs/applications/emulators/yabause/linkage-rwx-linux-elf.patch
+++ /dev/null
@@ -1,20 +0,0 @@
---- a/src/sh2_dynarec/linkage_x64.s	2013-03-11 20:29:53.112870900 +0100
-+++ b/src/sh2_dynarec/linkage_x64.s	2013-03-11 20:31:48.856778600 +0100
-@@ -747,3 +747,7 @@ breakpoint:
- 	ret
- 	/* Set breakpoint here for debugging */
- 	.size	breakpoint, .-breakpoint
-+
-+#if defined(__linux__) && defined(__ELF__)
-+.section .note.GNU-stack,"",%progbits
-+#endif
---- a/src/sh2_dynarec/linkage_x86.s	2013-03-11 20:30:08.157693100 +0100
-+++ b/src/sh2_dynarec/linkage_x86.s	2013-03-11 20:32:30.993310600 +0100
-@@ -743,3 +743,7 @@ breakpoint:
- 	ret
- 	/* Set breakpoint here for debugging */
- 	.size	breakpoint, .-breakpoint
-+
-+#if defined(__linux__) && defined(__ELF__)
-+.section .note.GNU-stack,"",%progbits
-+#endif
diff --git a/pkgs/by-name/ya/yabause/0001-Fixes-for-Qt-5.11-upgrade.patch b/pkgs/by-name/ya/yabause/0001-Fixes-for-Qt-5.11-upgrade.patch
new file mode 100644
index 000000000000..43539ef4ca58
--- /dev/null
+++ b/pkgs/by-name/ya/yabause/0001-Fixes-for-Qt-5.11-upgrade.patch
@@ -0,0 +1,67 @@
+From 3140afd6fb7dad7a25296526a71b005fb9eae048 Mon Sep 17 00:00:00 2001
+From: Samuel Dionne-Riel <samuel@dionne-riel.com>
+Date: Sat, 8 Sep 2018 00:44:08 -0400
+Subject: [PATCH] Fixes for Qt 5.11 upgrade
+
+---
+ src/qt/ui/UICheatRaw.cpp | 2 --
+ src/qt/ui/UICheatRaw.h   | 2 +-
+ src/qt/ui/UICheats.cpp   | 2 ++
+ src/qt/ui/UIHexInput.h   | 2 ++
+ 4 files changed, 5 insertions(+), 3 deletions(-)
+
+diff --git a/src/qt/ui/UICheatRaw.cpp b/src/qt/ui/UICheatRaw.cpp
+index 4ad82d77..3f78486b 100755
+--- a/src/qt/ui/UICheatRaw.cpp
++++ b/src/qt/ui/UICheatRaw.cpp
+@@ -20,8 +20,6 @@
+ #include "UIHexInput.h"
+ #include "../QtYabause.h"
+ 
+-#include <QButtonGroup>
+-
+ UICheatRaw::UICheatRaw( QWidget* p )
+ 	: QDialog( p )
+ {
+diff --git a/src/qt/ui/UICheatRaw.h b/src/qt/ui/UICheatRaw.h
+index d97b429d..20318c67 100755
+--- a/src/qt/ui/UICheatRaw.h
++++ b/src/qt/ui/UICheatRaw.h
+@@ -21,7 +21,7 @@
+ 
+ #include "ui_UICheatRaw.h"
+ 
+-class QButtonGroup;
++#include <QButtonGroup>
+ 
+ class UICheatRaw : public QDialog, public Ui::UICheatRaw
+ {
+diff --git a/src/qt/ui/UICheats.cpp b/src/qt/ui/UICheats.cpp
+index c6027972..44d341c3 100755
+--- a/src/qt/ui/UICheats.cpp
++++ b/src/qt/ui/UICheats.cpp
+@@ -21,6 +21,8 @@
+ #include "UICheatRaw.h"
+ #include "../CommonDialogs.h"
+ 
++#include <QButtonGroup>
++
+ UICheats::UICheats( QWidget* p )
+ 	: QDialog( p )
+ {
+diff --git a/src/qt/ui/UIHexInput.h b/src/qt/ui/UIHexInput.h
+index f333b016..4bd8aed4 100644
+--- a/src/qt/ui/UIHexInput.h
++++ b/src/qt/ui/UIHexInput.h
+@@ -22,6 +22,8 @@
+ #include "ui_UIHexInput.h"
+ #include "../QtYabause.h"
+ 
++#include <QValidator>
++
+ class HexValidator : public QValidator
+ {
+    Q_OBJECT
+-- 
+2.16.4
+
diff --git a/pkgs/by-name/ya/yabause/linkage-rwx-linux-elf.patch b/pkgs/by-name/ya/yabause/linkage-rwx-linux-elf.patch
new file mode 100644
index 000000000000..bb0491b373f8
--- /dev/null
+++ b/pkgs/by-name/ya/yabause/linkage-rwx-linux-elf.patch
@@ -0,0 +1,20 @@
+--- a/src/sh2_dynarec/linkage_x64.s	2013-03-11 20:29:53.112870900 +0100
++++ b/src/sh2_dynarec/linkage_x64.s	2013-03-11 20:31:48.856778600 +0100
+@@ -747,3 +747,7 @@ breakpoint:
+ 	ret
+ 	/* Set breakpoint here for debugging */
+ 	.size	breakpoint, .-breakpoint
++
++#if defined(__linux__) && defined(__ELF__)
++.section .note.GNU-stack,"",%progbits
++#endif
+--- a/src/sh2_dynarec/linkage_x86.s	2013-03-11 20:30:08.157693100 +0100
++++ b/src/sh2_dynarec/linkage_x86.s	2013-03-11 20:32:30.993310600 +0100
+@@ -743,3 +743,7 @@ breakpoint:
+ 	ret
+ 	/* Set breakpoint here for debugging */
+ 	.size	breakpoint, .-breakpoint
++
++#if defined(__linux__) && defined(__ELF__)
++.section .note.GNU-stack,"",%progbits
++#endif
diff --git a/pkgs/by-name/ya/yabause/package.nix b/pkgs/by-name/ya/yabause/package.nix
new file mode 100644
index 000000000000..c6b4b18885da
--- /dev/null
+++ b/pkgs/by-name/ya/yabause/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  pkg-config,
+  qt5,
+  libGLU,
+  libGL,
+  SDL2,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "yabause";
+  version = "0.9.15";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20250129091147/http://free.downloads.tuxfamily.net/yabause/releases/${version}/yabause-${version}.tar.gz";
+    sha256 = "1cn2rjjb7d9pkr4g5bqz55vd4pzyb7hg94cfmixjkzzkw0zw8d23";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    qt5.qtbase
+    qt5.qtmultimedia
+    libGLU
+    libGL
+    SDL2
+  ];
+
+  patches = [
+    ./linkage-rwx-linux-elf.patch
+    # Fixes derived from
+    # https://github.com/Yabause/yabause/commit/06a816c032c6f7fd79ced6e594dd4b33571a0e73
+    ./0001-Fixes-for-Qt-5.11-upgrade.patch
+  ];
+
+  cmakeFlags = [
+    "-DYAB_NETWORK=ON"
+    "-DYAB_OPTIMIZED_DMA=ON"
+    "-DYAB_PORTS=qt"
+    "-DSH2_DYNAREC=OFF" # https://github.com/Yabause/yabause/issues/270
+  ];
+
+  postPatch = ''
+    substituteInPlace {./,src/,src/runner/}CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace src/{c68k,musashi}/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.6)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  meta = {
+    description = "Open-source Sega Saturn emulator";
+    mainProgram = "yabause";
+    homepage = "https://yabause.org/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8e2d1280902..a147910b021e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1341,11 +1341,6 @@ with pkgs;
   x16-rom = x16.rom;
   x16-run = x16.run;
 
-  yabause = libsForQt5.callPackage ../applications/emulators/yabause {
-    libglut = null;
-    openal = null;
-  };
-
   ### APPLICATIONS/FILE-MANAGERS
 
   vifm-full = vifm.override {
