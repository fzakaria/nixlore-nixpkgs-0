From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] treewide: rename all references to xorg.xinput to xinput
Date: Sat, 10 Jan 2026 21:51:40 +0000
Message-ID: <478832.patch.30b0d45c6c8a@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/30b0d45c6c8a89cb1038c5bea9cc060f7ec7f986
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../misc/cubocore-packages/coretoppings/default.nix           | 3 ++-
 pkgs/by-name/ke/keylight-controller-mschneider82/package.nix  | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix                           | 3 ++-
 pkgs/by-name/xs/xscast/package.nix                            | 3 ++-
 pkgs/by-name/yd/ydotool/package.nix                           | 4 ++--
 5 files changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix b/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
index 8cd1042db144..8dd246368008 100644
--- a/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
@@ -12,6 +12,7 @@
   libdbusmenu,
   playerctl,
   xorg,
+  xinput,
   iio-sensor-proxy,
   inotify-tools,
   bluez,
@@ -59,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     wf-recorder
     playerctl
     xorg.xrandr
-    xorg.xinput
+    xinput
     xorg.libXdamage
     iio-sensor-proxy
     inotify-tools
diff --git a/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix b/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix
index 4e95dfb48470..8bdbd6f62b28 100644
--- a/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix
+++ b/pkgs/by-name/ke/keylight-controller-mschneider82/package.nix
@@ -6,6 +6,7 @@
   nssmdns,
   pkg-config,
   xorg,
+  xinput,
 }:
 
 buildGoModule rec {
@@ -36,7 +37,7 @@ buildGoModule rec {
     xorg.libXinerama
     xorg.libXrandr
     xorg.libXxf86vm
-    xorg.xinput
+    xinput
   ];
 
   meta = {
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index a3aad67a344c..62d328d7f82d 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xinput,
   xinit,
   xhost,
   xgamma,
@@ -166,7 +167,7 @@ let
     xfs
     xgamma
     xhost
-    xorg.xinput
+    xinput
     xorg.xkbcomp
     xorg.xkbevd
     xorg.xkbutils
diff --git a/pkgs/by-name/xs/xscast/package.nix b/pkgs/by-name/xs/xscast/package.nix
index 1843d3e6f4a1..2e73ac18521b 100644
--- a/pkgs/by-name/xs/xscast/package.nix
+++ b/pkgs/by-name/xs/xscast/package.nix
@@ -7,6 +7,7 @@
   imagemagick,
   dzen2,
   xorg,
+  xinput,
 }:
 
 stdenv.mkDerivation {
@@ -35,7 +36,7 @@ stdenv.mkDerivation {
           ffmpeg
           dzen2
           xorg.xwininfo
-          xorg.xinput
+          xinput
           xorg.xmodmap
           imagemagick
         ]
diff --git a/pkgs/by-name/yd/ydotool/package.nix b/pkgs/by-name/yd/ydotool/package.nix
index bcbe83b73bca..dfa24842a6da 100644
--- a/pkgs/by-name/yd/ydotool/package.nix
+++ b/pkgs/by-name/yd/ydotool/package.nix
@@ -6,7 +6,7 @@
   cmake,
   scdoc,
   util-linux,
-  xorg,
+  xinput,
   nixosTests,
 }:
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace Daemon/ydotoold.c \
-      --replace "/usr/bin/xinput" "${xorg.xinput}/bin/xinput"
+      --replace "/usr/bin/xinput" "${xinput}/bin/xinput"
     substituteInPlace Daemon/ydotool.service.in \
       --replace "/usr/bin/kill" "${util-linux}/bin/kill"
   '';
