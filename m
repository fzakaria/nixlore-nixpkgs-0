From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] treewide: rename all references to xorg.xprop to xprop
Date: Sat, 10 Jan 2026 21:51:50 +0000
Message-ID: <478832.patch.04193d983424@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/04193d983424ddfe70346736d8fdbc1eb326b7ac
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../networking/remote/citrix-workspace/generic.nix          | 3 ++-
 pkgs/by-name/al/alttab/package.nix                          | 3 ++-
 pkgs/by-name/bu/bumblebee-status/plugins.nix                | 2 +-
 pkgs/by-name/ga/gamescope/package.nix                       | 3 ++-
 pkgs/by-name/in/inxi/package.nix                            | 3 ++-
 pkgs/by-name/ke/keepass/package.nix                         | 4 ++--
 pkgs/by-name/st/steamtinkerlaunch/package.nix               | 3 ++-
 pkgs/by-name/st/stumpish/package.nix                        | 6 +++---
 pkgs/by-name/su/surf/package.nix                            | 4 ++--
 pkgs/by-name/xq/xquartz/package.nix                         | 3 ++-
 pkgs/desktops/gnome/extensions/no-title-bar/default.nix     | 3 ++-
 pkgs/development/haskell-modules/configuration-nix.nix      | 2 +-
 pkgs/development/python-modules/dragonfly/default.nix       | 4 ++--
 13 files changed, 25 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 7eeaef5615ec..df1212b8b564 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -66,6 +66,7 @@
   which,
   woff2,
   xorg,
+  xprop,
   xdpyinfo,
   libxcb,
   zlib,
@@ -225,7 +226,7 @@ stdenv.mkDerivation rec {
     xorg.libXtst
     libxcb
     xdpyinfo
-    xorg.xprop
+    xprop
   ];
 
   installPhase =
diff --git a/pkgs/by-name/al/alttab/package.nix b/pkgs/by-name/al/alttab/package.nix
index b44ef82f08b8..e778b676030d 100644
--- a/pkgs/by-name/al/alttab/package.nix
+++ b/pkgs/by-name/al/alttab/package.nix
@@ -13,6 +13,7 @@
   which,
   xnee,
   xorg,
+  xprop,
   xeyes,
   python3Packages,
 }:
@@ -60,7 +61,7 @@ stdenv.mkDerivation rec {
     which
     xnee
     xeyes
-    xorg.xprop
+    xprop
   ];
 
   meta = {
diff --git a/pkgs/by-name/bu/bumblebee-status/plugins.nix b/pkgs/by-name/bu/bumblebee-status/plugins.nix
index 10cb5a565772..aeefac863c6f 100644
--- a/pkgs/by-name/bu/bumblebee-status/plugins.nix
+++ b/pkgs/by-name/bu/bumblebee-status/plugins.nix
@@ -43,7 +43,7 @@ in
   caffeine.propagatedBuildInputs = [
     pkgs.xdg-utils
     pkgs.xdotool
-    pkgs.xorg.xprop
+    pkgs.xprop
     pkgs.libnotify
   ];
   cmus.propagatedBuildInputs = [ pkgs.cmus ];
diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 756e1fa0ba63..f4bb6ad8088d 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -9,6 +9,7 @@
   ninja,
   cmake,
   xorg,
+  xprop,
   libxcb,
   libdrm,
   libei,
@@ -176,7 +177,7 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram "$out/bin/gamescope" \
       --prefix PATH : ${
         lib.makeBinPath [
-          xorg.xprop
+          xprop
           xorg.xwininfo
         ]
       }
diff --git a/pkgs/by-name/in/inxi/package.nix b/pkgs/by-name/in/inxi/package.nix
index ce49bc17501d..8576ac5c1bb8 100644
--- a/pkgs/by-name/in/inxi/package.nix
+++ b/pkgs/by-name/in/inxi/package.nix
@@ -26,6 +26,7 @@
   withRecommendedDisplayInformationPrograms ? withRecommends,
   mesa-demos,
   xorg,
+  xprop,
   xdpyinfo,
 }:
 
