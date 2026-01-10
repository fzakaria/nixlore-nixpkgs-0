From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] treewide: rename all references to xorg.xrandr to xrandr
Date: Sat, 10 Jan 2026 21:51:52 +0000
Message-ID: <478832.patch.d3131b5d91bb@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/d3131b5d91bbf79b139e25e8bd1ae679726e85f5
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 nixos/modules/hardware/video/displaylink.nix                | 2 +-
 nixos/modules/hardware/video/nvidia.nix                     | 6 +++---
 nixos/modules/services/networking/x2goserver.nix            | 2 +-
 .../misc/cubocore-packages/coretoppings/default.nix         | 3 ++-
 .../virtualization/virtualbox/guest-additions/builder.nix   | 3 ++-
 pkgs/applications/window-managers/i3/default.nix            | 4 ++--
 pkgs/build-support/appimage/default.nix                     | 2 +-
 pkgs/by-name/be/betterlockscreen/package.nix                | 3 ++-
 pkgs/by-name/bu/bumblebee-status/plugins.nix                | 6 +++---
 pkgs/by-name/de/densify/package.nix                         | 4 ++--
 pkgs/by-name/gd/gdlauncher-carbon/package.nix               | 5 +++--
 pkgs/by-name/hm/hmcl/package.nix                            | 3 ++-
 pkgs/by-name/in/inxi/package.nix                            | 4 ++--
 pkgs/by-name/lu/lutris/package.nix                          | 2 +-
 pkgs/by-name/mo/modrinth-app/package.nix                    | 3 ++-
 pkgs/by-name/pi/pixinsight/package.nix                      | 3 ++-
 pkgs/by-name/pl/plex-desktop/package.nix                    | 3 ++-
 pkgs/by-name/pl/plex-htpc/package.nix                       | 3 ++-
 pkgs/by-name/st/starsector/package.nix                      | 3 ++-
 pkgs/by-name/st/steamtinkerlaunch/package.nix               | 3 ++-
 pkgs/by-name/x1/x11docker/package.nix                       | 4 ++--
 pkgs/by-name/x2/x2goserver/package.nix                      | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix                         | 3 ++-
 pkgs/development/haskell-modules/configuration-nix.nix      | 2 +-
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix     | 3 ++-
 .../libraries/qt-6/modules/qtwebengine/default.nix          | 3 ++-
 26 files changed, 50 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/hardware/video/displaylink.nix b/nixos/modules/hardware/video/displaylink.nix
index 9433be89b5d5..d8284e85ae45 100644
--- a/nixos/modules/hardware/video/displaylink.nix
+++ b/nixos/modules/hardware/video/displaylink.nix
@@ -35,7 +35,7 @@ in
 
     # make the device available
     services.xserver.displayManager.sessionCommands = ''
-      ${lib.getBin pkgs.xorg.xrandr}/bin/xrandr --setprovideroutputsource 1 0
+      ${lib.getBin pkgs.xrandr}/bin/xrandr --setprovideroutputsource 1 0
     '';
 
     # Those are taken from displaylink-installer.sh and from Arch Linux AUR package.
diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 776d4c23f193..6c4cef174071 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -538,7 +538,7 @@ in
               gpuProviderName =
                 if igpuDriver == "amdgpu" then
                   # find the name of the provider if amdgpu
-                  "`${lib.getExe pkgs.xorg.xrandr} --listproviders | ${lib.getExe pkgs.gnugrep} -i AMD | ${lib.getExe pkgs.gnused} -n 's/^.*name://p'`"
+                  "`${lib.getExe pkgs.xrandr} --listproviders | ${lib.getExe pkgs.gnugrep} -i AMD | ${lib.getExe pkgs.gnused} -n 's/^.*name://p'`"
                 else
                   igpuDriver;
               providerCmdParams =
@@ -548,8 +548,8 @@ in
               (syncCfg.enable || (reverseSyncCfg.enable && reverseSyncCfg.setupCommands.enable))
               ''
                 # Added by nvidia configuration module for Optimus/PRIME.
