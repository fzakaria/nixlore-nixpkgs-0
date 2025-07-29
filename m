From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] caesium-image-compressor: init at 2.8.5
Date: Tue, 29 Jul 2025 13:10:38 +0000
Message-ID: <429347.patch.2d69c7882c54@nixpkgs.nixlore.dev>
In-Reply-To: <429347@nixpkgs.nixlore.dev>
References: <429347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429347/commits/2d69c7882c54af551280ad412dafe6cba7fe9ca5
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
Co-authored-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../add-missing-include.patch                 |  12 ++
 .../cmake-prefix-qt.patch                     |  16 ++
 .../disable-sparkle-updates.patch             | 154 ++++++++++++++++++
 .../libcaesium-fix.patch                      |  29 ++++
 .../macos-install.patch                       |  23 +++
 .../ca/caesium-image-compressor/package.nix   |  59 +++++++
 6 files changed, 293 insertions(+)
 create mode 100644 pkgs/by-name/ca/caesium-image-compressor/add-missing-include.patch
 create mode 100644 pkgs/by-name/ca/caesium-image-compressor/cmake-prefix-qt.patch
 create mode 100644 pkgs/by-name/ca/caesium-image-compressor/disable-sparkle-updates.patch
 create mode 100644 pkgs/by-name/ca/caesium-image-compressor/libcaesium-fix.patch
 create mode 100644 pkgs/by-name/ca/caesium-image-compressor/macos-install.patch
 create mode 100644 pkgs/by-name/ca/caesium-image-compressor/package.nix

