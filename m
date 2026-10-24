From: "Lythe Marvin L. Lacre" <vcs@4rsxyzt.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] contour: 0.7.0.8982 -> 0.8.0.9335
Date: Sat, 24 Oct 2026 17:24:46 +0000
Message-ID: <578401.patch.01c8b9d14b8f@nixpkgs.nixlore.dev>
In-Reply-To: <578401@nixpkgs.nixlore.dev>
References: <578401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578401/commits/01c8b9d14b8fdd480398f383e8389f92ba69b59e
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/contour-terminal/contour/releases/tag/v0.8.0.9335
---
 pkgs/by-name/co/contour/link-qtquick.patch    | 12 ----
 .../co/contour/macos-deploy-toggle.patch      | 58 -------------------
 pkgs/by-name/co/contour/package.nix           | 19 +++---
 3 files changed, 12 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/by-name/co/contour/link-qtquick.patch
 delete mode 100644 pkgs/by-name/co/contour/macos-deploy-toggle.patch

diff --git a/pkgs/by-name/co/contour/link-qtquick.patch b/pkgs/by-name/co/contour/link-qtquick.patch
deleted file mode 100644
index 8e1d03d5b25d..000000000000
--- a/pkgs/by-name/co/contour/link-qtquick.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/contour/platform/CMakeLists.txt b/src/contour/platform/CMakeLists.txt
-index 11b46c61..12aed902 100644
---- a/src/contour/platform/CMakeLists.txt
-+++ b/src/contour/platform/CMakeLists.txt
-@@ -71,6 +71,7 @@ target_link_libraries(contour_platform PUBLIC
-     Qt6::Core
-     Qt6::DBus
-     Qt6::Gui
-+    Qt6::Quick
-     Qt6::Multimedia
- )
- 
diff --git a/pkgs/by-name/co/contour/macos-deploy-toggle.patch b/pkgs/by-name/co/contour/macos-deploy-toggle.patch
deleted file mode 100644
index 65ca52f25598..000000000000
--- a/pkgs/by-name/co/contour/macos-deploy-toggle.patch
+++ /dev/null
@@ -1,58 +0,0 @@
---- a/src/contour/CMakeLists.txt
-+++ b/src/contour/CMakeLists.txt
-@@ -24,6 +24,8 @@
-     set(CONTOUR_MACOS_APP_BUNDLE ON)
- endif()
- 
-+option(CONTOUR_MACOS_DEPLOY "Run macdeployqt + prune/verify/sign on the macOS app bundle" ON)
-+
- NumberToHex(${PROJECT_VERSION_MAJOR} HEX_MAJOR)
- NumberToHex(${PROJECT_VERSION_MINOR} HEX_MINOR)
- NumberToHex(${PROJECT_VERSION_PATCH} HEX_PATCH)
-@@ -174,7 +176,7 @@
-     add_subdirectory(display)
- endif()
- 
--if(CONTOUR_MACOS_APP_BUNDLE)
-+if(CONTOUR_MACOS_APP_BUNDLE AND CONTOUR_MACOS_DEPLOY)
-     #set(CMAKE_INSTALL_RPATH "@executable_path")
-     set(CMAKE_INSTALL_RPATH "@executable_path/../Frameworks")
-     # vcpkg gives its dylibs an `@rpath/libfoo.dylib` install name, and macdeployqt expands
-@@ -930,7 +932,9 @@
-     # verifies, signs and notarizes the bundle, so without an interpreter there is no way
-     # to produce a distributable artifact at all. Failing at configure time beats failing
-     # halfway through an install.
--    find_package(Python3 COMPONENTS Interpreter REQUIRED)
-+    if(CONTOUR_MACOS_DEPLOY)
-+        find_package(Python3 COMPONENTS Interpreter REQUIRED)
-+    endif()
- endif()
- # }}}
- 
-@@ -975,7 +979,7 @@
-     set(CPACK_WIX_PATCH_FILE "${CMAKE_CURRENT_SOURCE_DIR}/packaging/wix_patch.xml")
-     set(CPACK_WIX_PROPERTY_WIXUI_EXITDIALOGOPTIONALCHECKBOXTEXT "Launch Contour")
- endif()
--if(CONTOUR_MACOS_APP_BUNDLE)
-+if(CONTOUR_MACOS_APP_BUNDLE AND CONTOUR_MACOS_DEPLOY)
-     set(CPACK_PACKAGE_ICON "${CMAKE_CURRENT_SOURCE_DIR}/res/images/contour-logo.icns")
-     set(CPACK_DMG_VOLUME_NAME "Contour")
- 
-@@ -1054,7 +1058,8 @@
-         RUNTIME DESTINATION "${INSTALL_RUNTIME_DIR}" COMPONENT Runtime
-     )
- 
--    include(DeployQt)  # Just to get access to ${MACDEPLOYQT_EXECUTABLE}
-+    if(CONTOUR_MACOS_DEPLOY)
-+    include(DeployQt)
-     get_filename_component(_macdeployqt_path "${MACDEPLOYQT_EXECUTABLE}" PATH)
-     message(STATUS "macdeployqt location: ${MACDEPLOYQT_EXECUTABLE}")
- 
-@@ -1130,6 +1135,7 @@
-             COMMAND_ERROR_IS_FATAL ANY
-         )
-     ")
-+    endif()
- else()
-     # Any other Unix -- and, since the branch above now takes only bundle builds, a GUI-less macOS
-     # build too. That one produces a plain command-line binary, so it installs like any other Unix
diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
index 2656846bbfea..3fdab5031248 100644
--- a/pkgs/by-name/co/contour/package.nix
+++ b/pkgs/by-name/co/contour/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   llvmPackages,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   pkg-config,
   boxed-cpp,
@@ -29,15 +30,24 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "contour";
-  version = "0.7.0.8982";
+  version = "0.8.0.9335";
 
   src = fetchFromGitHub {
     owner = "contour-terminal";
     repo = "contour";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sY3qNaYsoYY6Ox5W7F2WHFHId89WbeGJ4fWs2PFQmNk=";
+    hash = "sha256-WIBAIzHskEoxijHIIGm+NQ0jfvbnwyES1tiTfnetTxs=";
   };
 
+  patches = [
+    # fix undefined references to YAMLConfigReader::loadFromEntry<Enum> at link time when gcc inlines them
+    (fetchpatch2 {
+      name = "config-define-config-enum-reader-in-header.patch";
+      url = "https://github.com/contour-terminal/contour/commit/e63db64edeb8f922bbf50d03c5ea7556407b80ac.patch";
+      hash = "sha256-fZVHUnb9azQRoQKyZ4HumSPMlSdIkw3zB8X6lVpe3EQ=";
+    })
+  ];
+
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
     NIX_LDFLAGS = "-L${lib.getLib llvmPackages.libcxx}/lib";
   };
@@ -50,11 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCONTOUR_MACOS_DEPLOY=OFF"
   ];
 
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    ./link-qtquick.patch
-    ./macos-deploy-toggle.patch
-  ];
-
   outputs = [
     "out"
     "terminfo"
