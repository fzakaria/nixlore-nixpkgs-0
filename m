From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] rofi: sort packages and inputs
Date: Thu, 04 Sep 2025 15:09:11 +0000
Message-ID: <440189.patch.202dd5b24521@nixpkgs.nixlore.dev>
In-Reply-To: <440189@nixpkgs.nixlore.dev>
References: <440189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440189/commits/202dd5b24521d5d0e244a3d13e17e9ff45931401
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi/default.nix | 50 ++++++++++++-------------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
index b7e9ea3e707a..d581083e7ac1 100644
--- a/pkgs/applications/misc/rofi/default.nix
+++ b/pkgs/applications/misc/rofi/default.nix
@@ -1,30 +1,30 @@
 {
-  stdenv,
-  lib,
+  bison,
+  buildPackages,
+  cairo,
+  check,
   fetchFromGitHub,
+  flex,
+  git,
+  glib,
+  lib,
+  librsvg,
+  libstartup_notification,
+  libxcb,
+  libxkbcommon,
   meson,
   ninja,
-  pkg-config,
-  libxkbcommon,
+  pandoc,
   pango,
+  pkg-config,
+  stdenv,
   which,
-  git,
-  cairo,
-  libxcb,
   xcb-imdkit,
+  xcbutil,
   xcb-util-cursor,
   xcbutilkeysyms,
-  xcbutil,
   xcbutilwm,
   xcbutilxrm,
-  libstartup_notification,
-  bison,
-  flex,
-  librsvg,
-  check,
-  glib,
-  buildPackages,
-  pandoc,
 }:
 
 stdenv.mkDerivation rec {
@@ -47,33 +47,33 @@ stdenv.mkDerivation rec {
 
   depsBuildBuild = [
     buildPackages.stdenv.cc
-    pkg-config
     glib
+    pkg-config
   ];
   nativeBuildInputs = [
+    bison
+    flex
     meson
     ninja
-    pkg-config
-    flex
-    bison
     pandoc
+    pkg-config
   ];
   buildInputs = [
-    libxkbcommon
-    pango
     cairo
+    check
     git
     librsvg
-    check
     libstartup_notification
     libxcb
+    libxkbcommon
+    pango
+    which
     xcb-imdkit
+    xcbutil
     xcb-util-cursor
     xcbutilkeysyms
-    xcbutil
     xcbutilwm
     xcbutilxrm
-    which
   ];
 
   mesonFlags = [ "-Dimdkit=true" ];