-                ${lib.getExe pkgs.xorg.xrandr} --setprovideroutputsource ${providerCmdParams}
-                ${lib.getExe pkgs.xorg.xrandr} --auto
+                ${lib.getExe pkgs.xrandr} --setprovideroutputsource ${providerCmdParams}
+                ${lib.getExe pkgs.xrandr} --auto
               '';
 
           environment.etc = {
diff --git a/nixos/modules/services/networking/x2goserver.nix b/nixos/modules/services/networking/x2goserver.nix
index 1eaeddda4dc8..b5b5b4607b8a 100644
--- a/nixos/modules/services/networking/x2goserver.nix
+++ b/nixos/modules/services/networking/x2goserver.nix
@@ -165,7 +165,7 @@ in
         "L+ /usr/local/bin/cp - - - - ${coreutils}/bin/cp"
         "L+ /usr/local/bin/sed - - - - ${gnused}/bin/sed"
         "L+ /usr/local/bin/setsid - - - - ${util-linux}/bin/setsid"
-        "L+ /usr/local/bin/xrandr - - - - ${xorg.xrandr}/bin/xrandr"
+        "L+ /usr/local/bin/xrandr - - - - ${xrandr}/bin/xrandr"
         "L+ /usr/local/bin/xmodmap - - - - ${xmodmap}/bin/xmodmap"
       ];
 
diff --git a/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix b/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
index 8dd246368008..bdde242eae78 100644
--- a/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
@@ -12,6 +12,7 @@
   libdbusmenu,
   playerctl,
   xorg,
+  xrandr,
   xinput,
   iio-sensor-proxy,
   inotify-tools,
@@ -59,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     grim
     wf-recorder
     playerctl
-    xorg.xrandr
+    xrandr
     xinput
     xorg.libXdamage
     iio-sensor-proxy
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
index c89b04605fc4..5d634aa64573 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
@@ -15,6 +15,7 @@
   pkg-config,
   which,
   xorg,
+  xrandr,
   yasm,
   patchelf,
   makeself,
@@ -89,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace ./src/VBox/Additions/common/VBoxGuest/lib/VBoxGuestR3LibDrmClient.cpp --replace-fail /usr/bin/VBoxDRMClient /run/current-system/sw/bin/VBoxDRMClient
     substituteInPlace ./src/VBox/Additions/common/VBoxGuest/lib/VBoxGuestR3LibDrmClient.cpp --replace-fail /usr/bin/VBoxClient /run/current-system/sw/bin/VBoxClient
-    substituteInPlace ./src/VBox/Additions/x11/VBoxClient/display.cpp --replace-fail /usr/X11/bin/xrandr ${xorg.xrandr}/bin/xrandr
+    substituteInPlace ./src/VBox/Additions/x11/VBoxClient/display.cpp --replace-fail /usr/X11/bin/xrandr ${xrandr}/bin/xrandr
     substituteInPlace ./src/VBox/Additions/x11/vboxvideo/Makefile.kmk --replace-fail /usr/include/xorg "${xorg.xorgserver.dev}/include/xorg "
   '';
 
diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
index a414447554d6..d761e7144297 100644
--- a/pkgs/applications/window-managers/i3/default.nix
+++ b/pkgs/applications/window-managers/i3/default.nix
@@ -25,7 +25,7 @@
   xorgserver,
   xvfb-run,
   xdotool,
-  xorg,
+  xrandr,
   setxkbmap,
   which,
   asciidoc,
@@ -108,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     xvfb-run
     xdotool
     setxkbmap
-    xorg.xrandr
+    xrandr
     which
   ];
 
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 5e97b06038e5..8096d2f40296 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -119,7 +119,7 @@ rec {
         gtk3
         bashInteractive
         zenity
-        xorg.xrandr
+        xrandr
         which
         perl
         xdg-user-dirs # flutter desktop apps
diff --git a/pkgs/by-name/be/betterlockscreen/package.nix b/pkgs/by-name/be/betterlockscreen/package.nix
index 98b727e77250..154cdba0335d 100644
--- a/pkgs/by-name/be/betterlockscreen/package.nix
+++ b/pkgs/by-name/be/betterlockscreen/package.nix
@@ -17,6 +17,7 @@
   imagemagick,
   procps,
   xorg,
+  xrandr,
   xdpyinfo,
 }:
 
