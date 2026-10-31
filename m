From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] keepassxc: fix pcsc for darwin
Date: Sat, 31 Oct 2026 03:21:27 +0000
Message-ID: <581250.patch.0d2a056a924c@nixpkgs.nixlore.dev>
In-Reply-To: <581250@nixpkgs.nixlore.dev>
References: <581250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581250/commits/0d2a056a924c978436770611ee6c56f1d6d58402
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f3adda4ccb3dbbac687a8572fa7b58caafa230e)
---
 .../keepassxc/darwin-remove-macdeployqt.patch | 37 +++++++++++++++++++
 pkgs/by-name/ke/keepassxc/darwin.patch        | 37 -------------------
 pkgs/by-name/ke/keepassxc/package.nix         | 14 +++++--
 3 files changed, 47 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/ke/keepassxc/darwin-remove-macdeployqt.patch
 delete mode 100644 pkgs/by-name/ke/keepassxc/darwin.patch

diff --git a/pkgs/by-name/ke/keepassxc/darwin-remove-macdeployqt.patch b/pkgs/by-name/ke/keepassxc/darwin-remove-macdeployqt.patch
new file mode 100644
index 000000000000..1ec7db586363
--- /dev/null
+++ b/pkgs/by-name/ke/keepassxc/darwin-remove-macdeployqt.patch
@@ -0,0 +1,37 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 74b1a7ff..0a713a32 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -307,6 +307,7 @@ if(MINGW)
+     set(PLUGIN_INSTALL_DIR ".")
+     set(DATA_INSTALL_DIR "share")
+ elseif(APPLE AND WITH_APP_BUNDLE)
++    set(CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}/Applications")
+     set(BUNDLE_INSTALL_DIR "${PROGNAME}.app/Contents")
+     set(CMAKE_INSTALL_MANDIR "${BUNDLE_INSTALL_DIR}/Resources/man")
+     set(CLI_INSTALL_DIR "${BUNDLE_INSTALL_DIR}/MacOS")
+@@ -470,11 +470,6 @@ set(CMAKE_AUTORCC ON)
+ 
+ if(APPLE)
+     set(CMAKE_MACOSX_RPATH TRUE)
+-    find_program(MACDEPLOYQT_EXE macdeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
+-    if(NOT MACDEPLOYQT_EXE)
+-        message(FATAL_ERROR "macdeployqt is required to build on macOS")
+-    endif()
+-    message(STATUS "Using macdeployqt: ${MACDEPLOYQT_EXE}")
+     set(MACDEPLOYQT_EXTRA_BINARIES "")
+ elseif(WIN32)
+     find_program(WINDEPLOYQT_EXE windeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
+diff --git a/src/post_install/CMakeLists.txt b/src/post_install/CMakeLists.txt
+index 359c891f..a6a061a3 100644
+--- a/src/post_install/CMakeLists.txt
++++ b/src/post_install/CMakeLists.txt
+@@ -1,7 +1,7 @@
+ # The install commands in this subdirectory will be executed after all the install commands in the
+ # current scope are ran. It is required for correct functtioning of macdeployqt.
+ 
+-if(APPLE AND WITH_APP_BUNDLE)
++if(FALSE)
+     # Run macdeloyqt on the main app and any extra binaries and plugins as specified by the
+     # _MACDEPLOYQT_EXTRA_BINARIES global property.
+     # All install(TARGETS) calls should have already been called.
diff --git a/pkgs/by-name/ke/keepassxc/darwin.patch b/pkgs/by-name/ke/keepassxc/darwin.patch
deleted file mode 100644
index 1ec7db586363..000000000000
--- a/pkgs/by-name/ke/keepassxc/darwin.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 74b1a7ff..0a713a32 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -307,6 +307,7 @@ if(MINGW)
-     set(PLUGIN_INSTALL_DIR ".")
-     set(DATA_INSTALL_DIR "share")
- elseif(APPLE AND WITH_APP_BUNDLE)
-+    set(CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}/Applications")
-     set(BUNDLE_INSTALL_DIR "${PROGNAME}.app/Contents")
-     set(CMAKE_INSTALL_MANDIR "${BUNDLE_INSTALL_DIR}/Resources/man")
-     set(CLI_INSTALL_DIR "${BUNDLE_INSTALL_DIR}/MacOS")
-@@ -470,11 +470,6 @@ set(CMAKE_AUTORCC ON)
- 
- if(APPLE)
-     set(CMAKE_MACOSX_RPATH TRUE)
--    find_program(MACDEPLOYQT_EXE macdeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
--    if(NOT MACDEPLOYQT_EXE)
--        message(FATAL_ERROR "macdeployqt is required to build on macOS")
--    endif()
--    message(STATUS "Using macdeployqt: ${MACDEPLOYQT_EXE}")
-     set(MACDEPLOYQT_EXTRA_BINARIES "")
- elseif(WIN32)
-     find_program(WINDEPLOYQT_EXE windeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
-diff --git a/src/post_install/CMakeLists.txt b/src/post_install/CMakeLists.txt
-index 359c891f..a6a061a3 100644
---- a/src/post_install/CMakeLists.txt
-+++ b/src/post_install/CMakeLists.txt
-@@ -1,7 +1,7 @@
- # The install commands in this subdirectory will be executed after all the install commands in the
- # current scope are ran. It is required for correct functtioning of macdeployqt.
- 
--if(APPLE AND WITH_APP_BUNDLE)
-+if(FALSE)
-     # Run macdeloyqt on the main app and any extra binaries and plugins as specified by the
-     # _MACDEPLOYQT_EXTRA_BINARIES global property.
-     # All install(TARGETS) calls should have already been called.
diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index 8d82df3b9edb..f4849334326b 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -30,7 +30,7 @@
   withKeePassNetworking ? true,
   withKeePassSSHAgent ? true,
   withKeePassX11 ? true,
-  withKeePassYubiKey ? stdenv.hostPlatform.isLinux,
+  withKeePassYubiKey ? true,
 
   nixosTests,
 }:
@@ -61,9 +61,15 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     };
 
-  patches = [
-    ./darwin.patch
-  ];
+  patches = [ ./darwin-remove-macdeployqt.patch ];
+
+  # Upstream develops against a build of PCSC from Xcode.
+  # The types are incompatible with nixpkgs pcsclite.
+  # https://github.com/NixOS/nixpkgs/issues/520227
+  postPatch = ''
+    substituteInPlace src/keys/drivers/YubiKeyInterfacePCSC.cpp \
+      --replace-fail "typedef uint32_t RETVAL;" "typedef int32_t RETVAL;"
+  '';
 
   cmakeFlags = [
     (lib.cmakeFeature "KEEPASSXC_BUILD_TYPE" "Release")
