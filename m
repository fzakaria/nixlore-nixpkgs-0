From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/29] easyaudiosync: modernize, move to by-name/
Date: Sat, 18 Oct 2025 15:24:42 +0000
Message-ID: <453254.patch.5a87b6ae4bc7@nixpkgs.nixlore.dev>
In-Reply-To: <453254@nixpkgs.nixlore.dev>
References: <453254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453254/commits/5a87b6ae4bc71a14901de052cacd6b2fcead5cb6
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../easyaudiosync/0001-fix-project-name.patch |  13 ---
 .../easyaudiosync/0003-fix-darwin-app.patch   |  35 ------
 .../audio/easyaudiosync/0004-force-qt6.patch  |  21 ----
 .../audio/easyaudiosync/default.nix           | 101 ------------------
 .../easyaudiosync/0001-fix-project-name.patch |  13 +++
 .../easyaudiosync/0003-fix-darwin-app.patch   |  35 ++++++
 .../ea/easyaudiosync/0004-force-qt6.patch     |  21 ++++
 pkgs/by-name/ea/easyaudiosync/package.nix     |  99 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 9 files changed, 168 insertions(+), 172 deletions(-)
 delete mode 100644 pkgs/applications/audio/easyaudiosync/0001-fix-project-name.patch
 delete mode 100644 pkgs/applications/audio/easyaudiosync/0003-fix-darwin-app.patch
 delete mode 100644 pkgs/applications/audio/easyaudiosync/0004-force-qt6.patch
 delete mode 100644 pkgs/applications/audio/easyaudiosync/default.nix
 create mode 100644 pkgs/by-name/ea/easyaudiosync/0001-fix-project-name.patch
 create mode 100644 pkgs/by-name/ea/easyaudiosync/0003-fix-darwin-app.patch
 create mode 100644 pkgs/by-name/ea/easyaudiosync/0004-force-qt6.patch
 create mode 100644 pkgs/by-name/ea/easyaudiosync/package.nix

