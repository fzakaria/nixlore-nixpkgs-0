From: "Lan Tian" <xuyh0120@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ela-widget-tools: init at 0-unstable-2025-10-30
Date: Fri, 17 Oct 2025 05:51:35 +0000
Message-ID: <452830.patch.6c7c019f966c@nixpkgs.nixlore.dev>
In-Reply-To: <452830@nixpkgs.nixlore.dev>
References: <452830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452830/commits/6c7c019f966c4f80fe823b4af83b112aad172d49
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ela-widget-tools/fix-install-path.patch   | 90 +++++++++++++++++++
 pkgs/by-name/el/ela-widget-tools/package.nix  | 66 ++++++++++++++
 2 files changed, 156 insertions(+)
 create mode 100644 pkgs/by-name/el/ela-widget-tools/fix-install-path.patch
 create mode 100644 pkgs/by-name/el/ela-widget-tools/package.nix

diff --git a/pkgs/by-name/el/ela-widget-tools/fix-install-path.patch b/pkgs/by-name/el/ela-widget-tools/fix-install-path.patch
new file mode 100644
index 000000000000..3eb047701120
--- /dev/null
+++ b/pkgs/by-name/el/ela-widget-tools/fix-install-path.patch
@@ -0,0 +1,90 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index d04794e..b686747 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -10,11 +10,6 @@ set(CMAKE_CXX_STANDARD 17)
+ set(CMAKE_CXX_STANDARD_REQUIRED ON)
+ add_compile_options("$<$<CXX_COMPILER_ID:MSVC>:/utf-8>")
+ 
+-#在这里配置QT路径 例如 D:/Qt/6.6.2/msvc2019_64 D:/Qt/5.15.2/msvc2019_64 /home/liniyous/Qt/5.15.2/gcc_64
+-SET(QT_SDK_DIR D:/Qt/5.15.2/msvc2019_64 CACHE PATH "QT SDK DIR" FORCE)
+-message("在CMAKE中配置 QT_SDK_DIR 选项指定QT路径; 当前路径: ${QT_SDK_DIR}")
+-SET(CMAKE_INSTALL_PREFIX ${CMAKE_SOURCE_DIR}/Install CACHE PATH "Installation path" FORCE)
+-
+ option(BUILD_ELAPACKETIO "Build ElaPacketIO" OFF)
+ list(APPEND CMAKE_PREFIX_PATH ${QT_SDK_DIR})
+ 
+diff --git a/ElaWidgetTools/CMakeLists.txt b/ElaWidgetTools/CMakeLists.txt
+index 0f61edd..7b075f1 100644
+--- a/ElaWidgetTools/CMakeLists.txt
++++ b/ElaWidgetTools/CMakeLists.txt
+@@ -46,9 +46,9 @@ if (MSVC)
+     set_target_properties(${PROJECT_NAME} PROPERTIES DEBUG_POSTFIX "d")
+ endif ()
+ 
+-set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/${PROJECT_NAME})
+-set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/${PROJECT_NAME})
+-set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/${PROJECT_NAME})
++set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})
++set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})
++set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})
+ target_link_libraries(${PROJECT_NAME} PUBLIC
+     Qt${QT_VERSION_MAJOR}::Widgets
+ )
+@@ -63,13 +63,6 @@ endif ()
+ install(
+     TARGETS ${PROJECT_NAME}
+     EXPORT ${PROJECT_NAME}
+-    ARCHIVE DESTINATION ${PROJECT_NAME}/lib
+-    LIBRARY DESTINATION ${PROJECT_NAME}/lib
+-    RUNTIME DESTINATION ${PROJECT_NAME}/bin
+-)
+-install(TARGETS ${PROJECT_NAME}
+-    LIBRARY DESTINATION ${CMAKE_INSTALL_PREFIX}/ElaWidgetToolsExample
+-    RUNTIME DESTINATION ${CMAKE_INSTALL_PREFIX}/ElaWidgetToolsExample
+ )
+ if (MSVC AND NOT LIB_TYPE STREQUAL "STATIC")
+     install(
+@@ -87,7 +80,7 @@ set(LIB_DIR lib)
+ install(
+     EXPORT ${PROJECT_NAME}
+     FILE ${PROJECT_NAME}Targets.cmake
+-    DESTINATION ${PROJECT_NAME}/lib/cmake
++    DESTINATION lib/cmake
+ )
+ 
+ include(CMakePackageConfigHelpers)
+@@ -102,7 +95,6 @@ configure_package_config_file(
+     ${PROJECT_BINARY_DIR}/${PROJECT_NAME}Config.cmake
+     INSTALL_DESTINATION lib/cmake
+     PATH_VARS INCLUDE_DIRS LIBRARIES LIB_DIR
+-    INSTALL_PREFIX ${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}
+ )
+ 
+ install(
+diff --git a/ElaWidgetToolsExample/CMakeLists.txt b/ElaWidgetToolsExample/CMakeLists.txt
+index 7330ed1..3cd0cc7 100644
+--- a/ElaWidgetToolsExample/CMakeLists.txt
++++ b/ElaWidgetToolsExample/CMakeLists.txt
+@@ -41,9 +41,9 @@ else ()
+     )
+ endif ()
+ 
+-set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/${PROJECT_NAME})
+-set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/${PROJECT_NAME})
+-set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/${PROJECT_NAME})
++set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})
++set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})
++set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})
+ 
+ if (WIN32)
+     target_include_directories(${PROJECT_NAME} PUBLIC
+@@ -93,8 +93,6 @@ endif ()
+ 
+ include(GNUInstallDirs)
+ install(TARGETS ${PROJECT_NAME}
+-    LIBRARY DESTINATION ${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}
+-    RUNTIME DESTINATION ${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}
+ )
+ if (MSVC)
+     install(
diff --git a/pkgs/by-name/el/ela-widget-tools/package.nix b/pkgs/by-name/el/ela-widget-tools/package.nix
new file mode 100644
index 000000000000..8ef1683718e6
--- /dev/null
+++ b/pkgs/by-name/el/ela-widget-tools/package.nix
@@ -0,0 +1,66 @@
+{
+  fetchFromGitHub,
+  lib,
+  stdenv,
+  cmake,
+  qt6,
+  ...
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ela-widget-tools";
+  version = "0-unstable-2025-10-30";
+  src = fetchFromGitHub {
+    owner = "Liniyous";
+    repo = "ElaWidgetTools";
+    rev = "c1eed7c23545e61cc63a34f2cc26737c9d563f78";
+    hash = "sha256-bmByAQKasqJIaX9W8M+cFQppr7ACF07TZAuXb0xgvfU=";
+  };
+
+  patches = [ ./fix-install-path.patch ];
+
+  # Qt CMake private include path is empty, generate one ourselves
+  postPatch =
+    let
+      includeBaseFor = component: [
+        "${qt6.qtbase}/include/${component}/${qt6.qtbase.version}"
+        "${qt6.qtbase}/include/${component}/${qt6.qtbase.version}/${component}"
+      ];
+      includePaths = builtins.concatStringsSep " " (
+        lib.flatten (
+          builtins.map includeBaseFor [
+            "QtCore"
+            "QtGui"
+            "QtWidgets"
+          ]
+        )
+      );
+    in
+    ''
+      substituteInPlace ElaWidgetTools/CMakeLists.txt \
+        --replace-fail \
+          '${"\${Qt\${QT_VERSION_MAJOR}Widgets_PRIVATE_INCLUDE_DIRS}"}' \
+          "${includePaths}"
+    '';
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+  ];
+
+  postInstall = ''
+    cp -r $out/ElaWidgetTools/* $out/
+    rm -rf $out/ElaWidgetTools
+  '';
+
+  meta = {
+    mainProgram = "ElaWidgetToolsExample";
+    maintainers = with lib.maintainers; [ xddxdd ];
+    description = "Fluent-UI For QT-Widget";
+    homepage = "https://github.com/Liniyous/ElaWidgetTools";
+    license = lib.licenses.mit;
+  };
+})