@@ -32,7 +33,7 @@ let
     imagemagick
     procps
     xdpyinfo
-    xorg.xrandr
+    xrandr
     xorg.xset
   ]
   ++ lib.optionals withDunst [ dunst ];
diff --git a/pkgs/by-name/bu/bumblebee-status/plugins.nix b/pkgs/by-name/bu/bumblebee-status/plugins.nix
index aeefac863c6f..7b74e876cfea 100644
--- a/pkgs/by-name/bu/bumblebee-status/plugins.nix
+++ b/pkgs/by-name/bu/bumblebee-status/plugins.nix
@@ -15,7 +15,7 @@ in
   arandr.propagatedBuildInputs = [
     py.tkinter
     pkgs.arandr
-    pkgs.xorg.xrandr
+    pkgs.xrandr
   ];
   # checkupdates is unpackaged
   # arch-update.propagatedBuildInputs = [checkupdates];
@@ -162,7 +162,7 @@ in
   redshift.propagatedBuildInputs = [ pkgs.redshift ];
   # rofication is unpackaged
   # rofication.propagatedBuildInputs = [rofication];
-  rotation.propagatedBuildInputs = [ pkgs.xorg.xrandr ];
+  rotation.propagatedBuildInputs = [ pkgs.xrandr ];
   rss = { };
   sensors.propagatedBuildInputs = [ pkgs.lm_sensors ];
   sensors2.propagatedBuildInputs = [ pkgs.lm_sensors ];
@@ -205,7 +205,7 @@ in
   weather.propagatedBuildInputs = [ py.requests ];
   xkcd = { };
   # i3 is optional
-  xrandr.propagatedBuildInputs = [ pkgs.xorg.xrandr ];
+  xrandr.propagatedBuildInputs = [ pkgs.xrandr ];
   yubikey.propagatedBuildInputs = [ pkgs.yubico ];
   zpool = { };
 }
diff --git a/pkgs/by-name/de/densify/package.nix b/pkgs/by-name/de/densify/package.nix
index 5affbd4fc99f..4942e420e171 100644
--- a/pkgs/by-name/de/densify/package.nix
+++ b/pkgs/by-name/de/densify/package.nix
@@ -5,7 +5,7 @@
   gtk3,
   gobject-introspection,
   wrapGAppsHook3,
-  xorg,
+  xrandr,
   gnugrep,
   ghostscript,
   libnotify,
@@ -44,7 +44,7 @@ python3Packages.buildPythonApplication rec {
         lib.makeBinPath [
           ghostscript
           gnugrep
-          xorg.xrandr
+          xrandr
           libnotify
         ]
       }"
diff --git a/pkgs/by-name/gd/gdlauncher-carbon/package.nix b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
index a20f7f3ec01e..6a42578f540f 100644
--- a/pkgs/by-name/gd/gdlauncher-carbon/package.nix
+++ b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
@@ -8,6 +8,7 @@
   copyDesktopItems,
   autoPatchelfHook,
   xorg,
+  xrandr,
   libxcb,
   libpulseaudio,
   libGL,
@@ -89,8 +90,8 @@ stdenv.mkDerivation (finalAttrs: {
         # Used for opening directories and URLs in the electron app
         xdg-utils
 
-        # xorg.xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
-        xorg.xrandr
+        # xrandr needed for LWJGL [2.9.2, 3) https://github.com/LWJGL/lwjgl/issues/128
+        xrandr
       ];
     in
     ''
diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index e295cd7fa789..0038fe8504f3 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -24,6 +24,7 @@
     jdk17
   ],
   xorg,
+  xrandr,
   glib,
   libGL,
   glfw,
