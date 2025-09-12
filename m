From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dart.objectbox_flutter_libs: move to bluebubbles
Date: Fri, 12 Sep 2025 08:11:32 +0000
Message-ID: <442299.patch.e1e864788c88@nixpkgs.nixlore.dev>
In-Reply-To: <442299@nixpkgs.nixlore.dev>
References: <442299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442299/commits/e1e864788c8818fb81aa8443f4aea417bd2ada12
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/bl/bluebubbles/CMakeLists.patch  | 46 ++++++++++++++++
 .../bl/bluebubbles/objectbox_flutter_libs.nix | 52 +++++++++++++++++++
 pkgs/by-name/bl/bluebubbles/package.nix       |  3 ++
 .../dart/package-source-builders/default.nix  |  1 -
 .../objectbox_flutter_libs/CMakeLists.patch   | 46 ----------------
 .../objectbox_flutter_libs/default.nix        | 52 -------------------
 6 files changed, 101 insertions(+), 99 deletions(-)
 create mode 100644 pkgs/by-name/bl/bluebubbles/CMakeLists.patch
 create mode 100644 pkgs/by-name/bl/bluebubbles/objectbox_flutter_libs.nix
 delete mode 100644 pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/CMakeLists.patch
 delete mode 100644 pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix

diff --git a/pkgs/by-name/bl/bluebubbles/CMakeLists.patch b/pkgs/by-name/bl/bluebubbles/CMakeLists.patch
new file mode 100644
index 000000000000..386a8aa4cfa3
--- /dev/null
+++ b/pkgs/by-name/bl/bluebubbles/CMakeLists.patch
@@ -0,0 +1,46 @@
+--- old/linux/CMakeLists.txt
++++ new/linux/CMakeLists.txt
+@@ -41,35 +41,6 @@
+ target_link_libraries(${PLUGIN_NAME} PRIVATE flutter)
+ target_link_libraries(${PLUGIN_NAME} PRIVATE PkgConfig::GTK)
+
+-# ----------------------------------------------------------------------
+-# Download and add objectbox-c prebuilt library.
+-
+-set(OBJECTBOX_VERSION 4.0.2)
+-
+-set(OBJECTBOX_ARCH ${CMAKE_SYSTEM_PROCESSOR})
+-if (${OBJECTBOX_ARCH} MATCHES "x86_64")
+-    set(OBJECTBOX_ARCH x64)
+-elseif (${OBJECTBOX_ARCH} MATCHES "^arm64" OR ${OBJECTBOX_ARCH} MATCHES "^armv8")
+-    set(OBJECTBOX_ARCH aarch64)
+-elseif (${OBJECTBOX_ARCH} MATCHES "^armv7")
+-    set(OBJECTBOX_ARCH armv7hf)
+-elseif (${OBJECTBOX_ARCH} MATCHES "^arm")
+-    set(OBJECTBOX_ARCH armv6hf)
+-endif ()
+-
+-include(FetchContent)
+-FetchContent_Declare(
+-    objectbox-download
+-    URL https://github.com/objectbox/objectbox-c/releases/download/v${OBJECTBOX_VERSION}/objectbox-linux-${OBJECTBOX_ARCH}.tar.gz
+-)
+-
+-FetchContent_GetProperties(objectbox-download)
+-if(NOT objectbox-download_POPULATED)
+-  FetchContent_Populate(objectbox-download)
+-endif()
+-
+-# ----------------------------------------------------------------------
+-
+ # List of absolute paths to libraries that should be bundled with the plugin.
+ # This list could contain prebuilt libraries, or libraries created by an
+ # external build triggered from this build file.
+@@ -77,6 +48,6 @@
+ # Note: do not link the ObjectBox C library; the Dart library looks for it in a lib subfolder
+ # where flutter build puts it when added below.
+ set(objectbox_flutter_libs_bundled_libraries
+-    "${objectbox-download_SOURCE_DIR}/lib/${CMAKE_SHARED_LIBRARY_PREFIX}objectbox${CMAKE_SHARED_LIBRARY_SUFFIX}"
++    "@OBJECTBOX_SHARED_LIBRARY@"
+     PARENT_SCOPE
+ )
diff --git a/pkgs/by-name/bl/bluebubbles/objectbox_flutter_libs.nix b/pkgs/by-name/bl/bluebubbles/objectbox_flutter_libs.nix
new file mode 100644
index 000000000000..3a09565f824c
--- /dev/null
+++ b/pkgs/by-name/bl/bluebubbles/objectbox_flutter_libs.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  replaceVars,
+}:
+
+{ version, src, ... }:
+
+let
+  selectSystem =
+    attrs:
+    attrs.${stdenv.hostPlatform.system}
+      or (throw "objectbox_flutter_libs: ${stdenv.hostPlatform.system} is not supported");
+
+  arch = selectSystem {
+    x86_64-linux = "x64";
+    aarch64-linux = "aarch64";
+  };
+
+  objectbox-c = fetchzip {
+    name = "objectbox-linux-4.0.2";
+    url = "https://github.com/objectbox/objectbox-c/releases/download/v4.0.2/objectbox-linux-${arch}.tar.gz";
+    hash = selectSystem {
+      x86_64-linux = "sha256-v51/m+v/FjryZuJphVb35jKgQk6DtEu+uHEzUzmeKMo=";
+      aarch64-linux = "sha256-trpF71hpJA6+DFQ3cTKOyyjtLKf8aFHf6JWb6Jxm4eo=";
+    };
+    stripRoot = false;
+    meta.license = lib.licenses.unfree; # the release tarball has a proprietary shared library
+  };
+in
+stdenv.mkDerivation {
+  pname = "objectbox_flutter_libs";
+  inherit version src;
+  inherit (src) passthru;
+
+  patches = [
+    (replaceVars ./CMakeLists.patch {
+      OBJECTBOX_SHARED_LIBRARY = "${objectbox-c}/lib/libobjectbox.so";
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r . $out
+
+    runHook postInstall
+  '';
+
+  meta.sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+}
diff --git a/pkgs/by-name/bl/bluebubbles/package.nix b/pkgs/by-name/bl/bluebubbles/package.nix
index 4e2f45c4f595..4f7d48334438 100644
--- a/pkgs/by-name/bl/bluebubbles/package.nix
+++ b/pkgs/by-name/bl/bluebubbles/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   flutter329,
   fetchFromGitHub,
   autoPatchelfHook,
@@ -23,6 +24,8 @@ flutter329.buildFlutterApplication rec {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
+  customSourceBuilders.objectbox_flutter_libs = callPackage ./objectbox_flutter_libs.nix { };
+
   gitHashes = {
     desktop_webview_auth = "sha256-n3lvYFUzm/1sCwQBJ3Ovup4Mq7lqGJ17ktk3TJrHhKE=";
     disable_battery_optimization = "sha256-IsfclmbdLvju+0VWElFz9brdVntRESFB+PF8UPJBL2E=";
diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index c19832506b78..fffb9cec9d55 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -10,7 +10,6 @@
   matrix = callPackage ./matrix { };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
   olm = callPackage ./olm { };
-  objectbox_flutter_libs = callPackage ./objectbox_flutter_libs { };
   pdfrx = callPackage ./pdfrx { };
   printing = callPackage ./printing { };
   rhttp = callPackage ./rhttp { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/CMakeLists.patch b/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/CMakeLists.patch
deleted file mode 100644
index 386a8aa4cfa3..000000000000
--- a/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/CMakeLists.patch
+++ /dev/null
@@ -1,46 +0,0 @@
---- old/linux/CMakeLists.txt
-+++ new/linux/CMakeLists.txt
-@@ -41,35 +41,6 @@
- target_link_libraries(${PLUGIN_NAME} PRIVATE flutter)
- target_link_libraries(${PLUGIN_NAME} PRIVATE PkgConfig::GTK)
-
--# ----------------------------------------------------------------------
--# Download and add objectbox-c prebuilt library.
--
--set(OBJECTBOX_VERSION 4.0.2)
--
--set(OBJECTBOX_ARCH ${CMAKE_SYSTEM_PROCESSOR})
--if (${OBJECTBOX_ARCH} MATCHES "x86_64")
--    set(OBJECTBOX_ARCH x64)
--elseif (${OBJECTBOX_ARCH} MATCHES "^arm64" OR ${OBJECTBOX_ARCH} MATCHES "^armv8")
--    set(OBJECTBOX_ARCH aarch64)
--elseif (${OBJECTBOX_ARCH} MATCHES "^armv7")
--    set(OBJECTBOX_ARCH armv7hf)
--elseif (${OBJECTBOX_ARCH} MATCHES "^arm")
--    set(OBJECTBOX_ARCH armv6hf)
--endif ()
--
--include(FetchContent)
--FetchContent_Declare(
--    objectbox-download
--    URL https://github.com/objectbox/objectbox-c/releases/download/v${OBJECTBOX_VERSION}/objectbox-linux-${OBJECTBOX_ARCH}.tar.gz
--)
--
--FetchContent_GetProperties(objectbox-download)
--if(NOT objectbox-download_POPULATED)
--  FetchContent_Populate(objectbox-download)
--endif()
--
--# ----------------------------------------------------------------------
--
- # List of absolute paths to libraries that should be bundled with the plugin.
- # This list could contain prebuilt libraries, or libraries created by an
- # external build triggered from this build file.
-@@ -77,6 +48,6 @@
- # Note: do not link the ObjectBox C library; the Dart library looks for it in a lib subfolder
- # where flutter build puts it when added below.
- set(objectbox_flutter_libs_bundled_libraries
--    "${objectbox-download_SOURCE_DIR}/lib/${CMAKE_SHARED_LIBRARY_PREFIX}objectbox${CMAKE_SHARED_LIBRARY_SUFFIX}"
-+    "@OBJECTBOX_SHARED_LIBRARY@"
-     PARENT_SCOPE
- )
diff --git a/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix b/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix
deleted file mode 100644
index 3a09565f824c..000000000000
--- a/pkgs/development/compilers/dart/package-source-builders/objectbox_flutter_libs/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  replaceVars,
-}:
-
-{ version, src, ... }:
-
-let
-  selectSystem =
-    attrs:
-    attrs.${stdenv.hostPlatform.system}
-      or (throw "objectbox_flutter_libs: ${stdenv.hostPlatform.system} is not supported");
-
-  arch = selectSystem {
-    x86_64-linux = "x64";
-    aarch64-linux = "aarch64";
-  };
-
-  objectbox-c = fetchzip {
-    name = "objectbox-linux-4.0.2";
-    url = "https://github.com/objectbox/objectbox-c/releases/download/v4.0.2/objectbox-linux-${arch}.tar.gz";
-    hash = selectSystem {
-      x86_64-linux = "sha256-v51/m+v/FjryZuJphVb35jKgQk6DtEu+uHEzUzmeKMo=";
-      aarch64-linux = "sha256-trpF71hpJA6+DFQ3cTKOyyjtLKf8aFHf6JWb6Jxm4eo=";
-    };
-    stripRoot = false;
-    meta.license = lib.licenses.unfree; # the release tarball has a proprietary shared library
-  };
-in
-stdenv.mkDerivation {
-  pname = "objectbox_flutter_libs";
-  inherit version src;
-  inherit (src) passthru;
-
-  patches = [
-    (replaceVars ./CMakeLists.patch {
-      OBJECTBOX_SHARED_LIBRARY = "${objectbox-c}/lib/libobjectbox.so";
-    })
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    cp -r . $out
-
-    runHook postInstall
-  '';
-
-  meta.sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-}
