From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/35] lxqt.xdg-desktop-portal-lxqt: 1.4.0 -> 1.5.0
Date: Sun, 15 Nov 2026 19:56:14 +0000
Message-ID: <588718.patch.c922efbf0ab1@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/c922efbf0ab1e95a01a8d9064d9802b7793f95de
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/xdg-desktop-portal-lxqt/compare/1.4.0...1.5.0

Also remove dependence on `menu-cache`, which is not needed anymore.
---
 pkgs/desktops/lxqt/xdg-desktop-portal-lxqt/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/lxqt/xdg-desktop-portal-lxqt/default.nix b/pkgs/desktops/lxqt/xdg-desktop-portal-lxqt/default.nix
index 67000e583447..0c0af7216b4e 100644
--- a/pkgs/desktops/lxqt/xdg-desktop-portal-lxqt/default.nix
+++ b/pkgs/desktops/lxqt/xdg-desktop-portal-lxqt/default.nix
@@ -7,7 +7,7 @@
   libexif,
   libfm-qt,
   lxqt-qtplugin,
-  menu-cache,
+  lxqt-build-tools,
   qtbase,
   wrapQtAppsHook,
   gitUpdater,
@@ -16,17 +16,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xdg-desktop-portal-lxqt";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "xdg-desktop-portal-lxqt";
     tag = finalAttrs.version;
-    hash = "sha256-GtpOBnRa10xFpd0FHWJge9RtS58hdOawFQmDH6yD1yU=";
+    hash = "sha256-oDGVmIHhDGlV1uQFhIT1uC6ejb6iLRz+GL2Cv6/DpRI=";
   };
 
   nativeBuildInputs = [
     cmake
+    lxqt-build-tools
     wrapQtAppsHook
   ];
 
@@ -35,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     libexif
     libfm-qt
     lxqt-qtplugin
-    menu-cache
     qtbase
   ]
   ++ extraQtStyles;
