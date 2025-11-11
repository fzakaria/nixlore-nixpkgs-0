From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ubpm: 0.13.0 -> 0.13.0-unstable-2025-10-18, migrate from `Qt5` to `Qt6`
Date: Tue, 11 Nov 2025 03:25:48 +0000
Message-ID: <460553.patch.246fbf76dd89@nixpkgs.nixlore.dev>
In-Reply-To: <460553@nixpkgs.nixlore.dev>
References: <460553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460553/commits/246fbf76dd8940fe27658c6c8fc652c9a56f7f6d
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Unstable tracking required for upstream fixes made for `Qt
  6.10`.
---
 pkgs/by-name/ub/ubpm/package.nix | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ub/ubpm/package.nix b/pkgs/by-name/ub/ubpm/package.nix
index f4a79554fb9d..d10caed38301 100644
--- a/pkgs/by-name/ub/ubpm/package.nix
+++ b/pkgs/by-name/ub/ubpm/package.nix
@@ -2,21 +2,22 @@
   stdenv,
   lib,
   fetchFromGitea,
-  libsForQt5,
+  qt6,
   udev,
   pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ubpm";
-  version = "1.13.0";
+  version = "1.13.0-unstable-2025-10-18";
+  baseVersion = lib.head (lib.splitString "-" finalAttrs.version);
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "LazyT";
     repo = "ubpm";
-    rev = finalAttrs.version;
-    hash = "sha256-lS9SVWTk7Obr3g9YsqJcEL+4dxzTQ+Z98C3lFEsn3Tw=";
+    rev = "748ce8504185ae96dbdbd1cff5352d1eef2c046d";
+    hash = "sha256-WSweHj4+qgjqEsn0TNtmbVXjFJD84EWkdqK44/CsqgQ=";
     fetchSubmodules = true;
   };
 
@@ -27,26 +28,27 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    libsForQt5.qmake
-    libsForQt5.qttools
-    libsForQt5.wrapQtAppsHook
+    qt6.qmake
+    qt6.qttools
+    qt6.wrapQtAppsHook
     pkg-config
   ];
 
   # *.so plugins are being wrapped automatically which breaks them
   dontWrapQtApps = true;
-
+  
   buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qtserialport
-    libsForQt5.qtconnectivity
-    libsForQt5.qtcharts
+    qt6.qtbase
+    qt6.qtserialport
+    qt6.qtconnectivity
+    qt6.qtcharts
+    qt6.qtsvg
     udev
   ];
 
   meta = {
     homepage = "https://codeberg.org/LazyT/ubpm";
-    changelog = "https://codeberg.org/LazyT/ubpm/releases/tag/${finalAttrs.version}";
+    changelog = "https://codeberg.org/LazyT/ubpm/releases/tag/${finalAttrs.baseVersion}";
     description = "Universal Blood Pressure Manager";
     mainProgram = "ubpm";
     license = lib.licenses.gpl3Only;
