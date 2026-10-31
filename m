From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] keepassxc: 2.7.12 -> 2.8.0
Date: Sat, 31 Oct 2026 03:21:32 +0000
Message-ID: <581250.patch.56d56250f26b@nixpkgs.nixlore.dev>
In-Reply-To: <581250@nixpkgs.nixlore.dev>
References: <581250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581250/commits/56d56250f26bd1f75f7b7bffd4548b75168d27b8
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/keepassxreboot/keepassxc/releases/tag/2.8.0
Diff: https://github.com/keepassxreboot/keepassxc/compare/2.7.12...2.8.0

(cherry picked from commit a3c3816426672bd4c089d41a207201ab2c91d0a5)

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/tests/keepassxc.nix                     |  3 +-
 .../keepassxc/darwin-remove-macdeployqt.patch | 18 ++--
 pkgs/by-name/ke/keepassxc/package.nix         | 91 +++++++------------
 3 files changed, 43 insertions(+), 69 deletions(-)

diff --git a/nixos/tests/keepassxc.nix b/nixos/tests/keepassxc.nix
index ae5ff332750f..545ab9888018 100644
--- a/nixos/tests/keepassxc.nix
+++ b/nixos/tests/keepassxc.nix
@@ -43,7 +43,7 @@
   testScript =
     { nodes, ... }:
     let
-      aliceDo = cmd: ''machine.succeed("su - alice -c '${cmd}' >&2 &");'';
+      aliceDo = cmd: ''machine.succeed("su - alice -c '${cmd}' >&2");'';
     in
     ''
       with subtest("Ensure X starts"):
@@ -53,6 +53,7 @@
       with subtest("Can create database and entry with CLI"):
           ${aliceDo "keepassxc-cli db-create --set-key-file foo.keyfile foo.kdbx"}
           ${aliceDo "keepassxc-cli add --no-password -k foo.keyfile foo.kdbx bar"}
+          ${aliceDo "keepassxc-cli ls --no-password -k foo.keyfile foo.kdbx | grep bar"}
 
       with subtest("Ensure KeePassXC starts"):
           # start KeePassXC window
diff --git a/pkgs/by-name/ke/keepassxc/darwin-remove-macdeployqt.patch b/pkgs/by-name/ke/keepassxc/darwin-remove-macdeployqt.patch
index 1ec7db586363..55abc668ad53 100644
--- a/pkgs/by-name/ke/keepassxc/darwin-remove-macdeployqt.patch
+++ b/pkgs/by-name/ke/keepassxc/darwin-remove-macdeployqt.patch
@@ -1,27 +1,23 @@
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 74b1a7ff..0a713a32 100644
+index 24213ced0d..691b2c24ca 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -307,6 +307,7 @@ if(MINGW)
-     set(PLUGIN_INSTALL_DIR ".")
+@@ -395,6 +395,7 @@
      set(DATA_INSTALL_DIR "share")
  elseif(APPLE AND WITH_APP_BUNDLE)
+     set(PROGNAME KeePassXC)
 +    set(CMAKE_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}/Applications")
      set(BUNDLE_INSTALL_DIR "${PROGNAME}.app/Contents")
      set(CMAKE_INSTALL_MANDIR "${BUNDLE_INSTALL_DIR}/Resources/man")
      set(CLI_INSTALL_DIR "${BUNDLE_INSTALL_DIR}/MacOS")
-@@ -470,11 +470,6 @@ set(CMAKE_AUTORCC ON)
+@@ -473,7 +474,6 @@
+ endif()
  
  if(APPLE)
+-    set(_deployqt_exe_name macdeployqt)
      set(CMAKE_MACOSX_RPATH TRUE)
--    find_program(MACDEPLOYQT_EXE macdeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
--    if(NOT MACDEPLOYQT_EXE)
--        message(FATAL_ERROR "macdeployqt is required to build on macOS")
--    endif()
--    message(STATUS "Using macdeployqt: ${MACDEPLOYQT_EXE}")
-     set(MACDEPLOYQT_EXTRA_BINARIES "")
+     list(APPEND CMAKE_INSTALL_RPATH "${VCPKG_INSTALLED_DIR}/${VCPKG_TARGET_TRIPLET}/lib")
  elseif(WIN32)
-     find_program(WINDEPLOYQT_EXE windeployqt HINTS ${Qt5_PREFIX}/bin ${Qt5_PREFIX}/tools/qt5/bin ENV PATH)
 diff --git a/src/post_install/CMakeLists.txt b/src/post_install/CMakeLists.txt
 index 359c891f..a6a061a3 100644
 --- a/src/post_install/CMakeLists.txt
diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index 8f4ff115fb15..c942b06d2526 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -2,18 +2,16 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
-  libsForQt5,
+  qt6,
 
   apple-sdk_15,
   asciidoctor,
   botan3,
-  curl,
   darwinMinVersionHook,
+  keyutils,
   libxi,
   libxtst,
-  libargon2,
   libusb1,
   minizip,
   nix-update-script,
@@ -24,53 +22,40 @@
   wrapGAppsHook3,
   zlib,
 
-  withKeePassBrowser ? true,
-  withKeePassBrowserPasskeys ? true,
-  withKeePassFDOSecrets ? stdenv.hostPlatform.isLinux,
-  withKeePassKeeShare ? true,
+  withKeePassMinimal ? false,
+  withKeePassBrowser ? !withKeePassMinimal,
+  withKeePassDocs ? true,
+  withKeePassFDOSecrets ? !withKeePassMinimal && stdenv.hostPlatform.isLinux,
   withKeePassNetworking ? true,
-  withKeePassSSHAgent ? true,
+  withKeePassSSHAgent ? !withKeePassMinimal,
   withKeePassX11 ? true,
-  withKeePassYubiKey ? true,
 
   nixosTests,
 }:
 
