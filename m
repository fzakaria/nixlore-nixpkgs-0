From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ela-widget-tools, kikoplay: fix darwin build
Date: Thu, 10 Dec 2026 07:16:33 +0000
Message-ID: <600195.patch.c1454068cfc9@nixpkgs.nixlore.dev>
In-Reply-To: <600195@nixpkgs.nixlore.dev>
References: <600195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600195/commits/c1454068cfc9bfd0ee1fd234229abf06ad12d9db
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix kikoplay darwin build, and fix ela-widget-tools darwin build as dep.

changes:

ela-widget-tools:
- add missing BUNDLE DESTINATION for darwin
- disable ELF related flags for darwin

kikoplay:
- add Qt6 include path for darwin
- disable qtwayland on darwin
- use pkgconfig to find libs on darwin

Successfully built with sandbox and
tested basic functionality of kikoplay binary
on darwin-arm64.

llms only used in problem investigation.
---
 .../el/ela-widget-tools/fix-install-path.patch | 18 ++++++++++++++----
 pkgs/by-name/el/ela-widget-tools/package.nix   | 18 ++++++++++++++----
 pkgs/by-name/ki/kikoplay/fix-mac-build.patch   | 14 ++++++++++++++
 pkgs/by-name/ki/kikoplay/package.nix           |  9 +++++----
 4 files changed, 47 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/ki/kikoplay/fix-mac-build.patch

diff --git a/pkgs/by-name/el/ela-widget-tools/fix-install-path.patch b/pkgs/by-name/el/ela-widget-tools/fix-install-path.patch
index 3eb047701120..ddc552ad52b9 100644
--- a/pkgs/by-name/el/ela-widget-tools/fix-install-path.patch
+++ b/pkgs/by-name/el/ela-widget-tools/fix-install-path.patch
@@ -1,5 +1,5 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index d04794e..b686747 100644
+index 8b4ca27..0392317 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
 @@ -10,11 +10,6 @@ set(CMAKE_CXX_STANDARD 17)
@@ -14,8 +14,17 @@ index d04794e..b686747 100644
  option(BUILD_ELAPACKETIO "Build ElaPacketIO" OFF)
  list(APPEND CMAKE_PREFIX_PATH ${QT_SDK_DIR})
  