diff --git a/pkgs/applications/audio/easyaudiosync/0001-fix-project-name.patch b/pkgs/applications/audio/easyaudiosync/0001-fix-project-name.patch
deleted file mode 100644
index ebd13112e796..000000000000
--- a/pkgs/applications/audio/easyaudiosync/0001-fix-project-name.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 34f3094..b161ba8 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -4,7 +4,7 @@ if (VCPKG)
-   include("${CMAKE_SOURCE_DIR}/cmake/vcpkg.cmake")
- endif ()
- 
--project("Easy Audio Sync"
-+project("easyaudiosync"
-   VERSION 1.1.2
-   DESCRIPTION "Audio library syncing and conversion utility"
-   HOMEPAGE_URL "https://github.com/complexlogic/EasyAudioSync"
diff --git a/pkgs/applications/audio/easyaudiosync/0003-fix-darwin-app.patch b/pkgs/applications/audio/easyaudiosync/0003-fix-darwin-app.patch
deleted file mode 100644
index f547a20446f3..000000000000
--- a/pkgs/applications/audio/easyaudiosync/0003-fix-darwin-app.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
-index e7befae..e7dc255 100644
---- a/src/CMakeLists.txt
-+++ b/src/CMakeLists.txt
-@@ -86,7 +86,6 @@ if (UNIX)
-     )
-   endif ()
-   if (APPLE)
--    if (DMG)
-       set_target_properties(${EXECUTABLE_NAME} PROPERTIES 
-                             MACOSX_BUNDLE ON
-                             MACOSX_BUNDLE_EXECUTABLE_NAME "${EXECUTABLE_NAME}"
-@@ -94,21 +93,12 @@ if (UNIX)
-                             MACOSX_BUNDLE_ICON_FILE "${EXECUTABLE_NAME}.icns"
-                             MACOSX_BUNDLE_GUI_IDENTIFIER "${RDNS_NAME}"
-                             MACOSX_BUNDLE_LONG_VERSION_STRING "${PROJECT_VERSION}"
--                            MACOSX_BUNDLE_BUNDLE_NAME "${PROJECT_NAME}"
-+                            MACOSX_BUNDLE_BUNDLE_NAME "Easy Audio Sync"
-                             MACOSX_BUNDLE_SHORT_VERSION_STRING "${PROJECT_VERSION}"
-                             MACOSX_BUNDLE_BUNDLE_VERSION "${PROJECT_VERSION}"
-                             MACOSX_BUNDLE_COPYRIGHT "Public Domain"
- 
-       )
--      install(CODE "include(BundleUtilities)\nfixup_bundle(\"${PROJECT_BINARY_DIR}/${EXECUTABLE_NAME}.app\" \"\" \"\")")
--      add_custom_target(my_install COMMAND ${CMAKE_COMMAND} --build . --target install WORKING_DIRECTORY "${PROJECT_BINARY_DIR}")
--      add_custom_target(dmg
--        COMMAND mv "${EXECUTABLE_NAME}.app" "${PROJECT_NAME}.app" # fixup_bundle won't accept app names with spaces so need to manually rename
--        COMMAND "${MACDEPLOYQT}" "${PROJECT_NAME}.app" -dmg
--        COMMAND mv "${PROJECT_NAME}.dmg" "${EXECUTABLE_NAME}-${PROJECT_VERSION}-${CMAKE_OSX_ARCHITECTURES}.dmg"
--        WORKING_DIRECTORY "${PROJECT_BINARY_DIR}")
--      add_dependencies(dmg my_install)
--    endif ()
-   else ()
-     install(TARGETS ${EXECUTABLE_NAME} DESTINATION "${CMAKE_INSTALL_PREFIX}/bin")
-     set (DATA_DIR "${CMAKE_INSTALL_PREFIX}/share")
diff --git a/pkgs/applications/audio/easyaudiosync/0004-force-qt6.patch b/pkgs/applications/audio/easyaudiosync/0004-force-qt6.patch
deleted file mode 100644
index 267f6094039f..000000000000
--- a/pkgs/applications/audio/easyaudiosync/0004-force-qt6.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 7065538..1946574 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -19,14 +19,8 @@ set(EXECUTABLE_OUTPUT_PATH "${PROJECT_BINARY_DIR}")
- set(VS_STARTUP_PROJECT ${EXECUTABLE_NAME})
- 
- # Configure options
--if (WIN32 OR APPLE)
--  set(QT_VERSION "6")
--else ()
--  set(QT_VERSION "5" CACHE STRING "Qt major version to use (5 or 6).")
--  if (NOT (QT_VERSION STREQUAL "5" OR QT_VERSION STREQUAL "6"))
--    message(FATAL_ERROR "Unsupported Qt version '${QT_VERSION}'. Only 5 and 6 are supported")
--  endif ()
--endif ()
-+set(QT_VERSION "6")
-+
- if (APPLE)
-   option(DMG "Make deployable DMG" OFF)
- endif ()
diff --git a/pkgs/applications/audio/easyaudiosync/default.nix b/pkgs/applications/audio/easyaudiosync/default.nix
deleted file mode 100644
index a6f744db1b65..000000000000
--- a/pkgs/applications/audio/easyaudiosync/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  qtbase,
-  qttools,
-  spdlog,
-  ffmpeg,
-  taglib,
-  wrapQtAppsHook,
-  makeDesktopItem,
-  copyDesktopItems,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "easyaudiosync";
-  version = "1.1.2";
-
-  src = fetchFromGitHub {
-    owner = "complexlogic";
-    repo = "EasyAudioSync";
-    rev = "v${version}";
-    hash = "sha256-UCOL4DzynKjNDvS0HZ4/K+Wn5lOqHZ0bNop0zqJl5kc=";
-  };
-
-  patches = [
-    ./0001-fix-project-name.patch
-    ./0003-fix-darwin-app.patch
-    ./0004-force-qt6.patch
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-  ]
-  ++ lib.optional stdenv.hostPlatform.isLinux copyDesktopItems;
-
-  buildInputs = [
-    qtbase
-    qttools
-    ffmpeg
-    spdlog
-    taglib
-  ];
-
-  installPhase = ''
-    runHook preInstall
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    mv "easyaudiosync.app" "Easy Audio Sync.app"
-    cp -r "Easy Audio Sync.app" $out/Applications
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    install -Dm755 easyaudiosync $out/bin/easyaudiosync
-
-    for RES in 48 64 128 256; do
-      install -Dm755 "$src/assets/icons/easyaudiosync''${RES}.png" "$out/share/icons/hicolor/''${RES}x''${RES}/apps/easyaudiosync.png"
-    done
-
-    install -Dm755 "$src/assets/icons/easyaudiosync.svg" "$out/share/icons/hicolor/scalable/apps/easyaudiosync.svg"
-  ''
-  + ''
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "easyaudiosync";
-      exec = "easyaudiosync";
-      icon = "easyaudiosync";
-      desktopName = "Easy Audio Sync";
-      categories = [
-        "Qt"
-        "Audio"
-        "AudioVideo"
-      ];
-      comment = "Audio library syncing and conversion utility";
-    })
-  ];
-
-  meta = with lib; {
-    description = "Audio library syncing and conversion utility";
-    longDescription = ''
-      Easy Audio Sync is an audio library syncing and conversion utility.
-      The intended use is syncing an audio library with many lossless files to a mobile device
-      with limited storage.
-
-      The program's design is inspired by the rsync utility. It supports folder-based
-      source to destination syncing, with added audio transcoding capability, and is
-      GUI-based instead of CLI-based.
-    '';
-    homepage = "https://github.com/complexlogic/EasyAudioSync";
-    license = licenses.unlicense;
-    maintainers = with maintainers; [ matteopacini ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/by-name/ea/easyaudiosync/0001-fix-project-name.patch b/pkgs/by-name/ea/easyaudiosync/0001-fix-project-name.patch
new file mode 100644
index 000000000000..ebd13112e796
--- /dev/null
+++ b/pkgs/by-name/ea/easyaudiosync/0001-fix-project-name.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 34f3094..b161ba8 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -4,7 +4,7 @@ if (VCPKG)
+   include("${CMAKE_SOURCE_DIR}/cmake/vcpkg.cmake")
+ endif ()
+ 
+-project("Easy Audio Sync"
++project("easyaudiosync"
+   VERSION 1.1.2
+   DESCRIPTION "Audio library syncing and conversion utility"
+   HOMEPAGE_URL "https://github.com/complexlogic/EasyAudioSync"
diff --git a/pkgs/by-name/ea/easyaudiosync/0003-fix-darwin-app.patch b/pkgs/by-name/ea/easyaudiosync/0003-fix-darwin-app.patch
new file mode 100644
index 000000000000..f547a20446f3
--- /dev/null
+++ b/pkgs/by-name/ea/easyaudiosync/0003-fix-darwin-app.patch
@@ -0,0 +1,35 @@
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index e7befae..e7dc255 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -86,7 +86,6 @@ if (UNIX)
+     )
+   endif ()
+   if (APPLE)
+-    if (DMG)
+       set_target_properties(${EXECUTABLE_NAME} PROPERTIES 
+                             MACOSX_BUNDLE ON
+                             MACOSX_BUNDLE_EXECUTABLE_NAME "${EXECUTABLE_NAME}"
+@@ -94,21 +93,12 @@ if (UNIX)
+                             MACOSX_BUNDLE_ICON_FILE "${EXECUTABLE_NAME}.icns"
+                             MACOSX_BUNDLE_GUI_IDENTIFIER "${RDNS_NAME}"
+                             MACOSX_BUNDLE_LONG_VERSION_STRING "${PROJECT_VERSION}"
+-                            MACOSX_BUNDLE_BUNDLE_NAME "${PROJECT_NAME}"
++                            MACOSX_BUNDLE_BUNDLE_NAME "Easy Audio Sync"
+                             MACOSX_BUNDLE_SHORT_VERSION_STRING "${PROJECT_VERSION}"
+                             MACOSX_BUNDLE_BUNDLE_VERSION "${PROJECT_VERSION}"
+                             MACOSX_BUNDLE_COPYRIGHT "Public Domain"
+ 
+       )
+-      install(CODE "include(BundleUtilities)\nfixup_bundle(\"${PROJECT_BINARY_DIR}/${EXECUTABLE_NAME}.app\" \"\" \"\")")
+-      add_custom_target(my_install COMMAND ${CMAKE_COMMAND} --build . --target install WORKING_DIRECTORY "${PROJECT_BINARY_DIR}")
+-      add_custom_target(dmg
+-        COMMAND mv "${EXECUTABLE_NAME}.app" "${PROJECT_NAME}.app" # fixup_bundle won't accept app names with spaces so need to manually rename
+-        COMMAND "${MACDEPLOYQT}" "${PROJECT_NAME}.app" -dmg
+-        COMMAND mv "${PROJECT_NAME}.dmg" "${EXECUTABLE_NAME}-${PROJECT_VERSION}-${CMAKE_OSX_ARCHITECTURES}.dmg"
+-        WORKING_DIRECTORY "${PROJECT_BINARY_DIR}")
+-      add_dependencies(dmg my_install)
+-    endif ()
+   else ()
+     install(TARGETS ${EXECUTABLE_NAME} DESTINATION "${CMAKE_INSTALL_PREFIX}/bin")
+     set (DATA_DIR "${CMAKE_INSTALL_PREFIX}/share")
diff --git a/pkgs/by-name/ea/easyaudiosync/0004-force-qt6.patch b/pkgs/by-name/ea/easyaudiosync/0004-force-qt6.patch
new file mode 100644
index 000000000000..267f6094039f
--- /dev/null
+++ b/pkgs/by-name/ea/easyaudiosync/0004-force-qt6.patch
@@ -0,0 +1,21 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 7065538..1946574 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -19,14 +19,8 @@ set(EXECUTABLE_OUTPUT_PATH "${PROJECT_BINARY_DIR}")
+ set(VS_STARTUP_PROJECT ${EXECUTABLE_NAME})
+ 
+ # Configure options
+-if (WIN32 OR APPLE)
+-  set(QT_VERSION "6")
+-else ()
+-  set(QT_VERSION "5" CACHE STRING "Qt major version to use (5 or 6).")
+-  if (NOT (QT_VERSION STREQUAL "5" OR QT_VERSION STREQUAL "6"))
+-    message(FATAL_ERROR "Unsupported Qt version '${QT_VERSION}'. Only 5 and 6 are supported")
+-  endif ()
+-endif ()
++set(QT_VERSION "6")
++
+ if (APPLE)
+   option(DMG "Make deployable DMG" OFF)
+ endif ()
diff --git a/pkgs/by-name/ea/easyaudiosync/package.nix b/pkgs/by-name/ea/easyaudiosync/package.nix
new file mode 100644
index 000000000000..d57c432005e4
--- /dev/null
+++ b/pkgs/by-name/ea/easyaudiosync/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  spdlog,
+  ffmpeg,
+  taglib,
+  kdePackages,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "easyaudiosync";
+  version = "1.1.2";
+
+  src = fetchFromGitHub {
+    owner = "complexlogic";
+    repo = "EasyAudioSync";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UCOL4DzynKjNDvS0HZ4/K+Wn5lOqHZ0bNop0zqJl5kc=";
+  };
+
+  patches = [
+    ./0001-fix-project-name.patch
+    ./0003-fix-darwin-app.patch
+    ./0004-force-qt6.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    kdePackages.wrapQtAppsHook
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux copyDesktopItems;
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qttools
+    ffmpeg
+    spdlog
+    taglib
+  ];
+
+  installPhase = ''
+    runHook preInstall
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    mv "easyaudiosync.app" "Easy Audio Sync.app"
+    cp -r "Easy Audio Sync.app" $out/Applications
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    install -Dm755 easyaudiosync $out/bin/easyaudiosync
+
+    for RES in 48 64 128 256; do
+      install -Dm755 "$src/assets/icons/easyaudiosync''${RES}.png" "$out/share/icons/hicolor/''${RES}x''${RES}/apps/easyaudiosync.png"
+    done
+
+    install -Dm755 "$src/assets/icons/easyaudiosync.svg" "$out/share/icons/hicolor/scalable/apps/easyaudiosync.svg"
+  ''
+  + ''
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "easyaudiosync";
+      exec = "easyaudiosync";
+      icon = "easyaudiosync";
+      desktopName = "Easy Audio Sync";
+      categories = [
+        "Qt"
+        "Audio"
+        "AudioVideo"
+      ];
+      comment = "Audio library syncing and conversion utility";
+    })
+  ];
+
+  meta = {
+    description = "Audio library syncing and conversion utility";
+    longDescription = ''
+      Easy Audio Sync is an audio library syncing and conversion utility.
+      The intended use is syncing an audio library with many lossless files to a mobile device
+      with limited storage.
+
+      The program's design is inspired by the rsync utility. It supports folder-based
+      source to destination syncing, with added audio transcoding capability, and is
+      GUI-based instead of CLI-based.
+    '';
+    homepage = "https://github.com/complexlogic/EasyAudioSync";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ matteopacini ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ffcece520160..024aa65180de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1952,8 +1952,6 @@ with pkgs;
     enableSSH = true;
   };
 
-  easyaudiosync = qt6Packages.callPackage ../applications/audio/easyaudiosync { };
-
   easycrypt = callPackage ../applications/science/logic/easycrypt {
     why3 = pkgs.why3.override {
       ideSupport = false;