+assert
+  !withKeePassMinimal || (!withKeePassBrowser && !withKeePassSSHAgent && !withKeePassFDOSecrets);
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "keepassxc";
-  version = "2.7.12";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "keepassxreboot";
     repo = "keepassxc";
     tag = finalAttrs.version;
-    hash = "sha256-eg8jRaSJdRBpEOHQ8E3jXcdwRzsnyq6r4RLyltdpIB8=";
+    hash = "sha256-821zL+xnCsHU8VvxsJh2a2LRGstSIq3tWQbWBk8g4hc=";
   };
 
-  env =
-    lib.optionalAttrs stdenv.cc.isClang {
-      NIX_CFLAGS_COMPILE = toString [
-        "-Wno-old-style-cast"
-        "-Wno-error"
-        "-D__BIG_ENDIAN__=${if stdenv.hostPlatform.isBigEndian then "1" else "0"}"
-      ];
-    }
-    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-      NIX_LDFLAGS = toString [
-        "-rpath"
-        "${libargon2}/lib"
-      ];
-    };
-
-  patches = [
-    ./darwin-remove-macdeployqt.patch
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    NIX_CFLAGS_COMPILE = toString [
+      "-Wno-old-style-cast"
+      "-Wno-error"
+      "-D__BIG_ENDIAN__=${if stdenv.hostPlatform.isBigEndian then "1" else "0"}"
+    ];
+  };
 
-    (fetchpatch2 {
-      name = "CVE-2026-69150.patch";
-      url = "https://github.com/keepassxreboot/keepassxc/commit/6a534f38c61295d60b0e937739a12511e76dbfeb.patch?full_index=1";
-      hash = "sha256-izHjFIqtBcMXK3XMPvSKv1d/1I5It59ClGrrcCz6lL4=";
-    })
-  ];
+  patches = [ ./darwin-remove-macdeployqt.patch ];
 
   # Upstream develops against a build of PCSC from Xcode.
   # The types are incompatible with nixpkgs pcsclite.
@@ -83,15 +68,14 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeFeature "KEEPASSXC_BUILD_TYPE" "Release")
     (lib.cmakeBool "WITH_GUI_TESTS" true)
-    (lib.cmakeBool "WITH_XC_UPDATECHECK" false)
-    (lib.cmakeBool "WITH_XC_X11" withKeePassX11)
-    (lib.cmakeBool "WITH_XC_BROWSER" withKeePassBrowser)
-    (lib.cmakeBool "WITH_XC_BROWSER_PASSKEYS" withKeePassBrowserPasskeys)
-    (lib.cmakeBool "WITH_XC_KEESHARE" withKeePassKeeShare)
-    (lib.cmakeBool "WITH_XC_NETWORKING" withKeePassNetworking)
-    (lib.cmakeBool "WITH_XC_SSHAGENT" withKeePassSSHAgent)
-    (lib.cmakeBool "WITH_XC_FDOSECRETS" withKeePassFDOSecrets)
-    (lib.cmakeBool "WITH_XC_YUBIKEY" withKeePassYubiKey)
+    (lib.cmakeBool "KPXC_FEATURE_UPDATES" false)
+    (lib.cmakeBool "WITH_X11" withKeePassX11)
+    (lib.cmakeBool "KPXC_MINIMAL" withKeePassMinimal)
+    (lib.cmakeBool "KPXC_FEATURE_DOCS" withKeePassDocs)
+    (lib.cmakeBool "KPXC_FEATURE_BROWSER" withKeePassBrowser)
+    (lib.cmakeBool "KPXC_FEATURE_NETWORK" withKeePassNetworking)
+    (lib.cmakeBool "KPXC_FEATURE_SSHAGENT" withKeePassSSHAgent)
+    (lib.cmakeBool "KPXC_FEATURE_FDOSECRETS" withKeePassFDOSecrets)
   ];
 
   doCheck = true;
@@ -120,7 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
 
       export LC_ALL="en_US.UTF-8"
       export QT_QPA_PLATFORM=offscreen
-      export QT_PLUGIN_PATH="${libsForQt5.qtbase.bin}/${libsForQt5.qtbase.qtPluginPrefix}"
 
       make test ARGS+="-E '${disabledTests}' --output-on-failure"
 
@@ -128,12 +111,12 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   nativeBuildInputs = [
-    asciidoctor
     cmake
-    libsForQt5.wrapQtAppsHook
-    libsForQt5.qttools
+    qt6.wrapQtAppsHook
+    qt6.qttools
     pkg-config
   ]
+  ++ lib.optional withKeePassDocs asciidoctor
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) wrapGAppsHook3;
 
   dontWrapGApps = true;
@@ -165,12 +148,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     botan3
-    curl
     libxi
     libxtst
-    libargon2
-    libsForQt5.qtbase
-    libsForQt5.qtsvg
+    qt6.qtbase
+    qt6.qtsvg
     minizip
     pcsclite
     qrencode
@@ -178,18 +159,14 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libsForQt5.qtmacextras
-
     apple-sdk_15
     # ScreenCaptureKit, required by livekit, is only available on 12.3 and up:
     # https://developer.apple.com/documentation/screencapturekit
     (darwinMinVersionHook "12.3")
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
+    keyutils
     libusb1
-  ]
-  ++ lib.optionals withKeePassX11 [
-    libsForQt5.qtx11extras
   ];
 
   passthru = {
