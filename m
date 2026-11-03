From: "m_uvex" <musamurad@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] loaf: enable __structuredAttrs and format with nixfmt
Date: Tue, 03 Nov 2026 20:13:26 +0000
Message-ID: <582808.patch.310337dfcf0e@nixpkgs.nixlore.dev>
In-Reply-To: <582808@nixpkgs.nixlore.dev>
References: <582808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582808/commits/310337dfcf0e58e769af6f9f306635445a837e9f
X-GitHub-Login: m-uvex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loaf/package.nix | 35 +++++++++++++++++++-------------
 1 file changed, 21 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/lo/loaf/package.nix b/pkgs/by-name/lo/loaf/package.nix
index bbafc40f3509..f632555dcf7a 100644
--- a/pkgs/by-name/lo/loaf/package.nix
+++ b/pkgs/by-name/lo/loaf/package.nix
@@ -1,14 +1,15 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, cmake
-, ninja
-, qt6
-, libGL
-, p7zip
-, zip
-, shared-mime-info
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  ninja,
+  qt6,
+  libGL,
+  p7zip,
+  zip,
+  shared-mime-info,
 }:
 
 let
@@ -18,10 +19,13 @@ let
     qt6.qtsvg
     qt6.qtwayland
   ];
-in rustPlatform.buildRustPackage rec {
+in
+rustPlatform.buildRustPackage rec {
   pname = "loaf";
   version = "0.2.1";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "m-uvex";
     repo = "loaf-fm";
@@ -52,7 +56,10 @@ in rustPlatform.buildRustPackage rec {
   QMAKE = "${qtEnv}/bin/qmake";
   QT_PLUGIN_PATH = "${qtEnv}/lib/qt-6/plugins";
   QML2_IMPORT_PATH = "${qtEnv}/lib/qt-6/qml";
-  LD_LIBRARY_PATH = "${lib.makeLibraryPath [ qtEnv libGL ]}";
+  LD_LIBRARY_PATH = "${lib.makeLibraryPath [
+    qtEnv
+    libGL
+  ]}";
   XDG_DATA_DIRS = "${shared-mime-info}/share";
 
   postInstall = ''
@@ -69,7 +76,7 @@ in rustPlatform.buildRustPackage rec {
     description = "Material 3 Expressive file manager in Rust and QML";
     homepage = "https://github.com/m-uvex/loaf-fm";
     license = licenses.mit;
-    maintainers = with maintainers; [ ];
+    maintainers = [ ];
     platforms = platforms.linux;
     mainProgram = "loaf";
   };
