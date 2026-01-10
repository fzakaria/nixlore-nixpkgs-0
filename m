From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] treewide: rename all references to xorg.xkbcomp to xkbcomp
Date: Sat, 10 Jan 2026 21:51:41 +0000
Message-ID: <478832.patch.b10592b242e6@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/b10592b242e6841fbd371ff3919a1326deb68b10
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ke/keyboard-layout-editor/package.nix | 4 ++--
 pkgs/by-name/li/libxklavier/package.nix            | 3 ++-
 pkgs/by-name/lu/lutris-unwrapped/package.nix       | 4 ++--
 pkgs/by-name/nx/nx-libs/package.nix                | 3 ++-
 pkgs/by-name/ti/tigervnc/package.nix               | 3 ++-
 pkgs/by-name/x2/x2goserver/package.nix             | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix                | 3 ++-
 7 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ke/keyboard-layout-editor/package.nix b/pkgs/by-name/ke/keyboard-layout-editor/package.nix
index babab710e0b6..3c59c1790a13 100644
--- a/pkgs/by-name/ke/keyboard-layout-editor/package.nix
+++ b/pkgs/by-name/ke/keyboard-layout-editor/package.nix
@@ -6,7 +6,7 @@
   makeBinaryWrapper,
   openjdk,
   wrapGAppsHook3,
-  xorg,
+  xkbcomp,
 }:
 
 let
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     cp build/libs/keyboard-layout-editor-all-1.0-SNAPSHOT.jar $out/share/java/keyboard-layout-editor.jar
     mkdir -p $out/bin
     makeWrapper ${lib.getExe jdk} $out/bin/keyboard-layout-editor \
-      --prefix PATH : ${lib.makeBinPath [ xorg.xkbcomp ]} \
+      --prefix PATH : ${lib.makeBinPath [ xkbcomp ]} \
       --add-flags "--add-opens=javafx.graphics/com.sun.prism=ALL-UNNAMED" \
       --add-flags "--add-opens=javafx.graphics/com.sun.javafx.font=ALL-UNNAMED" \
       --add-flags "--add-opens=javafx.graphics/com.sun.javafx.tk=ALL-UNNAMED" \
diff --git a/pkgs/by-name/li/libxklavier/package.nix b/pkgs/by-name/li/libxklavier/package.nix
index 8aa3bb9b82c5..ff368e299a6b 100644
--- a/pkgs/by-name/li/libxklavier/package.nix
+++ b/pkgs/by-name/li/libxklavier/package.nix
@@ -9,6 +9,7 @@
   xkeyboard_config,
   libxml2,
   xorg,
+  xkbcomp,
   libxkbfile,
   docbook_xsl,
   glib,
@@ -70,7 +71,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--with-xkb-base=${xkeyboard_config}/etc/X11/xkb"
-    "--with-xkb-bin-base=${xorg.xkbcomp}/bin"
+    "--with-xkb-bin-base=${xkbcomp}/bin"
     "--disable-xmodmap-support"
     "${if withDoc then "--enable-gtk-doc" else "--disable-gtk-doc"}"
   ];
diff --git a/pkgs/by-name/lu/lutris-unwrapped/package.nix b/pkgs/by-name/lu/lutris-unwrapped/package.nix
index 4d50492de0c7..fb60c5ff82a5 100644
--- a/pkgs/by-name/lu/lutris-unwrapped/package.nix
+++ b/pkgs/by-name/lu/lutris-unwrapped/package.nix
@@ -33,7 +33,7 @@
   libstrangle,
   fluidsynth,
   xorgserver,
-  xorg,
+  xkbcomp,
   setxkbmap,
   util-linux,
   pkg-config,
@@ -56,7 +56,7 @@ let
     fluidsynth
     xorgserver
     setxkbmap
-    xorg.xkbcomp
+    xkbcomp
     # bypass mount suid wrapper which does not work in fhsenv
     util-linux
   ];
diff --git a/pkgs/by-name/nx/nx-libs/package.nix b/pkgs/by-name/nx/nx-libs/package.nix
index 7d4af9336084..676aadd9af91 100644
--- a/pkgs/by-name/nx/nx-libs/package.nix
+++ b/pkgs/by-name/nx/nx-libs/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   which,
   xorg,
+  xkbcomp,
   pixman,
   imake,
   gccmakedep,
@@ -59,7 +60,7 @@ stdenv.mkDerivation rec {
     xorg.libXrandr
     xorg.libXtst
     pixman
-    xorg.xkbcomp
+    xkbcomp
     xorg.xkeyboardconfig
     libtirpc
   ];
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 6ddb798eef6e..41f7c63fd113 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  xkbcomp,
   xauth,
   libxkbfile,
   libpciaccess,
@@ -90,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
           --enable-install-libxf86config \
           --prefix="$out" --disable-unit-tests \
           --with-xkb-path=${xkeyboard_config}/share/X11/xkb \
-          --with-xkb-bin-directory=${xorg.xkbcomp}/bin \
+          --with-xkb-bin-directory=${xkbcomp}/bin \
           --with-xkb-output=$out/share/X11/xkb/compiled
       make TIGERVNC_SRC=$src TIGERVNC_BUILDDIR=`pwd`/../.. -j$NIX_BUILD_CORES
       popd
diff --git a/pkgs/by-name/x2/x2goserver/package.nix b/pkgs/by-name/x2/x2goserver/package.nix
index d2af0be58b6f..aa76aad286b0 100644
--- a/pkgs/by-name/x2/x2goserver/package.nix
+++ b/pkgs/by-name/x2/x2goserver/package.nix
@@ -15,6 +15,7 @@
   gnugrep,
   findutils,
   xorg,
+  xkbcomp,
   xinit,
   xauth,
   setxkbmap,
@@ -95,7 +96,7 @@ let
     xorg.xmodmap
     xorg.xwininfo
     xorg.fontutil
-    xorg.xkbcomp
+    xkbcomp
     setxkbmap
   ];
 in
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 62d328d7f82d..39790c0a29f9 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xkbcomp,
   xinput,
   xinit,
   xhost,
@@ -168,7 +169,7 @@ let
     xgamma
     xhost
     xinput
-    xorg.xkbcomp
+    xkbcomp
     xorg.xkbevd
     xorg.xkbutils
     xorg.xkill