+@@ -31,7 +26,7 @@ if (${QT_VERSION} VERSION_GREATER_EQUAL 6.5.3 AND ${QT_VERSION} VERSION_LESS_EQU
+     message("The QT version you are currently using is not recommended! It may cause exceptions or crashes during operation. The recommended QT versions are QT5.15.2, QT6.6.2, and QT6.6.3! Please be advised")
+ endif ()
+ 
+-if (NOT WIN32)
++if (UNIX AND NOT APPLE)
+     add_link_options(-Wl,--disable-new-dtags)
+     set(CMAKE_SKIP_INSTALL_RPATH FALSE)
+     set(CMAKE_INSTALL_RPATH "${QT_SDK_DIR}/lib:${CMAKE_INSTALL_PREFIX}/ElaWidgetTools/lib")
 diff --git a/ElaWidgetTools/CMakeLists.txt b/ElaWidgetTools/CMakeLists.txt
-index 0f61edd..7b075f1 100644
+index 80446db..adec346 100644
 --- a/ElaWidgetTools/CMakeLists.txt
 +++ b/ElaWidgetTools/CMakeLists.txt
 @@ -46,9 +46,9 @@ if (MSVC)
@@ -63,7 +72,7 @@ index 0f61edd..7b075f1 100644
  
  install(
 diff --git a/ElaWidgetToolsExample/CMakeLists.txt b/ElaWidgetToolsExample/CMakeLists.txt
-index 7330ed1..3cd0cc7 100644
+index 7330ed1..4d96e78 100644
 --- a/ElaWidgetToolsExample/CMakeLists.txt
 +++ b/ElaWidgetToolsExample/CMakeLists.txt
 @@ -41,9 +41,9 @@ else ()
@@ -79,12 +88,13 @@ index 7330ed1..3cd0cc7 100644
  
  if (WIN32)
      target_include_directories(${PROJECT_NAME} PUBLIC
-@@ -93,8 +93,6 @@ endif ()
+@@ -93,8 +93,7 @@ endif ()
  
  include(GNUInstallDirs)
  install(TARGETS ${PROJECT_NAME}
 -    LIBRARY DESTINATION ${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}
 -    RUNTIME DESTINATION ${CMAKE_INSTALL_PREFIX}/${PROJECT_NAME}
++    BUNDLE DESTINATION ${CMAKE_INSTALL_BINDIR}
  )
  if (MSVC)
      install(
diff --git a/pkgs/by-name/el/ela-widget-tools/package.nix b/pkgs/by-name/el/ela-widget-tools/package.nix
index 8ef1683718e6..ea94e3ccdbde 100644
--- a/pkgs/by-name/el/ela-widget-tools/package.nix
+++ b/pkgs/by-name/el/ela-widget-tools/package.nix
@@ -21,10 +21,20 @@ stdenv.mkDerivation (finalAttrs: {
   # Qt CMake private include path is empty, generate one ourselves
   postPatch =
     let
-      includeBaseFor = component: [
-        "${qt6.qtbase}/include/${component}/${qt6.qtbase.version}"
-        "${qt6.qtbase}/include/${component}/${qt6.qtbase.version}/${component}"
-      ];
+      includeBaseFor =
+        component:
+        (
+          if stdenv.hostPlatform.isLinux then
+            [
+              "${qt6.qtbase}/include/${component}/${qt6.qtbase.version}"
+              "${qt6.qtbase}/include/${component}/${qt6.qtbase.version}/${component}"
+            ]
+          else
+            [
+              "${qt6.qtbase}/lib/${component}.framework/Versions/A/Headers/${qt6.qtbase.version}/"
+              "${qt6.qtbase}/lib/${component}.framework/Versions/A/Headers/${qt6.qtbase.version}/${component}"
+            ]
+        );
       includePaths = builtins.concatStringsSep " " (
         lib.flatten (
           builtins.map includeBaseFor [
diff --git a/pkgs/by-name/ki/kikoplay/fix-mac-build.patch b/pkgs/by-name/ki/kikoplay/fix-mac-build.patch
new file mode 100644
index 000000000000..b159cca1b313
--- /dev/null
+++ b/pkgs/by-name/ki/kikoplay/fix-mac-build.patch
@@ -0,0 +1,14 @@
+diff --git a/KikoPlay.pro b/KikoPlay.pro
+index e3f57f5..9e0508e 100644
+--- a/KikoPlay.pro
++++ b/KikoPlay.pro
+@@ -726,6 +726,8 @@ win32 {
+ 
+ # UNIX related settings
+ macx {
++    CONFIG += link_pkgconfig
++    PKGCONFIG += lua libonnxruntime
++
+     LIBS += -L/usr/lib -L/usr/local/lib -L/opt/local/lib -L$$PWD/lib/mac
+-    LIBS += -llua5.3
+ }
diff --git a/pkgs/by-name/ki/kikoplay/package.nix b/pkgs/by-name/ki/kikoplay/package.nix
index 632f90a4910c..6a67899a381f 100644
--- a/pkgs/by-name/ki/kikoplay/package.nix
+++ b/pkgs/by-name/ki/kikoplay/package.nix
@@ -39,13 +39,16 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtbase
     qt6.qtdeclarative
     qt6.qtpositioning
-    qt6.qtwayland
     qt6.qtwebengine
     qt6.qtwebsockets
     qtwebapp
-  ];
+  ]
+  ++ (lib.optionals stdenv.hostPlatform.isLinux [
+    qt6.qtwayland
+  ]);
 
   patches = [
+    ./fix-mac-build.patch
     ./change-install-path.patch
     ./fix-mpv-dup-initialization.patch
   ];
@@ -106,7 +109,5 @@ stdenv.mkDerivation (finalAttrs: {
     description = "More than a Full-Featured Danmu Player";
     homepage = "https://kikoplay.fun";
     license = lib.licenses.gpl3Only;
-    # See https://github.com/NixOS/nixpkgs/pull/354929
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
