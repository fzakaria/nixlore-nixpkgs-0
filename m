From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] treewide: rename all references to xorg.xset to xset
Date: Sat, 10 Jan 2026 21:51:56 +0000
Message-ID: <478832.patch.9593a11048cb@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/9593a11048cbb3e97fc18f81bd7ae179ca43542b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ai/airgeddon/package.nix                 | 4 ++--
 pkgs/by-name/be/betterlockscreen/package.nix          | 4 ++--
 pkgs/by-name/bu/bumblebee-status/plugins.nix          | 2 +-
 pkgs/by-name/po/powertop/package.nix                  | 4 ++--
 pkgs/by-name/s0/s0ix-selftest-tool/package.nix        | 4 ++--
 pkgs/by-name/xq/xquartz/package.nix                   | 5 +++--
 pkgs/development/python-modules/py3status/default.nix | 4 ++--
 7 files changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ai/airgeddon/package.nix b/pkgs/by-name/ai/airgeddon/package.nix
index eea9d0258331..40e0c1791439 100644
--- a/pkgs/by-name/ai/airgeddon/package.nix
+++ b/pkgs/by-name/ai/airgeddon/package.nix
@@ -17,7 +17,7 @@
   tmux,
   # X11 Front
   xterm,
-  xorg,
+  xset,
   xdpyinfo,
   # what the author calls "Internals"
   usbutils,
@@ -109,7 +109,7 @@ let
   ]
   ++ lib.optionals supportX11 [
     xterm
-    xorg.xset
+    xset
     xdpyinfo
   ];
 in
diff --git a/pkgs/by-name/be/betterlockscreen/package.nix b/pkgs/by-name/be/betterlockscreen/package.nix
index 154cdba0335d..c1e5b1bbcf0f 100644
--- a/pkgs/by-name/be/betterlockscreen/package.nix
+++ b/pkgs/by-name/be/betterlockscreen/package.nix
@@ -16,7 +16,7 @@
   gnused,
   imagemagick,
   procps,
-  xorg,
+  xset,
   xrandr,
   xdpyinfo,
 }:
@@ -34,7 +34,7 @@ let
     procps
     xdpyinfo
     xrandr
-    xorg.xset
+    xset
   ]
   ++ lib.optionals withDunst [ dunst ];
 in
diff --git a/pkgs/by-name/bu/bumblebee-status/plugins.nix b/pkgs/by-name/bu/bumblebee-status/plugins.nix
index 7b74e876cfea..53e63fc3fc82 100644
--- a/pkgs/by-name/bu/bumblebee-status/plugins.nix
+++ b/pkgs/by-name/bu/bumblebee-status/plugins.nix
@@ -96,7 +96,7 @@ in
   hddtemp = { };
   hostname = { };
   http_status = { };
-  indicator.propagatedBuildInputs = [ pkgs.xorg.xset ];
+  indicator.propagatedBuildInputs = [ pkgs.xset ];
   kernel = { };
   keys = { };
   # python3Packages.xkbgroup is unpackaged
diff --git a/pkgs/by-name/po/powertop/package.nix b/pkgs/by-name/po/powertop/package.nix
index 7c8aafec28e6..4c7550fa4ca7 100644
--- a/pkgs/by-name/po/powertop/package.nix
+++ b/pkgs/by-name/po/powertop/package.nix
@@ -12,7 +12,7 @@
   pkg-config,
   powertop,
   testers,
-  xorg,
+  xset,
   zlib,
 }:
 
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     substituteInPlace src/main.cpp --replace-fail "/sbin/modprobe" "modprobe"
-    substituteInPlace src/calibrate/calibrate.cpp --replace-fail "/usr/bin/xset" "${lib.getExe xorg.xset}"
+    substituteInPlace src/calibrate/calibrate.cpp --replace-fail "/usr/bin/xset" "${lib.getExe xset}"
     substituteInPlace src/tuning/bluetooth.cpp --replace-fail "/usr/bin/hcitool" "hcitool"
   '';
 
diff --git a/pkgs/by-name/s0/s0ix-selftest-tool/package.nix b/pkgs/by-name/s0/s0ix-selftest-tool/package.nix
index 92f8fca93469..cc36bc17e22b 100644
--- a/pkgs/by-name/s0/s0ix-selftest-tool/package.nix
+++ b/pkgs/by-name/s0/s0ix-selftest-tool/package.nix
@@ -14,7 +14,7 @@
   stdenv,
   unstableGitUpdater,
   util-linux,
-  xorg,
+  xset,
   xxd,
 }:
 
@@ -30,7 +30,7 @@ let
     pciutils
     powertop
     util-linux
-    xorg.xset
+    xset
     xxd
   ];
 in
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index c5ec239bcaef..b3b8322fcc94 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xset,
   xsetroot,
   xrefresh,
   xrdb,
@@ -195,7 +196,7 @@ let
     xrandr
     xrdb
     xrefresh
-    xorg.xset
+    xset
     xsetroot
     xorg.xvinfo
     xorg.xwd
@@ -258,7 +259,7 @@ stdenv.mkDerivation {
     cp ${./10-fontdir.sh} $out/etc/X11/xinit/xinitrc.d/10-fontdir.sh
     substituteInPlace $out/etc/X11/xinit/xinitrc.d/10-fontdir.sh \
       --subst-var-by "SYSTEM_FONTS" "${fonts}/share/X11-fonts/" \
-      --subst-var-by "XSET"         "${xorg.xset}/bin/xset"
+      --subst-var-by "XSET"         "${xset}/bin/xset"
 
     cp ${./98-user.sh} $out/etc/X11/xinit/xinitrc.d/98-user.sh
 
diff --git a/pkgs/development/python-modules/py3status/default.nix b/pkgs/development/python-modules/py3status/default.nix
index 0685291652a3..eb2acfbc97c9 100644
--- a/pkgs/development/python-modules/py3status/default.nix
+++ b/pkgs/development/python-modules/py3status/default.nix
@@ -20,7 +20,7 @@
   setuptools,
   tzlocal,
   wrapGAppsHook3,
-  xorg,
+  xset,
   setxkbmap,
   glib,
   gobject-introspection,
@@ -66,7 +66,7 @@ buildPythonPackage rec {
     sed -i -e "s|'free|'${procps}/bin/free|" py3status/modules/sysdata.py
     sed -i -e "s|'sensors|'${lm_sensors}/bin/sensors|" py3status/modules/sysdata.py
     sed -i -e "s|'setxkbmap|'${setxkbmap}/bin/setxkbmap|" py3status/modules/keyboard_layout.py
-    sed -i -e "s|'xset|'${xorg.xset}/bin/xset|" py3status/modules/keyboard_layout.py
+    sed -i -e "s|'xset|'${xset}/bin/xset|" py3status/modules/keyboard_layout.py
   '';
 
   dontWrapGApps = true;
