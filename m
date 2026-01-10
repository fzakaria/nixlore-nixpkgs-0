From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] treewide: rename all references to xorg.xauth to xauth
Date: Sat, 10 Jan 2026 21:51:26 +0000
Message-ID: <478832.patch.1d1e3ba52426@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/1d1e3ba52426a0c94b7c7fb3abeaffb9980d5d9b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 nixos/modules/programs/ssh.nix                              | 2 +-
 nixos/modules/security/pam.nix                              | 2 +-
 nixos/modules/services/display-managers/lemurs.nix          | 2 +-
 nixos/modules/services/display-managers/ly.nix              | 2 +-
 nixos/modules/services/display-managers/sddm.nix            | 2 +-
 nixos/modules/services/networking/ssh/sshd.nix              | 2 +-
 nixos/modules/services/x11/terminal-server.nix              | 2 +-
 pkgs/by-name/sx/sx/package.nix                              | 3 ++-
 pkgs/by-name/ti/tigervnc/package.nix                        | 3 ++-
 pkgs/by-name/x1/x11docker/package.nix                       | 3 ++-
 pkgs/by-name/x1/x11vnc/package.nix                          | 3 ++-
 pkgs/by-name/x2/x2goserver/package.nix                      | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix                         | 3 ++-
 pkgs/by-name/xr/xrdp/package.nix                            | 3 ++-
 pkgs/by-name/xw/xwayland-run/package.nix                    | 6 +++---
 .../development/python-modules/pyvirtualdisplay/default.nix | 3 ++-
 pkgs/development/python-modules/xlib/default.nix            | 3 ++-
 pkgs/tools/admin/turbovnc/default.nix                       | 3 ++-
 18 files changed, 30 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
index 508d1961c770..f56bbe20cd2e 100644
--- a/nixos/modules/programs/ssh.nix
+++ b/nixos/modules/programs/ssh.nix
@@ -356,7 +356,7 @@ in
         "GlobalKnownHostsFile ${builtins.concatStringsSep " " knownHostsFiles}"
       ]
       ++ lib.optional (!config.networking.enableIPv6) "AddressFamily inet"
-      ++ lib.optional cfg.setXAuthLocation "XAuthLocation ${pkgs.xorg.xauth}/bin/xauth"
+      ++ lib.optional cfg.setXAuthLocation "XAuthLocation ${pkgs.xauth}/bin/xauth"
       ++ lib.optional (cfg.forwardX11 != null) "ForwardX11 ${lib.boolToYesNo cfg.forwardX11}"
       ++ lib.optional (
         cfg.pubkeyAcceptedKeyTypes != [ ]
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index 3bcac1371081..8092e3beeba7 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1440,7 +1440,7 @@ let
                 control = "optional";
                 modulePath = "${package}/lib/security/pam_xauth.so";
                 settings = {
-                  xauthpath = "${pkgs.xorg.xauth}/bin/xauth";
+                  xauthpath = "${pkgs.xauth}/bin/xauth";
                   systemuser = 99;
                 };
               }
diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
index fdf9458b6d5c..8d57370c4cb0 100644
--- a/nixos/modules/services/display-managers/lemurs.nix
+++ b/nixos/modules/services/display-managers/lemurs.nix
@@ -87,7 +87,7 @@ in
             system_shell = lib.mkDefault "${pkgs.bash}/bin/bash";
             initial_path = lib.mkDefault "/run/current-system/sw/bin";
             x11 = {
-              xauth_path = lib.mkDefault "${pkgs.xorg.xauth}/bin/xauth";
+              xauth_path = lib.mkDefault "${pkgs.xauth}/bin/xauth";
               xserver_path = lib.mkDefault "${pkgs.xorg.xorgserver}/bin/X";
               xsessions_path = lib.mkDefault "${desktops}/share/xsessions";
               xsetup_path = lib.mkDefault config.services.displayManager.sessionData.wrapper;
diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index d9505c440a43..155e9df5c7d9 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -42,7 +42,7 @@ let
     term_restore_cursor_cmd = "${pkgs.ncurses}/bin/tput cnorm";
     waylandsessions = "${dmcfg.sessionData.desktops}/share/wayland-sessions";
     xsessions = "${dmcfg.sessionData.desktops}/share/xsessions";
-    xauth_cmd = lib.optionalString xcfg.enable "${pkgs.xorg.xauth}/bin/xauth";
+    xauth_cmd = lib.optionalString xcfg.enable "${pkgs.xauth}/bin/xauth";
     x_cmd = lib.optionalString xcfg.enable xserverWrapper;
     setup_cmd = dmcfg.sessionData.wrapper;
   };
diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
index af7600ec5f66..06f5575f312a 100644
--- a/nixos/modules/services/display-managers/sddm.nix
+++ b/nixos/modules/services/display-managers/sddm.nix
@@ -99,7 +99,7 @@ let
       XephyrPath = "${pkgs.xorg.xorgserver.out}/bin/Xephyr";
       SessionCommand = toString dmcfg.sessionData.wrapper;
       SessionDir = "${dmcfg.sessionData.desktops}/share/xsessions";
-      XauthPath = "${pkgs.xorg.xauth}/bin/xauth";
+      XauthPath = "${pkgs.xauth}/bin/xauth";
       DisplayCommand = toString Xsetup;
       DisplayStopCommand = toString Xstop;
       EnableHiDPI = cfg.enableHidpi;
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index f34b8ca2a190..a8f3f2922a51 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -831,7 +831,7 @@ in
             { port, addr, ... }:
             ''ListenAddress ${addr}${lib.optionalString (port != null) (":" + toString port)}''
           ) cfg.listenAddresses
-          ++ lib.optional cfgc.setXAuthLocation "XAuthLocation ${lib.getExe pkgs.xorg.xauth}"
+          ++ lib.optional cfgc.setXAuthLocation "XAuthLocation ${lib.getExe pkgs.xauth}"
           ++ lib.optional cfg.allowSFTP ''Subsystem sftp ${cfg.sftpServerExecutable} ${lib.concatStringsSep " " cfg.sftpFlags}''
           ++ [
             "AuthorizedKeysFile ${toString cfg.authorizedKeysFiles}"
diff --git a/nixos/modules/services/x11/terminal-server.nix b/nixos/modules/services/x11/terminal-server.nix
index 46b6d5a94044..e93ccafe18ca 100644
--- a/nixos/modules/services/x11/terminal-server.nix
+++ b/nixos/modules/services/x11/terminal-server.nix
@@ -33,7 +33,7 @@
         pkgs.gawk
         pkgs.which
         pkgs.openssl
-        pkgs.xorg.xauth
+        pkgs.xauth
         pkgs.net-tools
         pkgs.shadow
         pkgs.procps
diff --git a/pkgs/by-name/sx/sx/package.nix b/pkgs/by-name/sx/sx/package.nix
index 2ba36a610c82..d70acf3a131b 100644
--- a/pkgs/by-name/sx/sx/package.nix
+++ b/pkgs/by-name/sx/sx/package.nix
@@ -6,6 +6,7 @@
   patsh,
   coreutils,
   xorg,
+  xauth,
   nixosTests,
 }:
 
@@ -26,7 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   buildInputs = [
     coreutils # needed for cross
-    xorg.xauth
+    xauth
     xorg.xorgserver
   ];
 
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index 2054db2004f3..6ddb798eef6e 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  xauth,
   libxkbfile,
   libpciaccess,
   xkeyboard_config,
@@ -111,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
             xterm
             xorg.twm
             xorg.xsetroot
-            xorg.xauth
+            xauth
           ]
         }
     ''
diff --git a/pkgs/by-name/x1/x11docker/package.nix b/pkgs/by-name/x1/x11docker/package.nix
index 01712892df1c..4b6b98b9999d 100644
--- a/pkgs/by-name/x1/x11docker/package.nix
+++ b/pkgs/by-name/x1/x11docker/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   nx-libs,
   xorg,
+  xauth,
   libxcvt,
   getopt,
   gnugrep,
@@ -58,7 +59,7 @@ stdenv.mkDerivation {
           xclip
           xpra
           xorg.xrandr
-          xorg.xauth
+          xauth
           weston
           xwayland
         ]
diff --git a/pkgs/by-name/x1/x11vnc/package.nix b/pkgs/by-name/x1/x11vnc/package.nix
index 903076a5762f..685c3ffc3551 100644
--- a/pkgs/by-name/x1/x11vnc/package.nix
+++ b/pkgs/by-name/x1/x11vnc/package.nix
@@ -6,6 +6,7 @@
   zlib,
   libjpeg,
   xorg,
+  xauth,
   coreutils,
   libvncserver,
   autoreconfHook,
@@ -50,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail '"/bin/su"' '"/run/wrappers/bin/su"' \
         --replace-fail '"/bin/true"' '"${coreutils}/bin/true"'
 
-    sed -i -e '/#!\/bin\/sh/a"PATH=${xorg.xdpyinfo}\/bin:${xorg.xauth}\/bin:$PATH\\n"' -e 's|/bin/su|/run/wrappers/bin/su|g' src/ssltools.h
+    sed -i -e '/#!\/bin\/sh/a"PATH=${xorg.xdpyinfo}\/bin:${xauth}\/bin:$PATH\\n"' -e 's|/bin/su|/run/wrappers/bin/su|g' src/ssltools.h
 
     # Xdummy script is currently broken, so we avoid building it. This removes everything Xdummy-related from the affected Makefile
     sed -i '/if HAVE_X11/,/endif/d' misc/Makefile.am