@@ -177,7 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "-jar $out/lib/hmcl/hmcl-terracotta-patch.jar" \
       --set LD_LIBRARY_PATH ${lib.makeLibraryPath finalAttrs.runtimeDeps} \
       --prefix PATH : "${
-        lib.makeBinPath (minecraftJdks ++ lib.optional stdenv.hostPlatform.isLinux xorg.xrandr)
+        lib.makeBinPath (minecraftJdks ++ lib.optional stdenv.hostPlatform.isLinux xrandr)
       }" \
       --run 'cd $HOME' \
       ''${gappsWrapperArgs[@]}
diff --git a/pkgs/by-name/in/inxi/package.nix b/pkgs/by-name/in/inxi/package.nix
index 8576ac5c1bb8..1ca7af8652f9 100644
--- a/pkgs/by-name/in/inxi/package.nix
+++ b/pkgs/by-name/in/inxi/package.nix
@@ -25,7 +25,7 @@
   pciutils,
   withRecommendedDisplayInformationPrograms ? withRecommends,
   mesa-demos,
-  xorg,
+  xrandr,
   xprop,
   xdpyinfo,
 }:
@@ -52,7 +52,7 @@ let
     mesa-demos
     xdpyinfo
     xprop
-    xorg.xrandr
+    xrandr
   ];
   programs = [
     ps
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 02ee0168bbbb..d0fecac9936a 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -177,7 +177,7 @@ buildFHSEnv {
       flex
 
       # WINE
-      xorg.xrandr
+      xrandr
       perl
       which
       p7zip
diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
index baf52dc3f9c0..b77b7f98c1c8 100644
--- a/pkgs/by-name/mo/modrinth-app/package.nix
+++ b/pkgs/by-name/mo/modrinth-app/package.nix
@@ -26,6 +26,7 @@
   udev,
   wrapGAppsHook3,
   xorg,
+  xrandr,
 }:
 
 symlinkJoin {
@@ -79,7 +80,7 @@ symlinkJoin {
     gappsWrapperArgs+=(
       --prefix PATH : ${lib.makeSearchPath "bin/java" jdks}
       ${lib.optionalString stdenv.hostPlatform.isLinux ''
-        --prefix PATH : ${lib.makeBinPath [ xorg.xrandr ]}
+        --prefix PATH : ${lib.makeBinPath [ xrandr ]}
         --set LD_LIBRARY_PATH $runtimeDependencies
       ''}
     )
diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
index 1a03749c4720..62ba57e61aed 100644
--- a/pkgs/by-name/pi/pixinsight/package.nix
+++ b/pkgs/by-name/pi/pixinsight/package.nix
@@ -28,6 +28,7 @@
   libxkbcommon,
   libxcb,
   xorg,
+  xrandr,
   libxkbfile,
   wayland,
   libudev0-shim,
@@ -153,7 +154,7 @@ let
         libxcb
         xorg.libX11
         xorg.libXdamage
-        xorg.xrandr
+        xrandr
         xorg.libXtst
         xorg.libXcomposite
         xorg.libXext
diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 29ee4fcaa4cb..cfd2aed08924 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  xrandr,
   libxshmfence,
 }:
 let
@@ -77,7 +78,7 @@ let
       xorg.xcbutilkeysyms
       xorg.xcbutilrenderutil
       xorg.xcbutilwm
-      xorg.xrandr
+      xrandr
     ];
 
     strictDeps = true;
diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
index 7ec794e21c31..4de9bff770ea 100644
--- a/pkgs/by-name/pl/plex-htpc/package.nix
+++ b/pkgs/by-name/pl/plex-htpc/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  xrandr,
   libxshmfence,
 }:
 let
@@ -77,7 +78,7 @@ let
       xorg.xcbutilkeysyms
       xorg.xcbutilrenderutil
       xorg.xcbutilwm
-      xorg.xrandr
+      xrandr
     ];
 
     strictDeps = true;
diff --git a/pkgs/by-name/st/starsector/package.nix b/pkgs/by-name/st/starsector/package.nix
index 9a48fdd40c80..04cf92db9101 100644
--- a/pkgs/by-name/st/starsector/package.nix
+++ b/pkgs/by-name/st/starsector/package.nix
@@ -7,6 +7,7 @@
   openjdk17,
   stdenv,
   xorg,
