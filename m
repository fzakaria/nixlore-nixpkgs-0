From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] input-leap: move to by-name
Date: Sat, 03 Jan 2026 01:42:02 +0000
Message-ID: <476463.patch.17fe487f5a91@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/17fe487f5a916cfce4bc9ce3755521374d7933e0
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/input-leap/default.nix | 105 ------------------
 .../misc/input-leap/macos-no-dmg.patch        |  22 ----
 pkgs/by-name/in/input-leap/macos-no-dmg.patch |  22 ++++
 pkgs/by-name/in/input-leap/package.nix        | 101 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 123 insertions(+), 131 deletions(-)
 delete mode 100644 pkgs/applications/misc/input-leap/default.nix
 delete mode 100644 pkgs/applications/misc/input-leap/macos-no-dmg.patch
 create mode 100644 pkgs/by-name/in/input-leap/macos-no-dmg.patch
 create mode 100644 pkgs/by-name/in/input-leap/package.nix

diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
deleted file mode 100644
index 5fdc6ecadcec..000000000000
--- a/pkgs/applications/misc/input-leap/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-
-  withLibei ? !stdenv.hostPlatform.isDarwin,
-
-  avahi,
-  curl,
-  libICE,
-  libSM,
-  libX11,
-  libXdmcp,
-  libXext,
-  libXinerama,
-  libXrandr,
-  libXtst,
-  libei,
-  libportal,
-  openssl,
-  pkgsStatic,
-  pkg-config,
-  qtbase,
-  qttools,
-  wrapGAppsHook3,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "input-leap";
-  version = "3.0.3";
-
-  src = fetchFromGitHub {
-    owner = "input-leap";
-    repo = "input-leap";
-    rev = "v${version}";
-    hash = "sha256-zSaeeMlhpWIX3y4OmZ7eHXCu1HPP7NU5HFkME/JZjuQ=";
-    fetchSubmodules = true;
-  };
-
-  patches = [ ./macos-no-dmg.patch ];
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    wrapGAppsHook3
-    wrapQtAppsHook
-    qttools
-  ];
-
-  buildInputs = [
-    curl
-    qtbase
-    avahi
-    libX11
-    libXext
-    libXtst
-    libXinerama
-    libXrandr
-    libXdmcp
-    libICE
-    libSM
-  ]
-  ++ lib.optionals withLibei [
-    libei
-    libportal
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    pkgsStatic.openssl
-  ];
-
-  cmakeFlags = [
-    "-DINPUTLEAP_REVISION=${builtins.substring 0 8 src.rev}"
-  ]
-  ++ lib.optional withLibei "-DINPUTLEAP_BUILD_LIBEI=ON";
-
-  dontWrapGApps = true;
-  preFixup = ''
-    qtWrapperArgs+=(
-      "''${gappsWrapperArgs[@]}"
-        --prefix PATH : "${lib.makeBinPath [ openssl ]}"
-    )
-  '';
-
-  meta = {
-    description = "Open-source KVM software";
-    longDescription = ''
-      Input Leap is software that mimics the functionality of a KVM switch, which historically
-      would allow you to use a single keyboard and mouse to control multiple computers by
-      physically turning a dial on the box to switch the machine you're controlling at any
-      given moment. Input Leap does this in software, allowing you to tell it which machine
-      to control by moving your mouse to the edge of the screen, or by using a keypress
-      to switch focus to a different system.
-    '';
-    homepage = "https://github.com/input-leap/input-leap";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      phryneas
-      twey
-      shymega
-    ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-}
diff --git a/pkgs/applications/misc/input-leap/macos-no-dmg.patch b/pkgs/applications/misc/input-leap/macos-no-dmg.patch
deleted file mode 100644
index 13896cc90fff..000000000000
--- a/pkgs/applications/misc/input-leap/macos-no-dmg.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index ab4e56f2..d01d946d 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -289,17 +289,6 @@ endmacro (configure_files)
- # Make a bundle for mac os
- if (APPLE)
-     set (CMAKE_INSTALL_RPATH "@loader_path/../Libraries;@loader_path/../Frameworks")
--    set(INPUTLEAP_BUNDLE_SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/dist/macos/bundle)
--    set(INPUTLEAP_BUNDLE_DIR ${CMAKE_BINARY_DIR}/bundle)
--    set(INPUTLEAP_BUNDLE_APP_DIR ${INPUTLEAP_BUNDLE_DIR}/InputLeap.app)
--    set(INPUTLEAP_BUNDLE_BINARY_DIR ${INPUTLEAP_BUNDLE_APP_DIR}/Contents/MacOS)
--
--    configure_files(${INPUTLEAP_BUNDLE_SOURCE_DIR} ${INPUTLEAP_BUNDLE_DIR})
--
--    add_custom_target(InputLeap_MacOS ALL
--                      bash build_dist.sh
--                      DEPENDS input-leap input-leaps input-leapc
--                      WORKING_DIRECTORY ${INPUTLEAP_BUNDLE_DIR})
- elseif (UNIX AND NOT APPLE)
-     install(FILES doc/input-leapc.1 doc/input-leaps.1 DESTINATION share/man/man1)
- 
diff --git a/pkgs/by-name/in/input-leap/macos-no-dmg.patch b/pkgs/by-name/in/input-leap/macos-no-dmg.patch
new file mode 100644
index 000000000000..13896cc90fff
--- /dev/null
+++ b/pkgs/by-name/in/input-leap/macos-no-dmg.patch
@@ -0,0 +1,22 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index ab4e56f2..d01d946d 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -289,17 +289,6 @@ endmacro (configure_files)
+ # Make a bundle for mac os
+ if (APPLE)
+     set (CMAKE_INSTALL_RPATH "@loader_path/../Libraries;@loader_path/../Frameworks")
+-    set(INPUTLEAP_BUNDLE_SOURCE_DIR ${CMAKE_CURRENT_SOURCE_DIR}/dist/macos/bundle)
+-    set(INPUTLEAP_BUNDLE_DIR ${CMAKE_BINARY_DIR}/bundle)
+-    set(INPUTLEAP_BUNDLE_APP_DIR ${INPUTLEAP_BUNDLE_DIR}/InputLeap.app)
+-    set(INPUTLEAP_BUNDLE_BINARY_DIR ${INPUTLEAP_BUNDLE_APP_DIR}/Contents/MacOS)
+-
+-    configure_files(${INPUTLEAP_BUNDLE_SOURCE_DIR} ${INPUTLEAP_BUNDLE_DIR})
+-
+-    add_custom_target(InputLeap_MacOS ALL
+-                      bash build_dist.sh
+-                      DEPENDS input-leap input-leaps input-leapc
+-                      WORKING_DIRECTORY ${INPUTLEAP_BUNDLE_DIR})
+ elseif (UNIX AND NOT APPLE)
+     install(FILES doc/input-leapc.1 doc/input-leaps.1 DESTINATION share/man/man1)
+ 
diff --git a/pkgs/by-name/in/input-leap/package.nix b/pkgs/by-name/in/input-leap/package.nix
new file mode 100644
index 000000000000..329d388aec42
--- /dev/null
+++ b/pkgs/by-name/in/input-leap/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  libICE,
+  libSM,
+  libX11,
+  libXdmcp,
+  libXext,
+  libXinerama,
+  libXrandr,
+  libXtst,
+  libei,
+  libportal,
+  openssl,
+  pkgsStatic,
+  pkg-config,
+  qt6,
+  wrapGAppsHook3,
+  avahi,
+  avahi' ? avahi.override { withLibdnssdCompat = true; },
+  withLibei ? !stdenv.hostPlatform.isDarwin,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "input-leap";
+  version = "3.0.3";
+
+  src = fetchFromGitHub {
+    owner = "input-leap";
+    repo = "input-leap";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-zSaeeMlhpWIX3y4OmZ7eHXCu1HPP7NU5HFkME/JZjuQ=";
+    fetchSubmodules = true;
+  };
+
+  patches = [ ./macos-no-dmg.patch ];
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    wrapGAppsHook3
+    qt6.wrapQtAppsHook
+    qt6.qttools
+  ];
+
+  buildInputs = [
+    curl
+    qt6.qtbase
+    avahi'
+    libX11
+    libXext
+    libXtst
+    libXinerama
+    libXrandr
+    libXdmcp
+    libICE
+    libSM
+  ]
+  ++ lib.optionals withLibei [
+    libei
+    libportal
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    pkgsStatic.openssl
+  ];
+
+  cmakeFlags = [
+    "-DINPUTLEAP_REVISION=${builtins.substring 0 8 finalAttrs.src.rev}"
+  ]
+  ++ lib.optional withLibei "-DINPUTLEAP_BUILD_LIBEI=ON";
+
+  dontWrapGApps = true;
+  preFixup = ''
+    qtWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+        --prefix PATH : "${lib.makeBinPath [ openssl ]}"
+    )
+  '';
+
+  meta = {
+    description = "Open-source KVM software";
+    longDescription = ''
+      Input Leap is software that mimics the functionality of a KVM switch, which historically
+      would allow you to use a single keyboard and mouse to control multiple computers by
+      physically turning a dial on the box to switch the machine you're controlling at any
+      given moment. Input Leap does this in software, allowing you to tell it which machine
+      to control by moving your mouse to the edge of the screen, or by using a keypress
+      to switch focus to a different system.
+    '';
+    homepage = "https://github.com/input-leap/input-leap";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
+      phryneas
+      twey
+      shymega
+    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe4c18c89433..26669ffe930c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10059,10 +10059,6 @@ with pkgs;
 
   espeakedit = callPackage ../applications/audio/espeak/edit.nix { };
 
-  input-leap = qt6Packages.callPackage ../applications/misc/input-leap {
-    avahi = avahi.override { withLibdnssdCompat = true; };
-  };
-
   evolution-data-server-gtk4 = evolution-data-server.override {
     withGtk3 = false;
     withGtk4 = true;
