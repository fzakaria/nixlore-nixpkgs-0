From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] rofi: add enable options for Wayland and X11 support
Date: Thu, 04 Sep 2025 15:09:13 +0000
Message-ID: <440189.patch.578066f23df2@nixpkgs.nixlore.dev>
In-Reply-To: <440189@nixpkgs.nixlore.dev>
References: <440189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440189/commits/578066f23df25523f1c7c33610c76739ddf04c0c
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/default.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
index 6ed9b61a8c9d..d6d0d0f4ecd9 100644
--- a/pkgs/applications/misc/rofi/default.nix
+++ b/pkgs/applications/misc/rofi/default.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   bison,
   buildPackages,
   cairo,
@@ -7,7 +9,6 @@
   flex,
   git,
   glib,
-  lib,
   librsvg,
   libstartup_notification,
   libxcb,
@@ -17,7 +18,6 @@
   pandoc,
   pango,
   pkg-config,
-  stdenv,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -28,6 +28,8 @@
   xcbutilkeysyms,
   xcbutilwm,
   xcbutilxrm,
+  waylandSupport ? true,
+  x11Support ? true,
 }:
 
 stdenv.mkDerivation rec {
@@ -67,13 +69,17 @@ stdenv.mkDerivation rec {
     git
     librsvg
     libstartup_notification
-    libxcb
     libxkbcommon
     pango
+    which
+  ]
+  ++ lib.optionals waylandSupport [
     wayland
     wayland-protocols
     wayland-scanner
-    which
+  ]
+  ++ lib.optionals x11Support [
+    libxcb
     xcb-imdkit
     xcbutil
     xcb-util-cursor
@@ -82,7 +88,10 @@ stdenv.mkDerivation rec {
     xcbutilxrm
   ];
 
-  mesonFlags = [ "-Dimdkit=true" ];
+  mesonFlags =
+    lib.optionals x11Support [ "-Dimdkit=true" ]
+    ++ lib.optionals (!waylandSupport) [ "-Dwayland=disabled" ]
+    ++ lib.optionals (!x11Support) [ "-Dxcb=disabled" ];
 
   doCheck = false;
 
