From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] treewide: rename all references to xorg.xinit to xinit
Date: Sat, 10 Jan 2026 21:51:39 +0000
Message-ID: <478832.patch.08677d8cd6a1@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/08677d8cd6a13705b56753c60640990343de034b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../modules/services/x11/display-managers/startx.nix  |  2 +-
 pkgs/by-name/x1/x11docker/package.nix                 |  3 ++-
 pkgs/by-name/x2/x2goserver/package.nix                |  3 ++-
 pkgs/by-name/xq/xquartz/package.nix                   | 11 ++++++-----
 4 files changed, 11 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/x11/display-managers/startx.nix b/nixos/modules/services/x11/display-managers/startx.nix
index 792a0e9b7d7c..709b6163a8e8 100644
--- a/nixos/modules/services/x11/display-managers/startx.nix
+++ b/nixos/modules/services/x11/display-managers/startx.nix
@@ -100,7 +100,7 @@ in
       '';
     };
 
-    environment.systemPackages = with pkgs; [ xorg.xinit ];
+    environment.systemPackages = with pkgs; [ xinit ];
 
   };
 
diff --git a/pkgs/by-name/x1/x11docker/package.nix b/pkgs/by-name/x1/x11docker/package.nix
index 2b7490db1b0f..a0e651b4b217 100644
--- a/pkgs/by-name/x1/x11docker/package.nix
+++ b/pkgs/by-name/x1/x11docker/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   nx-libs,
   xorg,
+  xinit,
   xhost,
   xdpyinfo,
   xauth,
@@ -52,7 +53,7 @@ stdenv.mkDerivation {
           nx-libs
           xdpyinfo
           xhost
-          xorg.xinit
+          xinit
           python3
           jq
           libxcvt
diff --git a/pkgs/by-name/x2/x2goserver/package.nix b/pkgs/by-name/x2/x2goserver/package.nix
index 199b14fe801a..d2af0be58b6f 100644
--- a/pkgs/by-name/x2/x2goserver/package.nix
+++ b/pkgs/by-name/x2/x2goserver/package.nix
@@ -15,6 +15,7 @@
   gnugrep,
   findutils,
   xorg,
+  xinit,
   xauth,
   setxkbmap,
   net-tools,
@@ -89,7 +90,7 @@ let
     openssh
     sshfs
     xauth
-    xorg.xinit
+    xinit
     xorg.xrandr
     xorg.xmodmap
     xorg.xwininfo
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 811cd8a626c6..a3aad67a344c 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xinit,
   xhost,
   xgamma,
   xfs,
@@ -198,7 +199,7 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   installPhase = ''
-    cp -rT ${xorg.xinit} $out
+    cp -rT ${xinit} $out
     chmod -R u+w $out
     cp -rT ${xorg.xorgserver} $out
     chmod -R u+w $out
@@ -211,9 +212,9 @@ stdenv.mkDerivation {
     cp ${fontsConf} $fontsConfPath
 
     substituteInPlace $out/bin/startx \
-      --replace "bindir=${xorg.xinit}/bin" "bindir=$out/bin" \
+      --replace "bindir=${xinit}/bin" "bindir=$out/bin" \
       --replace 'defaultserver=${xorg.xorgserver}/bin/X' "defaultserver=$out/bin/Xquartz" \
-      --replace "${xorg.xinit}" "$out" \
+      --replace "${xinit}" "$out" \
       --replace "${xorg.xorgserver}" "$out" \
       --replace "eval xinit" "eval $out/bin/xinit" \
       --replace "sysclientrc=/etc/X11/xinit/xinitrc" "sysclientrc=$out/etc/X11/xinit/xinitrc"
@@ -233,7 +234,7 @@ stdenv.mkDerivation {
     EOF
 
     substituteInPlace $out/etc/X11/xinit/xinitrc \
-      --replace ${xorg.xinit} $out \
+      --replace ${xinit} $out \
       --replace xmodmap ${xorg.xmodmap}/bin/xmodmap \
       --replace xrdb ${xorg.xrdb}/bin/xrdb
 
@@ -252,7 +253,7 @@ stdenv.mkDerivation {
     chmod +x $out/etc/X11/xinit/xinitrc.d/99-quartz-wm.sh
 
     substituteInPlace $out/etc/X11/xinit/privileged_startx.d/20-font_cache \
-      --replace ${xorg.xinit} $out
+      --replace ${xinit} $out
 
     cp ${./font_cache} $out/bin/font_cache
     substituteInPlace $out/bin/font_cache \