diff --git a/pkgs/by-name/ca/caesium-image-compressor/add-missing-include.patch b/pkgs/by-name/ca/caesium-image-compressor/add-missing-include.patch
new file mode 100644
index 000000000000..ded596591767
--- /dev/null
+++ b/pkgs/by-name/ca/caesium-image-compressor/add-missing-include.patch
@@ -0,0 +1,12 @@
+diff --git a/src/MainWindow.h b/src/MainWindow.h
+index 75a1e47..399a4e3 100644
+--- a/src/MainWindow.h
++++ b/src/MainWindow.h
+@@ -6,6 +6,7 @@
+ #include <QItemSelection>
+ #include <QMainWindow>
+ #include <QShowEvent>
++#include <QElapsedTimer>
+ #include <QSystemTrayIcon>
+ #include <climits>
+ #include <dialogs/AboutDialog.h>
diff --git a/pkgs/by-name/ca/caesium-image-compressor/cmake-prefix-qt.patch b/pkgs/by-name/ca/caesium-image-compressor/cmake-prefix-qt.patch
new file mode 100644
index 000000000000..b1f851a12304
--- /dev/null
+++ b/pkgs/by-name/ca/caesium-image-compressor/cmake-prefix-qt.patch
@@ -0,0 +1,16 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 277ab62..c9925ca 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -48,10 +48,6 @@ elseif (WIN32)
+     set(CAESIUM_ICON ${CMAKE_CURRENT_SOURCE_DIR}/resources/icons.rc)
+ endif ()
+
+-if (NOT (DEFINED ENV{CMAKE_PREFIX_PATH} OR DEFINED CMAKE_PREFIX_PATH))
+-    message(FATAL_ERROR "CMAKE_PREFIX_PATH is not defined. Cannot find Qt dir.")
+-endif ()
+-
+ if (WIN32)
+     set(WINSPARKLE_LIB_DIR ${CMAKE_BINARY_DIR}/libwinsparkle-prefix/src/libwinsparkle/x64/Release)
+     link_directories(${WINSPARKLE_LIB_DIR})
+
diff --git a/pkgs/by-name/ca/caesium-image-compressor/disable-sparkle-updates.patch b/pkgs/by-name/ca/caesium-image-compressor/disable-sparkle-updates.patch
new file mode 100644
index 000000000000..49ef9a97baed
--- /dev/null
+++ b/pkgs/by-name/ca/caesium-image-compressor/disable-sparkle-updates.patch
@@ -0,0 +1,154 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 277ab62..510b3d5 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -6,12 +6,12 @@ set(CMAKE_CXX_EXTENSIONS OFF)
+ set(CMAKE_INCLUDE_CURRENT_DIR ON)
+ set(TARGET caesium_image_compressor)
+ file(STRINGS "libcaesium.conf" LIBCAESIUM_VERSION)
++
++message("-- Configuring for portable")
++add_compile_definitions(IS_PORTABLE)
++
+ if (WIN32)
+     set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS}")
+-    if (DEFINED PORTABLE AND PORTABLE)
+-        message("-- Configuring for portable")
+-        add_compile_definitions(IS_PORTABLE)
+-    endif ()
+ elseif (APPLE)
+     set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -Wno-deprecated-declarations -Wno-deprecated-register -Wno-deprecated")
+ else ()
+@@ -57,20 +57,6 @@ if (WIN32)
+     link_directories(${WINSPARKLE_LIB_DIR})
+ endif ()
+
+-if (APPLE)
+-    if (NOT DEFINED LIBSSH_INCLUDE_DIR)
+-        message(FATAL_ERROR "LIBSSH_INCLUDE_DIR is not defined. Cannot find libssh include dir.")
+-    else ()
+-        include_directories(${LIBSSH_INCLUDE_DIR})
+-    endif ()
+-
+-    if (NOT DEFINED SPARKLE_INCLUDE_DIR)
+-        message(FATAL_ERROR "SPARKLE_INCLUDE_DIR is not defined. Cannot find Sparkle include dir.")
+-    else ()
+-        include_directories(${SPARKLE_INCLUDE_DIR})
+-    endif ()
+-endif ()
+-
+ set(LIBCAESIUM_SOURCE_DIR ${CMAKE_BINARY_DIR}/libcaesium-prefix/src/libcaesium)
+
+ if (NOT CMAKE_BUILD_TYPE)
+@@ -119,11 +105,7 @@ set(SOURCES
+ )
+
+ if (APPLE)
+-    set(OSX_SOURCES
+-            src/updater/osx/AutoUpdater.cpp
+-            src/updater/osx/CocoaInitializer.mm
+-            src/updater/osx/SparkleAutoUpdater.mm
+-    )
++    set(OSX_SOURCES "")
+ endif ()
+
+ set(UI
+@@ -245,7 +227,7 @@ endif ()
+ # --- WinSparkle ---
+
+ if (APPLE)
+-    set(OSX_FRAMEWORKS "-framework AppKit -framework Carbon -framework Foundation -framework ApplicationServices -framework Sparkle")
++    set(OSX_FRAMEWORKS "-framework AppKit -framework Carbon -framework Foundation -framework ApplicationServices")
+     set_target_properties(${TARGET} PROPERTIES MACOSX_BUNDLE_INFO_PLIST "${CMAKE_SOURCE_DIR}/Info.plist" LINK_FLAGS "-F/Library/Frameworks -Wl -rpath @loader_path/../Frameworks")
+ endif ()
+
+diff --git a/Info.plist b/Info.plist
+index 377a1fb..7d6ce63 100644
+--- a/Info.plist
++++ b/Info.plist
+@@ -22,11 +22,5 @@
+         <string>2.8.5</string>
+         <key>CFBundleVersion</key>
+         <string>2.8.5</string>
+-        <key>SUFeedURL</key>
+-        <string>https://saerasoft.com/repository/com.saerasoft.caesium/osx/appcast.xml</string>
+-        <key>SUEnableAutomaticChecks</key>
+-        <true/>
+-        <key>SUPublicEDKey</key>
+-        <string>0depzkajPbKtmcA32EUat1buX9Z6Vn7cRazkmtWALvM=</string>
+     </dict>
+ </plist>
+diff --git a/src/MainWindow.cpp b/src/MainWindow.cpp
+index 3d2928c..24a0fd7 100644
+--- a/src/MainWindow.cpp
++++ b/src/MainWindow.cpp
+@@ -22,12 +22,12 @@
+ #include <utility>
+ #include <widgets/QCaesiumMessageBox.h>
+
+-#ifdef Q_OS_MAC
++#if defined(Q_OS_MAC) && !defined(IS_PORTABLE)
+ #include "./updater/osx/CocoaInitializer.h"
+ #include "./updater/osx/SparkleAutoUpdater.h"
+ #endif
+
+-#ifdef Q_OS_WIN
++#if defined(Q_OS_WIN) && !defined(IS_PORTABLE)
+ #include "./updater/win/winsparkle.h"
+ #endif
+
+@@ -165,7 +165,7 @@ MainWindow::MainWindow(QWidget* parent)
+
+ MainWindow::~MainWindow()
+ {
+-#ifdef Q_OS_WIN
++#if defined(Q_OS_WIN) && !defined(IS_PORTABLE)
+     win_sparkle_cleanup();
+ #endif
+
+@@ -1077,7 +1077,7 @@ void MainWindow::cModelItemsChanged() const
+ void MainWindow::initUpdater()
+ {
+
+-#ifdef Q_OS_MAC
++#if defined(Q_OS_MAC) && !defined(IS_PORTABLE)
+     CocoaInitializer initializer;
+     auto updater = new SparkleAutoUpdater("https://saerasoft.com/repository/com.saerasoft.caesium/osx/appcast.xml");
+     updater->setCheckForUpdatesAutomatically(QSettings().value("preferences/general/check_updates_at_startup", true).toBool());
+diff --git a/src/dialogs/AboutDialog.cpp b/src/dialogs/AboutDialog.cpp
+index d3400dd..9abd43a 100644
+--- a/src/dialogs/AboutDialog.cpp
++++ b/src/dialogs/AboutDialog.cpp
+@@ -3,12 +3,12 @@
+ #include "ui_AboutDialog.h"
+ #include <QSettings>
+
+-#ifdef Q_OS_MAC
++#if defined(Q_OS_MAC) && !defined(IS_PORTABLE)
+ #include "./updater/osx/CocoaInitializer.h"
+ #include "./updater/osx/SparkleAutoUpdater.h"
+ #endif
+
+-#ifdef Q_OS_WIN
++#if defined(Q_OS_WIN) && !defined(IS_PORTABLE)
+ #include "./updater/win/winsparkle.h"
+ #endif
+
+@@ -41,7 +41,7 @@ AboutDialog::~AboutDialog()
+
+ void AboutDialog::onCheckForUpdatesClicked()
+ {
+-#ifdef Q_OS_MAC
++#if defined(Q_OS_MAC) && !defined(IS_PORTABLE)
+     ui->checkForUpdates_Button->setEnabled(false);
+     CocoaInitializer initializer;
+     auto updater = new SparkleAutoUpdater("https://saerasoft.com/repository/com.saerasoft.caesium/osx/appcast.xml");
+@@ -49,7 +49,7 @@ void AboutDialog::onCheckForUpdatesClicked()
+     ui->checkForUpdates_Button->setEnabled(true);
+ #endif
+
+-#ifdef Q_OS_WIN
++#if defined(Q_OS_WIN) && !defined(IS_PORTABLE)
+     win_sparkle_check_update_with_ui();
+ #endif
+ }
diff --git a/pkgs/by-name/ca/caesium-image-compressor/libcaesium-fix.patch b/pkgs/by-name/ca/caesium-image-compressor/libcaesium-fix.patch
new file mode 100644
index 000000000000..bce51b5fe328
--- /dev/null
+++ b/pkgs/by-name/ca/caesium-image-compressor/libcaesium-fix.patch
@@ -0,0 +1,29 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 277ab62..3fbe1f9 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -214,7 +214,10 @@ else ()
+     set(LIBCAESIUM_EXTERNAL_PATH ${LIBCAESIUM_SOURCE_DIR}/target/${LIBCAESIUM_BUILD_TYPE}/libcaesium.so)
+ endif ()
+
+-ExternalProject_Add(
++if (LIBCAESIUM)
++    target_link_libraries(${TARGET} PRIVATE ${LIBCAESIUM})
++else ()
++    ExternalProject_Add(
+         libcaesium
+         GIT_REPOSITORY https://github.com/Lymphatus/libcaesium
+         GIT_TAG ${LIBCAESIUM_VERSION}
+@@ -225,8 +228,9 @@ ExternalProject_Add(
+         LOG_OUTPUT_ON_FAILURE ON
+         LOG_BUILD ON
+         BUILD_BYPRODUCTS ${LIBCAESIUM_EXTERNAL_PATH}
+-)
+-add_dependencies(${TARGET} libcaesium)
++    )
++    add_dependencies(${TARGET} libcaesium)
++endif ()
+
+ # --- WinSparkle ---
+ if (WIN32)
+
diff --git a/pkgs/by-name/ca/caesium-image-compressor/macos-install.patch b/pkgs/by-name/ca/caesium-image-compressor/macos-install.patch
new file mode 100644
index 000000000000..5bde445e151d
--- /dev/null
+++ b/pkgs/by-name/ca/caesium-image-compressor/macos-install.patch
@@ -0,0 +1,23 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index e34e865..f291f87 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -73,9 +73,6 @@ endif ()
+
+ string(TOLOWER ${CMAKE_BUILD_TYPE} LIBCAESIUM_BUILD_TYPE)
+
+-if (NOT WIN32)
+-    link_directories(${LIBCAESIUM_SOURCE_DIR}/target/${LIBCAESIUM_BUILD_TYPE})
+-endif ()
+ find_package(QT NAMES Qt6 Qt5 COMPONENTS Widgets Core Gui Concurrent Svg Network LinguistTools REQUIRED)
+ find_package(Qt${QT_VERSION_MAJOR} COMPONENTS Widgets Core Gui Concurrent Svg Network LinguistTools REQUIRED)
+
+@@ -169,8 +166,6 @@ set(RESOURCES
+
+ if (WIN32)
+     add_executable(${TARGET} WIN32 ${SOURCES} ${UI} ${RESOURCES} ${CAESIUM_ICON} ${QM_FILES})
+-elseif (APPLE)
+-    add_executable(${TARGET} MACOSX_BUNDLE ${SOURCES} ${OSX_SOURCES} ${UI} ${RESOURCES} ${CAESIUM_ICON} ${QM_FILES})
+ else ()
+     add_executable(${TARGET} ${SOURCES} ${OSX_SOURCES} ${UI} ${RESOURCES} ${CAESIUM_ICON} ${QM_FILES})
+     install(TARGETS ${TARGET} RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
diff --git a/pkgs/by-name/ca/caesium-image-compressor/package.nix b/pkgs/by-name/ca/caesium-image-compressor/package.nix
new file mode 100644
index 000000000000..f0e726ac4148
--- /dev/null
+++ b/pkgs/by-name/ca/caesium-image-compressor/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6,
+  cmake,
+  libcaesium,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "caesium-image-compressor";
+  version = "2.8.5";
+
+  src = fetchFromGitHub {
+    owner = "Lymphatus";
+    repo = "caesium-image-compressor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uzDbi6J18BVccm9d8yhLRPPJXdt7parwE19zOfCAwnY=";
+  };
+
+  patches = [
+    ./add-missing-include.patch
+    ./cmake-prefix-qt.patch
+    ./libcaesium-fix.patch
+    ./disable-sparkle-updates.patch
+    ./macos-install.patch
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    qt6.wrapQtAppsHook
+    cmake
+  ];
+
+  buildInputs = [
+    libcaesium
+    qt6.qtbase
+    qt6.qtsvg
+    qt6.qttools
+  ];
+
+  # not sure why the path for libcaesium.dylib is being set to /nix/var/nix/builds/.../
+  # so just fixing it at the end
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    ln -s "$out/bin/Caesium Image Compressor" $out/bin/caesium-image-compressor
+    lib=$(otool -L "$out/bin/caesium-image-compressor" | grep 'libcaesium.dylib' | awk '{print $1}')
+    install_name_tool -change "$lib" ${libcaesium}/lib/libcaesium.dylib $out/bin/caesium-image-compressor
+  '';
+
+  meta = {
+    description = "Reduce file size while preserving the overall quality of the image";
+    homepage = "https://github.com/Lymphatus/caesium-image-compressor";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "caesium-image-compressor";
+    maintainers = with lib.maintainers; [ phanirithvij ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