diff --git a/pkgs/by-name/x2/x2goserver/package.nix b/pkgs/by-name/x2/x2goserver/package.nix
index 136c323c8afa..199b14fe801a 100644
--- a/pkgs/by-name/x2/x2goserver/package.nix
+++ b/pkgs/by-name/x2/x2goserver/package.nix
@@ -15,6 +15,7 @@
   gnugrep,
   findutils,
   xorg,
+  xauth,
   setxkbmap,
   net-tools,
   iproute2,
@@ -87,7 +88,7 @@ let
     pwgen
     openssh
     sshfs
-    xorg.xauth
+    xauth
     xorg.xinit
     xorg.xrandr
     xorg.xmodmap
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 14bda90424e4..fea39a90edfb 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xauth,
   x11perf,
   smproxy,
   setxkbmap,
@@ -139,7 +140,7 @@ let
     smproxy
     xorg.twm
     x11perf
-    xorg.xauth
+    xauth
     xorg.xbacklight
     xorg.xclock
     xorg.xcmsdb
diff --git a/pkgs/by-name/xr/xrdp/package.nix b/pkgs/by-name/xr/xrdp/package.nix
index db77a0f8e008..45aed52a4900 100644
--- a/pkgs/by-name/xr/xrdp/package.nix
+++ b/pkgs/by-name/xr/xrdp/package.nix
@@ -18,6 +18,7 @@
   libopus,
   nasm,
   xorg,
+  xauth,
   lame,
   pixman,
   libjpeg_turbo,
@@ -115,7 +116,7 @@ let
     ];
 
     postPatch = ''
-      substituteInPlace sesman/sesexec/xauth.c --replace "xauth -q" "${xorg.xauth}/bin/xauth -q"
+      substituteInPlace sesman/sesexec/xauth.c --replace "xauth -q" "${xauth}/bin/xauth -q"
 
       substituteInPlace configure.ac --replace /usr/include/ ""
     '';
diff --git a/pkgs/by-name/xw/xwayland-run/package.nix b/pkgs/by-name/xw/xwayland-run/package.nix
index 7b3d1e4d3f12..8bd914fe0ced 100644
--- a/pkgs/by-name/xw/xwayland-run/package.nix
+++ b/pkgs/by-name/xw/xwayland-run/package.nix
@@ -5,7 +5,7 @@
   ninja,
   python3,
   weston,
-  xorg,
+  xauth,
   xwayland,
   withCage ? false,
   cage,
@@ -56,7 +56,7 @@ python3.pkgs.buildPythonApplication rec {
       --prefix PATH : ${
         lib.makeBinPath [
           xwayland
-          xorg.xauth
+          xauth
         ]
       }
     wrapProgram $out/bin/xwfb-run \
@@ -65,7 +65,7 @@ python3.pkgs.buildPythonApplication rec {
           compositors
           ++ [
             xwayland
-            xorg.xauth
+            xauth
           ]
         )
       }
diff --git a/pkgs/development/python-modules/pyvirtualdisplay/default.nix b/pkgs/development/python-modules/pyvirtualdisplay/default.nix
index 83a14d52a769..801e3031b1d0 100644
--- a/pkgs/development/python-modules/pyvirtualdisplay/default.nix
+++ b/pkgs/development/python-modules/pyvirtualdisplay/default.nix
@@ -5,6 +5,7 @@
   fetchPypi,
   replaceVars,
   xorg,
+  xauth,
 
   # build-system
   setuptools,
@@ -33,7 +34,7 @@ buildPythonPackage rec {
 
   patches = lib.optionals stdenv.hostPlatform.isLinux [
     (replaceVars ./paths.patch {
-      xauth = lib.getExe xorg.xauth;
+      xauth = lib.getExe xauth;
       xdpyinfo = lib.getExe xorg.xdpyinfo;
     })
   ];
diff --git a/pkgs/development/python-modules/xlib/default.nix b/pkgs/development/python-modules/xlib/default.nix
index 480cfdb0f68e..088e0bca49a4 100644
--- a/pkgs/development/python-modules/xlib/default.nix
+++ b/pkgs/development/python-modules/xlib/default.nix
@@ -7,6 +7,7 @@
   setuptools,
   setuptools-scm,
   xorg,
+  xauth,
   mock,
   pytestCheckHook,
   util-linux,
@@ -38,7 +39,7 @@ buildPythonPackage rec {
     pytestCheckHook
     mock
     util-linux
-    xorg.xauth
+    xauth
     xorg.xvfb
   ];
 
diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index 62b3458e7963..4e9d5e1c915a 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -26,6 +26,7 @@
   xkbcomp,
   xkeyboard_config,
   xorg,
+  xauth,
   pixman,
   libxshmfence,
   libxkbfile,
@@ -146,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath [
           which
           xorg.twm
-          xorg.xauth
+          xauth
           xterm
         ]
       }
