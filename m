From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] monero-gui: use copyDesktopItems for desktop entry installation, use finalAttrs
Date: Mon, 12 Oct 2026 07:52:18 +0000
Message-ID: <573090.patch.80f12be6bedb@nixpkgs.nixlore.dev>
In-Reply-To: <573090@nixpkgs.nixlore.dev>
References: <573090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573090/commits/80f12be6bedbe18ae20f12ef1bffe67c73650227
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monero-gui/package.nix | 37 +++++++++++++-------------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/mo/monero-gui/package.nix b/pkgs/by-name/mo/monero-gui/package.nix
index e73627158e07..d2b4b48e76a2 100644
--- a/pkgs/by-name/mo/monero-gui/package.nix
+++ b/pkgs/by-name/mo/monero-gui/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   makeDesktopItem,
+  copyDesktopItems,
   boost186,
   cmake,
   libgcrypt,
@@ -25,20 +26,21 @@
   udev,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "monero-gui";
   version = "0.18.5.2";
 
   src = fetchFromGitHub {
     owner = "monero-project";
     repo = "monero-gui";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-2FlenQtrsoHmRTfU+KhWtg3eVPzz9ktQ3dnOlWhOPC8=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
+    copyDesktopItems
     qt5.wrapQtAppsHook
     (lib.getDev qt5.qttools)
   ];
@@ -87,7 +89,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     # set monero-gui version
     substituteInPlace src/version.js.in \
-       --replace '@VERSION_TAG_GUI@' '${version}'
+       --replace '@VERSION_TAG_GUI@' '${finalAttrs.version}'
 
     # use monerod from the monero package
     substituteInPlace src/daemon/DaemonManager.cpp \
@@ -109,22 +111,21 @@ stdenv.mkDerivation rec {
     "-DCMAKE_CXX_FLAGS=-fpermissive"
   ];
 
-  desktopItem = makeDesktopItem {
-    name = "monero-wallet-gui";
-    exec = "monero-wallet-gui";
-    icon = "monero";
-    desktopName = "Monero";
-    genericName = "Wallet";
-    categories = [
-      "Network"
-      "Utility"
-    ];
-  };
+  desktopItems = [
+    (makeDesktopItem {
+      name = "monero-wallet-gui";
+      exec = "monero-wallet-gui";
+      icon = "monero";
+      desktopName = "Monero";
+      genericName = "Wallet";
+      categories = [
+        "Network"
+        "Utility"
+      ];
+    })
+  ];
 
   postInstall = ''
-    # install desktop entry
-    install -Dm644 -t $out/share/applications \
-      ${desktopItem}/share/applications/*
 
     # install icons
     for n in 16 24 32 48 64 96 128 256; do
@@ -143,4 +144,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ rnhmjoj ];
     mainProgram = "monero-wallet-gui";
   };
-}
+})
