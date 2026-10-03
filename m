From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] contour: 0.6.3.8249 -> 0.7.0.8982
Date: Sat, 03 Oct 2026 09:09:05 +0000
Message-ID: <569719.patch.df04d1e14861@nixpkgs.nixlore.dev>
In-Reply-To: <569719@nixpkgs.nixlore.dev>
References: <569719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569719/commits/df04d1e14861428d42a1a4859491ca6ebfec00ee
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (deepseek-v4.1-flash)
---
 .../co/contour/dont-fix-app-bundle.diff       | 21 -------
 pkgs/by-name/co/contour/link-qtquick.patch    | 12 ++++
 .../co/contour/macos-deploy-toggle.patch      | 58 +++++++++++++++++++
 pkgs/by-name/co/contour/package.nix           | 28 ++++++---
 .../remove-deep-flag-from-codesign.diff       | 16 -----
 5 files changed, 91 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/co/contour/dont-fix-app-bundle.diff
 create mode 100644 pkgs/by-name/co/contour/link-qtquick.patch
 create mode 100644 pkgs/by-name/co/contour/macos-deploy-toggle.patch
 delete mode 100644 pkgs/by-name/co/contour/remove-deep-flag-from-codesign.diff

diff --git a/pkgs/by-name/co/contour/dont-fix-app-bundle.diff b/pkgs/by-name/co/contour/dont-fix-app-bundle.diff
deleted file mode 100644
index e5f8bb44c50c..000000000000
--- a/pkgs/by-name/co/contour/dont-fix-app-bundle.diff
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/src/contour/CMakeLists.txt b/src/contour/CMakeLists.txt
-index 92afdf31..19416460 100644
---- a/src/contour/CMakeLists.txt
-+++ b/src/contour/CMakeLists.txt
-@@ -496,11 +496,11 @@ elseif(APPLE)
-         endforeach()
- 
-         include(BundleUtilities)
--        fixup_bundle(
--            \"${BUNDLE_APP}\"
--            \"\${PLUGIN_PATHS}\"
--            \"${LIBS_SEARCH_DIRS}\"
--        )
-+        # fixup_bundle(
-+        #     \"${BUNDLE_APP}\"
-+        #     \"\${PLUGIN_PATHS}\"
-+        #     \"${LIBS_SEARCH_DIRS}\"
-+        # )
- 
-         # Post-fix libqcocoa.dylib platform plugin's rpath,
-         # The already provided rpath (@loader_path/../../../../lib) does not work
diff --git a/pkgs/by-name/co/contour/link-qtquick.patch b/pkgs/by-name/co/contour/link-qtquick.patch
new file mode 100644
index 000000000000..8e1d03d5b25d
--- /dev/null
+++ b/pkgs/by-name/co/contour/link-qtquick.patch
@@ -0,0 +1,12 @@
+diff --git a/src/contour/platform/CMakeLists.txt b/src/contour/platform/CMakeLists.txt
+index 11b46c61..12aed902 100644
+--- a/src/contour/platform/CMakeLists.txt
++++ b/src/contour/platform/CMakeLists.txt
+@@ -71,6 +71,7 @@ target_link_libraries(contour_platform PUBLIC
+     Qt6::Core
+     Qt6::DBus
+     Qt6::Gui
++    Qt6::Quick
+     Qt6::Multimedia
+ )
+ 
diff --git a/pkgs/by-name/co/contour/macos-deploy-toggle.patch b/pkgs/by-name/co/contour/macos-deploy-toggle.patch
new file mode 100644
index 000000000000..65ca52f25598
--- /dev/null
+++ b/pkgs/by-name/co/contour/macos-deploy-toggle.patch
@@ -0,0 +1,58 @@
+--- a/src/contour/CMakeLists.txt
++++ b/src/contour/CMakeLists.txt
+@@ -24,6 +24,8 @@
+     set(CONTOUR_MACOS_APP_BUNDLE ON)
+ endif()
+ 
++option(CONTOUR_MACOS_DEPLOY "Run macdeployqt + prune/verify/sign on the macOS app bundle" ON)
++
+ NumberToHex(${PROJECT_VERSION_MAJOR} HEX_MAJOR)
+ NumberToHex(${PROJECT_VERSION_MINOR} HEX_MINOR)
+ NumberToHex(${PROJECT_VERSION_PATCH} HEX_PATCH)
+@@ -174,7 +176,7 @@
+     add_subdirectory(display)
+ endif()
+ 
+-if(CONTOUR_MACOS_APP_BUNDLE)
++if(CONTOUR_MACOS_APP_BUNDLE AND CONTOUR_MACOS_DEPLOY)
+     #set(CMAKE_INSTALL_RPATH "@executable_path")
+     set(CMAKE_INSTALL_RPATH "@executable_path/../Frameworks")
+     # vcpkg gives its dylibs an `@rpath/libfoo.dylib` install name, and macdeployqt expands
+@@ -930,7 +932,9 @@
+     # verifies, signs and notarizes the bundle, so without an interpreter there is no way
+     # to produce a distributable artifact at all. Failing at configure time beats failing
+     # halfway through an install.
+-    find_package(Python3 COMPONENTS Interpreter REQUIRED)
++    if(CONTOUR_MACOS_DEPLOY)
++        find_package(Python3 COMPONENTS Interpreter REQUIRED)
++    endif()
+ endif()
+ # }}}
+ 
+@@ -975,7 +979,7 @@
+     set(CPACK_WIX_PATCH_FILE "${CMAKE_CURRENT_SOURCE_DIR}/packaging/wix_patch.xml")
+     set(CPACK_WIX_PROPERTY_WIXUI_EXITDIALOGOPTIONALCHECKBOXTEXT "Launch Contour")
+ endif()
+-if(CONTOUR_MACOS_APP_BUNDLE)
++if(CONTOUR_MACOS_APP_BUNDLE AND CONTOUR_MACOS_DEPLOY)
+     set(CPACK_PACKAGE_ICON "${CMAKE_CURRENT_SOURCE_DIR}/res/images/contour-logo.icns")
+     set(CPACK_DMG_VOLUME_NAME "Contour")
+ 
+@@ -1054,7 +1058,8 @@
+         RUNTIME DESTINATION "${INSTALL_RUNTIME_DIR}" COMPONENT Runtime
+     )
+ 
+-    include(DeployQt)  # Just to get access to ${MACDEPLOYQT_EXECUTABLE}
++    if(CONTOUR_MACOS_DEPLOY)
++    include(DeployQt)
+     get_filename_component(_macdeployqt_path "${MACDEPLOYQT_EXECUTABLE}" PATH)
+     message(STATUS "macdeployqt location: ${MACDEPLOYQT_EXECUTABLE}")
+ 
+@@ -1130,6 +1135,7 @@
+             COMMAND_ERROR_IS_FATAL ANY
+         )
+     ")
++    endif()
+ else()
+     # Any other Unix -- and, since the branch above now takes only bundle builds, a GUI-less macOS
+     # build too. That one produces a plain command-line binary, so it installs like any other Unix
diff --git a/pkgs/by-name/co/contour/package.nix b/pkgs/by-name/co/contour/package.nix
index 2bd48c0e14b6..2656846bbfea 100644
--- a/pkgs/by-name/co/contour/package.nix
+++ b/pkgs/by-name/co/contour/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  llvmPackages,
   fetchFromGitHub,
   cmake,
   pkg-config,
