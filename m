From: "poyo86" <232233992+poyo86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] virtualgamepad-pc: init at 0.4.1
Date: Wed, 24 Dec 2025 02:51:45 +0000
Message-ID: <473749.patch.cab00655696e@nixpkgs.nixlore.dev>
In-Reply-To: <473749@nixpkgs.nixlore.dev>
References: <473749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473749/commits/cab00655696edb5112e45fdfa241b5e4d65e1a64
X-GitHub-Login: poyo86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/virtualgamepad-pc/package.nix | 76 +++++++++++++++++++
 .../vi/virtualgamepad-pc/qrcodegen.patch      | 44 +++++++++++
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/vi/virtualgamepad-pc/package.nix
 create mode 100644 pkgs/by-name/vi/virtualgamepad-pc/qrcodegen.patch

diff --git a/pkgs/by-name/vi/virtualgamepad-pc/package.nix b/pkgs/by-name/vi/virtualgamepad-pc/package.nix
new file mode 100644
index 000000000000..703456e8690e
--- /dev/null
+++ b/pkgs/by-name/vi/virtualgamepad-pc/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  pkg-config,
+  libevdev,
+  qrcodegencpp,
+  fetchpatch,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "virtualgamepad-pc";
+  version = "0.4.1";
+
+  src = fetchFromGitHub {
+    owner = "kitswas";
+    repo = "VirtualGamePad-PC";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lE/0ucdeShL3RRlKh4UmrlHdajQpQqO2/SA/NwLi0ZM=";
+  };
+
+  passthru.VGP_Data_Exchange = fetchFromGitHub {
+    owner = "kitswas";
+    repo = "VGP_Data_Exchange";
+    rev = "3b1496d03f841b229741b5b4eb6e127ef88ad8a3";
+    hash = "sha256-NW6HbDzBDoQ6MwN749imgmqZhtHC/QpQ9kL03H8tF5U=";
+  };
+
+  patches = [
+    ./qrcodegen.patch
+    # Allow disabling portable build
+    (fetchpatch {
+      url = "https://github.com/kitswas/VirtualGamePad-PC/commit/bdd1a87de9b4212ed9afe0728bdad3f9f615d374.patch";
+      hash = "sha256-melXSRRA6V+zqcfCsO9D7AnoPH8MwmjJBHImcdaoBmM=";
+    })
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    libevdev
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+    pkg-config
+    qrcodegencpp
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "PORTABLE_BUILD" false)
+  ];
+
+  postUnpack = ''
+    ln -s ${finalAttrs.passthru.VGP_Data_Exchange}/* source/VGP_Data_Exchange
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm555 VGamepadPC -t $out/bin
+    install -Dm444 $src/res/VGamepadPC.desktop -t $out/share/applications
+    install -Dm444 $src/res/logos/SquareIcon.png $out/share/icons/hicolor/256x256/icons/VGamepadPC.png
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://kitswas.github.io/VirtualGamePad/";
+    description = "Android phone as gamepad for PCs";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ poyo86 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "VGamepadPC";
+  };
+})
diff --git a/pkgs/by-name/vi/virtualgamepad-pc/qrcodegen.patch b/pkgs/by-name/vi/virtualgamepad-pc/qrcodegen.patch
new file mode 100644
index 000000000000..4cd9027f9a49
--- /dev/null
+++ b/pkgs/by-name/vi/virtualgamepad-pc/qrcodegen.patch
@@ -0,0 +1,44 @@
+--- a/src/networking/server.cpp	2025-12-23 00:41:52.712090930 +0100
++++ b/src/networking/server.cpp	2025-12-23 00:44:24.751770289 +0100
+@@ -1,6 +1,6 @@
+ #include "server.hpp"
+ 
+-#include "../../third-party-libs/QR-Code-generator/cpp/qrcodegen.hpp"
++#include <qrcodegen/qrcodegen.hpp>
+ #include "../settings/settings_singleton.hpp"
+ #include "ui_server.h"
+ 
+--- a/CMakeLists.txt	2025-12-23 00:31:18.723532745 +0100
++++ b/CMakeLists.txt	2025-12-23 01:11:16.350376537 +0100
+@@ -55,12 +55,7 @@
+ 
+ add_subdirectory(VGP_Data_Exchange/C)
+ 
+-set(QR_CODE_GEN_SOURCES
+-    third-party-libs/QR-Code-generator/cpp/qrcodegen.cpp
+-    third-party-libs/QR-Code-generator/cpp/qrcodegen.hpp
+-)
+-
+-add_library(QR_Code_Generator SHARED ${QR_CODE_GEN_SOURCES})
++find_library(qrcodegen NAMES libqrcodegencpp.a REQUIRED)
+ 
+ # Manifest file for the application
+ # This file is used to request permissions on Windows
+@@ -128,7 +123,7 @@
+     Qt${QT_VERSION_MAJOR}::Widgets
+     Qt${QT_VERSION_MAJOR}::Network
+     Data_Exchange
+-    QR_Code_Generator
++    libqrcodegencpp.a
+ )
+ 
+ # Platform-specific linking and include directories
+@@ -152,7 +147,7 @@
+ 
+ set(CMAKE_INSTALL_DIR "${CMAKE_SOURCE_DIR}/dist")
+ 
+-install(TARGETS VGamepadPC Data_Exchange QR_Code_Generator
++install(TARGETS VGamepadPC Data_Exchange
+     BUNDLE DESTINATION .
+     LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
+     RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
