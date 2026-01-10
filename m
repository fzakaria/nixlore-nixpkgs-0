From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] treewide: rename all references to xorg.xdpyinfo to xdpyinfo
Date: Sat, 10 Jan 2026 21:51:32 +0000
Message-ID: <478832.patch.303ec279aecc@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/303ec279aecc506aa060be8e622c76b375595137
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../networking/remote/citrix-workspace/generic.nix             | 3 ++-
 pkgs/by-name/ai/airgeddon/package.nix                          | 3 ++-
 pkgs/by-name/be/betterlockscreen/package.nix                   | 3 ++-
 pkgs/by-name/in/inxi/package.nix                               | 3 ++-
 pkgs/by-name/x1/x11docker/package.nix                          | 3 ++-
 pkgs/by-name/x1/x11vnc/package.nix                             | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix                            | 3 ++-
 pkgs/development/python-modules/i3ipc/default.nix              | 3 ++-
 pkgs/development/python-modules/pyvirtualdisplay/default.nix   | 3 ++-
 pkgs/development/r-modules/default.nix                         | 2 +-
 10 files changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 7c87d037f735..7eeaef5615ec 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -66,6 +66,7 @@
   which,
   woff2,
   xorg,
+  xdpyinfo,
   libxcb,
   zlib,
 
@@ -223,7 +224,7 @@ stdenv.mkDerivation rec {
     xorg.libXrender
     xorg.libXtst
     libxcb
-    xorg.xdpyinfo
+    xdpyinfo
     xorg.xprop
   ];
 
diff --git a/pkgs/by-name/ai/airgeddon/package.nix b/pkgs/by-name/ai/airgeddon/package.nix
index 0059f1a35707..eea9d0258331 100644
--- a/pkgs/by-name/ai/airgeddon/package.nix
+++ b/pkgs/by-name/ai/airgeddon/package.nix
@@ -18,6 +18,7 @@
   # X11 Front
   xterm,
   xorg,
+  xdpyinfo,
   # what the author calls "Internals"
   usbutils,
   wget,
@@ -109,7 +110,7 @@ let
   ++ lib.optionals supportX11 [
     xterm
     xorg.xset
-    xorg.xdpyinfo
+    xdpyinfo
   ];
 in
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/be/betterlockscreen/package.nix b/pkgs/by-name/be/betterlockscreen/package.nix
index 13d9998fdbb4..98b727e77250 100644
--- a/pkgs/by-name/be/betterlockscreen/package.nix
+++ b/pkgs/by-name/be/betterlockscreen/package.nix
@@ -17,6 +17,7 @@
   imagemagick,
   procps,
   xorg,
+  xdpyinfo,
 }:
 
 let
@@ -30,7 +31,7 @@ let
     gnused
     imagemagick
     procps
-    xorg.xdpyinfo
+    xdpyinfo
     xorg.xrandr
     xorg.xset
   ]
diff --git a/pkgs/by-name/in/inxi/package.nix b/pkgs/by-name/in/inxi/package.nix
index fb1a57a369be..ce49bc17501d 100644
--- a/pkgs/by-name/in/inxi/package.nix
+++ b/pkgs/by-name/in/inxi/package.nix
@@ -26,6 +26,7 @@
   withRecommendedDisplayInformationPrograms ? withRecommends,
   mesa-demos,
   xorg,
+  xdpyinfo,
 }:
 
 let
@@ -48,7 +49,7 @@ let
   ];
   recommendedDisplayInformationPrograms = lib.optionals withRecommendedDisplayInformationPrograms [
     mesa-demos
-    xorg.xdpyinfo
+    xdpyinfo
     xorg.xprop
     xorg.xrandr
   ];
diff --git a/pkgs/by-name/x1/x11docker/package.nix b/pkgs/by-name/x1/x11docker/package.nix
index 4b6b98b9999d..1860b1ad91a7 100644
--- a/pkgs/by-name/x1/x11docker/package.nix
+++ b/pkgs/by-name/x1/x11docker/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   nx-libs,
   xorg,