@@ -28,22 +29,31 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "contour";
-  version = "0.6.3.8249";
+  version = "0.7.0.8982";
 
   src = fetchFromGitHub {
     owner = "contour-terminal";
     repo = "contour";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+rr1bn4O5v9rXyoIx+ejL+qe5Kf2bFpgWA3DkWRcDYk=";
+    hash = "sha256-sY3qNaYsoYY6Ox5W7F2WHFHId89WbeGJ4fWs2PFQmNk=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isDarwin [
-    ./dont-fix-app-bundle.diff
-    ./remove-deep-flag-from-codesign.diff
-  ];
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_LDFLAGS = "-L${lib.getLib llvmPackages.libcxx}/lib";
+  };
 
   # Dependencies are already managed by nix
-  cmakeFlags = [ "-DCONTOUR_USE_CPM=OFF" ];
+  cmakeFlags = [
+    "-DCONTOUR_USE_CPM=OFF"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "-DCONTOUR_MACOS_DEPLOY=OFF"
+  ];
+
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    ./link-qtquick.patch
+    ./macos-deploy-toggle.patch
+  ];
 
   outputs = [
     "out"
@@ -99,6 +109,10 @@ stdenv.mkDerivation (finalAttrs: {
     echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
   '';
 
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    /usr/bin/codesign --force --sign - $out/Applications/contour.app
+  '';
+
   passthru.tests.test = nixosTests.terminal-emulators.contour;
 
   meta = {
diff --git a/pkgs/by-name/co/contour/remove-deep-flag-from-codesign.diff b/pkgs/by-name/co/contour/remove-deep-flag-from-codesign.diff
deleted file mode 100644
index c4166b41d963..000000000000
--- a/pkgs/by-name/co/contour/remove-deep-flag-from-codesign.diff
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/remove-deep-flag-from-codesign.diff b/remove-deep-flag-from-codesign.diff
-new file mode 100644
-index 0000000000..e69de29bb2
-diff --git a/src/contour/CMakeLists.txt b/src/contour/CMakeLists.txt
-index 3c7ac83720..55e6830bfc 100644
---- a/src/contour/CMakeLists.txt
-+++ b/src/contour/CMakeLists.txt
-@@ -510,7 +510,7 @@
-         # Ensure code signature
-         execute_process(
-             WORKING_DIRECTORY \"${CMAKE_CURRENT_BINARY_DIR}\"
--            COMMAND codesign --force --deep --sign \"${CODE_SIGN_CERTIFICATE_ID}\" \"${BUNDLE_APP}\"
-+            COMMAND codesign --force --sign \"${CODE_SIGN_CERTIFICATE_ID}\" \"${BUNDLE_APP}/Contents/MacOS/contour\"
-         )
-     ")
- else()
