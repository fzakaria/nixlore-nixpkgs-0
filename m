From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] treewide: rename all references to xorg.xwininfo to xwininfo
Date: Sat, 10 Jan 2026 21:52:01 +0000
Message-ID: <478832.patch.91019056e6f8@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/91019056e6f85e6ef57380bc9e7a4f0b2f894001
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 nixos/modules/testing/test-instrumentation.nix          | 2 +-
 nixos/tests/qtile/default.nix                           | 2 +-
 nixos/tests/tigervnc.nix                                | 2 +-
 pkgs/applications/editors/vim/plugins/overrides.nix     | 4 ++--
 pkgs/by-name/by/byzanz/package.nix                      | 3 ++-
 pkgs/by-name/ga/gamescope/package.nix                   | 3 ++-
 pkgs/by-name/st/steamtinkerlaunch/package.nix           | 4 ++--
 pkgs/by-name/tv/tvbrowser/test.nix                      | 4 ++--
 pkgs/by-name/x2/x2goserver/package.nix                  | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix                     | 3 ++-
 pkgs/by-name/xs/xscast/package.nix                      | 4 ++--
 pkgs/by-name/zo/zoom-us/test.nix                        | 4 ++--
 pkgs/desktops/gnome/extensions/no-title-bar/default.nix | 4 ++--
 13 files changed, 23 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index dce59a0a93b7..0a16df3dafd6 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -214,7 +214,7 @@ in
     ];
 
     # `xwininfo' is used by the test driver to query open windows.
-    environment.systemPackages = [ pkgs.xorg.xwininfo ];
+    environment.systemPackages = [ pkgs.xwininfo ];
 
     # Log everything to the serial console.
     services.journald.extraConfig = ''
diff --git a/nixos/tests/qtile/default.nix b/nixos/tests/qtile/default.nix
index dbed96c2f7d9..7c51754d550e 100644
--- a/nixos/tests/qtile/default.nix
+++ b/nixos/tests/qtile/default.nix
@@ -37,7 +37,7 @@
 
       environment.systemPackages = [
         pkgs.kitty
-        pkgs.xorg.xwininfo
+        pkgs.xwininfo
       ];
     };
 