+  xdpyinfo,
   xauth,
   libxcvt,
   getopt,
@@ -48,7 +49,7 @@ stdenv.mkDerivation {
           mount
           iproute2
           nx-libs
-          xorg.xdpyinfo
+          xdpyinfo
           xorg.xhost
           xorg.xinit
           python3
diff --git a/pkgs/by-name/x1/x11vnc/package.nix b/pkgs/by-name/x1/x11vnc/package.nix
index 685c3ffc3551..5c62a2a0106c 100644
--- a/pkgs/by-name/x1/x11vnc/package.nix
+++ b/pkgs/by-name/x1/x11vnc/package.nix
@@ -6,6 +6,7 @@
   zlib,
   libjpeg,
   xorg,
+  xdpyinfo,
   xauth,
   coreutils,
   libvncserver,
@@ -51,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail '"/bin/su"' '"/run/wrappers/bin/su"' \
         --replace-fail '"/bin/true"' '"${coreutils}/bin/true"'
 
-    sed -i -e '/#!\/bin\/sh/a"PATH=${xorg.xdpyinfo}\/bin:${xauth}\/bin:$PATH\\n"' -e 's|/bin/su|/run/wrappers/bin/su|g' src/ssltools.h
+    sed -i -e '/#!\/bin\/sh/a"PATH=${xdpyinfo}\/bin:${xauth}\/bin:$PATH\\n"' -e 's|/bin/su|/run/wrappers/bin/su|g' src/ssltools.h
 
     # Xdummy script is currently broken, so we avoid building it. This removes everything Xdummy-related from the affected Makefile
     sed -i '/if HAVE_X11/,/endif/d' misc/Makefile.am
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 66b7ce428ec8..a510263641ef 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xdpyinfo,
   xdm,
   xcursorgen,
   xcmsdb,
@@ -151,7 +152,7 @@ let
     xcmsdb
     xcursorgen
     xdm
-    xorg.xdpyinfo
+    xdpyinfo
     xorg.xdriinfo
     xorg.xev
     xorg.xeyes
diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
index 0ce762382a81..5f0cb57b6d21 100644
--- a/pkgs/development/python-modules/i3ipc/default.nix
+++ b/pkgs/development/python-modules/i3ipc/default.nix
@@ -13,6 +13,7 @@
   pytest-xvfb,
   i3,
   xorg,
+  xdpyinfo,
 }:
 
 buildPythonPackage rec {
@@ -52,7 +53,7 @@ buildPythonPackage rec {
     pytest-timeout
     pytest-xvfb
     i3
-    xorg.xdpyinfo
+    xdpyinfo
     xorg.xvfb
   ];
 
diff --git a/pkgs/development/python-modules/pyvirtualdisplay/default.nix b/pkgs/development/python-modules/pyvirtualdisplay/default.nix
index 801e3031b1d0..5f49de0c8037 100644
--- a/pkgs/development/python-modules/pyvirtualdisplay/default.nix
+++ b/pkgs/development/python-modules/pyvirtualdisplay/default.nix
@@ -5,6 +5,7 @@
   fetchPypi,
   replaceVars,
   xorg,
+  xdpyinfo,
   xauth,
 
   # build-system
@@ -35,7 +36,7 @@ buildPythonPackage rec {
   patches = lib.optionals stdenv.hostPlatform.isLinux [
     (replaceVars ./paths.patch {
       xauth = lib.getExe xauth;
-      xdpyinfo = lib.getExe xorg.xdpyinfo;
+      xdpyinfo = lib.getExe xdpyinfo;
     })
   ];
 
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 1606ca8e15b9..654ee24b5cd5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1316,7 +1316,7 @@ let
     gridGraphics = [ pkgs.which ];
     adimpro = with pkgs; [
       which
-      xorg.xdpyinfo
+      xdpyinfo
     ];
     tfevents = [ pkgs.protobuf ];
     rsvg = [ pkgs.librsvg.dev ];