@@ -50,7 +51,7 @@ let
   recommendedDisplayInformationPrograms = lib.optionals withRecommendedDisplayInformationPrograms [
     mesa-demos
     xdpyinfo
-    xorg.xprop
+    xprop
     xorg.xrandr
   ];
   programs = [
diff --git a/pkgs/by-name/ke/keepass/package.nix b/pkgs/by-name/ke/keepass/package.nix
index e889991fbcb6..73a02c9059dd 100644
--- a/pkgs/by-name/ke/keepass/package.nix
+++ b/pkgs/by-name/ke/keepass/package.nix
@@ -8,7 +8,7 @@
   icoutils,
   replaceVars,
   xsel,
-  xorg,
+  xprop,
   xdotool,
   coreutils,
   unixtools,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     (replaceVars ./fix-paths.patch {
       xsel = "${xsel}/bin/xsel";
-      xprop = "${xorg.xprop}/bin/xprop";
+      xprop = "${xprop}/bin/xprop";
       xdotool = "${xdotool}/bin/xdotool";
       uname = "${coreutils}/bin/uname";
       whereis = "${unixtools.whereis}/bin/whereis";
diff --git a/pkgs/by-name/st/steamtinkerlaunch/package.nix b/pkgs/by-name/st/steamtinkerlaunch/package.nix
index edaf53e99a1e..fa22d48a4a3c 100644
--- a/pkgs/by-name/st/steamtinkerlaunch/package.nix
+++ b/pkgs/by-name/st/steamtinkerlaunch/package.nix
@@ -15,6 +15,7 @@
   writeShellApplication,
   xdotool,
   xorg,
+  xprop,
   yad,
 }:
 
@@ -70,7 +71,7 @@ stdenvNoCC.mkDerivation {
           util-linux
           wget
           xdotool
-          xorg.xprop
+          xprop
           xorg.xrandr
           xorg.xwininfo
           yad
diff --git a/pkgs/by-name/st/stumpish/package.nix b/pkgs/by-name/st/stumpish/package.nix
index a6ac190c07d1..9e0876bfd404 100644
--- a/pkgs/by-name/st/stumpish/package.nix
+++ b/pkgs/by-name/st/stumpish/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   gnused,
   ncurses,
-  xorg,
+  xprop,
   rlwrap,
 }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     gnused
-    xorg.xprop
+    xprop
     rlwrap
     ncurses
   ];
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
   patches = [
     (replaceVars ./paths.patch {
       sed = "${gnused}/bin/sed";
-      xprop = "${xorg.xprop}/bin/xprop";
+      xprop = "${xprop}/bin/xprop";
       rlwrap = "${rlwrap}/bin/rlwrap";
       tput = "${ncurses}/bin/tput";
     })
diff --git a/pkgs/by-name/su/surf/package.nix b/pkgs/by-name/su/surf/package.nix
index 471e69f60623..58353944c9d2 100644
--- a/pkgs/by-name/su/surf/package.nix
+++ b/pkgs/by-name/su/surf/package.nix
@@ -12,7 +12,7 @@
   libsoup_2_4,
   # webkitgtk_4_0,
   webkitgtk_4_1,
-  xorg,
+  xprop,
   dmenu,
   findutils,
   gnused,
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
   preFixup =
     let
       depsPath = lib.makeBinPath [
-        xorg.xprop
+        xprop
         dmenu
         findutils
         gnused
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 35399142783e..8f753102061f 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xprop,
   xmodmap,
   xmessage,
   xlsclients,
@@ -185,7 +186,7 @@ let
     xmessage
     xmodmap
     xorg.xpr
-    xorg.xprop
+    xprop
     xorg.xrandr
     xorg.xrdb
     xorg.xrefresh
diff --git a/pkgs/desktops/gnome/extensions/no-title-bar/default.nix b/pkgs/desktops/gnome/extensions/no-title-bar/default.nix
index 499ce79a8ac9..6437a6cd486e 100644
--- a/pkgs/desktops/gnome/extensions/no-title-bar/default.nix
+++ b/pkgs/desktops/gnome/extensions/no-title-bar/default.nix
@@ -6,6 +6,7 @@
   glib,
   gettext,
   xorg,
+  xprop,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,7 +27,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     (replaceVars ./fix-paths.patch {
-      xprop = "${xorg.xprop}/bin/xprop";
+      xprop = "${xprop}/bin/xprop";
       xwininfo = "${xorg.xwininfo}/bin/xwininfo";
     })
   ];
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index ab4dd9a16f82..13e57a676504 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -583,7 +583,7 @@ builtins.intersectAttrs super {
         drv.testDepends or [ ]
         ++ map lib.getBin [
           pkgs.xorg.xorgserver
-          pkgs.xorg.xprop
+          pkgs.xprop
           pkgs.xorg.xrandr
           pkgs.xdummy
           pkgs.xterm
diff --git a/pkgs/development/python-modules/dragonfly/default.nix b/pkgs/development/python-modules/dragonfly/default.nix
index fa672cce0bc4..5ca74c336437 100644
--- a/pkgs/development/python-modules/dragonfly/default.nix
+++ b/pkgs/development/python-modules/dragonfly/default.nix
@@ -19,7 +19,7 @@
   werkzeug,
   wmctrl,
   xdotool,
-  xorg,
+  xprop,
 }:
 
 buildPythonPackage rec {
@@ -39,7 +39,7 @@ buildPythonPackage rec {
       --replace-fail 'xdotool = "xdotool"'${" "}'xdotool = "${xdotool}/bin/xdotool"'
     substituteInPlace dragonfly/windows/x11_window.py \
       --replace-fail 'xdotool = "xdotool"'${" "}'xdotool = "${xdotool}/bin/xdotool"' \
-      --replace-fail 'xprop = "xprop"'${" "}'xprop = "${xorg.xprop}/bin/xprop"' \
+      --replace-fail 'xprop = "xprop"'${" "}'xprop = "${xprop}/bin/xprop"' \
       --replace-fail 'wmctrl = "wmctrl"'${" "}'wmctrl = "${wmctrl}/bin/wmctrl"'
   '';
 