diff --git a/nixos/tests/tigervnc.nix b/nixos/tests/tigervnc.nix
index 4774198f5b14..9ef3d3883a78 100644
--- a/nixos/tests/tigervnc.nix
+++ b/nixos/tests/tigervnc.nix
@@ -17,7 +17,7 @@ makeTest {
       {
         environment.systemPackages = with pkgs; [
           tigervnc # for Xvnc
-          xorg.xwininfo
+          xwininfo
           imagemagickBig # for display with working label: support
         ];
         networking.firewall.allowedTCPPorts = [ 5901 ];
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index fcbab1410c7e..f6ca84e98ddb 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -48,7 +48,7 @@
   xdg-utils,
   xdotool,
   xkb-switch,
-  xorg,
+  xwininfo,
   xxd,
   ycmd,
   zathura,
@@ -3361,7 +3361,7 @@ assertNoAdditions {
     postPatch = ''
       substituteInPlace lua/stylish/common/mouse_hover_handler.lua --replace-fail xdotool ${xdotool}/bin/xdotool
       substituteInPlace lua/stylish/components/menu.lua --replace-fail xdotool ${xdotool}/bin/xdotool
-      substituteInPlace lua/stylish/components/menu.lua --replace-fail xwininfo ${xorg.xwininfo}/bin/xwininfo
+      substituteInPlace lua/stylish/components/menu.lua --replace-fail xwininfo ${xwininfo}/bin/xwininfo
     '';
   };
 
diff --git a/pkgs/by-name/by/byzanz/package.nix b/pkgs/by-name/by/byzanz/package.nix
index 9c4ac245201b..f124dda04f77 100644
--- a/pkgs/by-name/by/byzanz/package.nix
+++ b/pkgs/by-name/by/byzanz/package.nix
@@ -14,6 +14,7 @@
   pkg-config,
   which,
   xorg,
+  xwininfo,
 }:
 
 stdenv.mkDerivation {
@@ -57,7 +58,7 @@ stdenv.mkDerivation {
     libtool
     cairo
     gtk3
-    xorg.xwininfo
+    xwininfo
     xorg.libXdamage
   ]
   ++ (with gst_all_1; [
diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index f4bb6ad8088d..5391c9ea862c 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -9,6 +9,7 @@
   ninja,
   cmake,
   xorg,
+  xwininfo,
   xprop,
   libxcb,
   libdrm,
@@ -178,7 +179,7 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : ${
         lib.makeBinPath [
           xprop
-          xorg.xwininfo
+          xwininfo
         ]
       }
 
diff --git a/pkgs/by-name/st/steamtinkerlaunch/package.nix b/pkgs/by-name/st/steamtinkerlaunch/package.nix
index 3bb273eb1481..b70c3f0ad5d9 100644
--- a/pkgs/by-name/st/steamtinkerlaunch/package.nix
+++ b/pkgs/by-name/st/steamtinkerlaunch/package.nix
@@ -14,7 +14,7 @@
   wget,
   writeShellApplication,
   xdotool,
-  xorg,
+  xwininfo,
   xrandr,
   xprop,
   yad,
@@ -74,7 +74,7 @@ stdenvNoCC.mkDerivation {
           xdotool
           xprop
           xrandr
-          xorg.xwininfo
+          xwininfo
           yad
         ];
         name = "stl-head";
diff --git a/pkgs/by-name/tv/tvbrowser/test.nix b/pkgs/by-name/tv/tvbrowser/test.nix
index d7dc2033f6c5..9948e6c86fac 100644
--- a/pkgs/by-name/tv/tvbrowser/test.nix
+++ b/pkgs/by-name/tv/tvbrowser/test.nix
@@ -4,14 +4,14 @@
   tvbrowser,
   runCommand,
   writeShellApplication,
-  xorg,
+  xwininfo,
 }:
 
 let
   testScript = writeShellApplication {
     name = "tvbrowser-test-script";
     runtimeInputs = [
-      xorg.xwininfo
+      xwininfo
       tvbrowser
     ];
     text = ''
diff --git a/pkgs/by-name/x2/x2goserver/package.nix b/pkgs/by-name/x2/x2goserver/package.nix
index 2382d8aad3a9..d6fe3c3106d8 100644
--- a/pkgs/by-name/x2/x2goserver/package.nix
+++ b/pkgs/by-name/x2/x2goserver/package.nix
@@ -15,6 +15,7 @@
   gnugrep,
   findutils,
   xorg,
+  xwininfo,
   xrandr,
   xmodmap,
   xkbcomp,
@@ -96,7 +97,7 @@ let
     xinit
     xrandr
     xmodmap
-    xorg.xwininfo
+    xwininfo
     xorg.fontutil
     xkbcomp
     setxkbmap
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 3cea510beed6..a04e1625a763 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xwininfo,
   xwd,
   xvinfo,
   xset,
@@ -202,7 +203,7 @@ let
     xsetroot
     xvinfo
     xwd
-    xorg.xwininfo
+    xwininfo
     xorg.xwud
   ];
 in
diff --git a/pkgs/by-name/xs/xscast/package.nix b/pkgs/by-name/xs/xscast/package.nix
index 7de0c50a1435..f84c1d04029e 100644
--- a/pkgs/by-name/xs/xscast/package.nix
+++ b/pkgs/by-name/xs/xscast/package.nix
@@ -6,7 +6,7 @@
   ffmpeg,
   imagemagick,
   dzen2,
-  xorg,
+  xwininfo,
   xmodmap,
   xinput,
 }:
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
         lib.makeBinPath [
           ffmpeg
           dzen2
-          xorg.xwininfo
+          xwininfo
           xinput
           xmodmap
           imagemagick
diff --git a/pkgs/by-name/zo/zoom-us/test.nix b/pkgs/by-name/zo/zoom-us/test.nix
index ecfc2170f91c..57cc2047312f 100644
--- a/pkgs/by-name/zo/zoom-us/test.nix
+++ b/pkgs/by-name/zo/zoom-us/test.nix
@@ -4,14 +4,14 @@
   zoom-us,
   runCommand,
   writeShellApplication,
-  xorg,
+  xwininfo,
 }:
 
 let
   testScript = writeShellApplication {
     name = "zoom-us-test-script";
     runtimeInputs = [
-      xorg.xwininfo
+      xwininfo
       zoom-us
     ];
     text = ''
diff --git a/pkgs/desktops/gnome/extensions/no-title-bar/default.nix b/pkgs/desktops/gnome/extensions/no-title-bar/default.nix
index 6437a6cd486e..8571b0ac462b 100644
--- a/pkgs/desktops/gnome/extensions/no-title-bar/default.nix
+++ b/pkgs/desktops/gnome/extensions/no-title-bar/default.nix
@@ -5,7 +5,7 @@
   replaceVars,
   glib,
   gettext,
-  xorg,
+  xwininfo,
   xprop,
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   patches = [
     (replaceVars ./fix-paths.patch {
       xprop = "${xprop}/bin/xprop";
-      xwininfo = "${xorg.xwininfo}/bin/xwininfo";
+      xwininfo = "${xwininfo}/bin/xwininfo";
     })
   ];
 