+  xrandr,
   copyDesktopItems,
   makeDesktopItem,
   writeScript,
@@ -65,7 +66,7 @@ stdenv.mkDerivation rec {
       --prefix PATH : ${
         lib.makeBinPath [
           openjdk
-          xorg.xrandr
+          xrandr
         ]
       } \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs} \
diff --git a/pkgs/by-name/st/steamtinkerlaunch/package.nix b/pkgs/by-name/st/steamtinkerlaunch/package.nix
index fa22d48a4a3c..3bb273eb1481 100644
--- a/pkgs/by-name/st/steamtinkerlaunch/package.nix
+++ b/pkgs/by-name/st/steamtinkerlaunch/package.nix
@@ -15,6 +15,7 @@
   writeShellApplication,
   xdotool,
   xorg,
+  xrandr,
   xprop,
   yad,
 }:
@@ -72,7 +73,7 @@ stdenvNoCC.mkDerivation {
           wget
           xdotool
           xprop
-          xorg.xrandr
+          xrandr
           xorg.xwininfo
           yad
         ];
diff --git a/pkgs/by-name/x1/x11docker/package.nix b/pkgs/by-name/x1/x11docker/package.nix
index a0e651b4b217..b7a21a2fdeec 100644
--- a/pkgs/by-name/x1/x11docker/package.nix
+++ b/pkgs/by-name/x1/x11docker/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   nx-libs,
-  xorg,
+  xrandr,
   xinit,
   xhost,
   xdpyinfo,
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
           xdotool
           xclip
           xpra
-          xorg.xrandr
+          xrandr
           xauth
           weston
           xwayland
diff --git a/pkgs/by-name/x2/x2goserver/package.nix b/pkgs/by-name/x2/x2goserver/package.nix
index 11025444c5f0..2382d8aad3a9 100644
--- a/pkgs/by-name/x2/x2goserver/package.nix
+++ b/pkgs/by-name/x2/x2goserver/package.nix
@@ -15,6 +15,7 @@
   gnugrep,
   findutils,
   xorg,
+  xrandr,
   xmodmap,
   xkbcomp,
   xinit,
@@ -93,7 +94,7 @@ let
     sshfs
     xauth
     xinit
-    xorg.xrandr
+    xrandr
     xmodmap
     xorg.xwininfo
     xorg.fontutil
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index aed4f8ea0b48..93e7287a9c69 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xrandr,
   xpr,
   xprop,
   xmodmap,
@@ -188,7 +189,7 @@ let
     xmodmap
     xpr
     xprop
-    xorg.xrandr
+    xrandr
     xorg.xrdb
     xorg.xrefresh
     xorg.xset
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 13e57a676504..59d514fb1616 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -584,7 +584,7 @@ builtins.intersectAttrs super {
         ++ map lib.getBin [
           pkgs.xorg.xorgserver
           pkgs.xprop
-          pkgs.xorg.xrandr
+          pkgs.xrandr
           pkgs.xdummy
           pkgs.xterm
           pkgs.dbus
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 86262bf3e815..1efc6d31a029 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -21,6 +21,7 @@
   pkgsBuildBuild,
 
   xorg,
+  xrandr,
   libxkbfile,
   libpciaccess,
   libXcursor,
@@ -379,7 +380,7 @@ qtModule (
       pciutils
 
       # X11 libs
-      xorg.xrandr
+      xrandr
       libXScrnSaver
       libXcursor
       libXrandr
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index abdc1b8c25ec..71c9893734bc 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -16,6 +16,7 @@
   which,
   nodejs,
   xorg,
+  xrandr,
   libxkbfile,
   libpciaccess,
   libXcursor,
@@ -256,7 +257,7 @@ qtModule {
     pciutils
 
     # X11 libs
-    xorg.xrandr
+    xrandr
     libXScrnSaver
     libXcursor
     libXrandr
