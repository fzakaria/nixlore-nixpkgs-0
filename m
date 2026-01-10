From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] treewide: manual xorg namespace cleanup
Date: Sat, 10 Jan 2026 21:51:04 +0000
Message-ID: <478832.patch.76df413689cc@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/76df413689ccf1212ca3bf9f0c8ac845a84cab07
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm doing all other cleanup with a script, so anthing that
would break my script will be done in this commit

this shouldn't create any rebuilds
---
 nixos/modules/config/fonts/fontdir.nix        |   2 +-
 .../services/x11/display-managers/default.nix |  13 +-
 nixos/modules/services/x11/xserver.nix        | 161 +++++++++++-------
 nixos/modules/virtualisation/vmware-guest.nix |   3 +-
 pkgs/by-name/ah/ahk_x11/package.nix           |  20 +--
 pkgs/by-name/ar/arphic-ukai/package.nix       |   3 +-
 pkgs/by-name/ar/arphic-uming/package.nix      |   3 +-
 pkgs/by-name/be/beon/package.nix              |   3 +-
 pkgs/by-name/cd/cdesktopenv/package.nix       |   4 +-
 pkgs/by-name/ch/cherry/package.nix            |   2 +-
 pkgs/by-name/do/dosemu_fonts/package.nix      |   3 +-
 pkgs/by-name/fe/feather-tk/package.nix        |   4 +-
 pkgs/by-name/fx/fxlinuxprintutil/package.nix  |   6 +-
 pkgs/by-name/gd/gdm/package.nix               |   6 +-
 pkgs/by-name/ic/icewm/package.nix             |   4 +-
 pkgs/by-name/ne/nethack/package.nix           |   6 +-
 pkgs/by-name/pl/plplot/package.nix            |   6 +-
 .../by-name/qu/quartus-prime-lite/package.nix |   4 +-
 pkgs/by-name/uw/uw-ttyp0/package.nix          |   2 +-
 pkgs/by-name/vi/vintagestory/package.nix      |   1 -
 .../wi/windowmaker/dockapps/libdockapp.nix    |   4 +-
 pkgs/by-name/x3/x3270/package.nix             |   4 +-
 pkgs/by-name/xp/xpra/package.nix              |   9 +-
 pkgs/by-name/xq/xquartz/package.nix           |  18 +-
 pkgs/by-name/xq/xquartz/system-fonts.nix      |   9 +-
 .../community-edition/buildGraalvm.nix        |  22 ++-
 .../python-modules/pythonocc-core/default.nix |  16 +-
 .../python-modules/ueberzug/default.nix       |   8 +-
 pkgs/tools/graphics/graphviz/default.nix      |   3 +-
 pkgs/tools/graphics/mangohud/default.nix      |   6 +-
 pkgs/top-level/emacs-packages.nix             |   2 +-
 pkgs/top-level/python-packages.nix            |  17 +-
 32 files changed, 215 insertions(+), 159 deletions(-)

diff --git a/nixos/modules/config/fonts/fontdir.nix b/nixos/modules/config/fonts/fontdir.nix
index c0ca9d1b537a..3bfedde1eca0 100644
--- a/nixos/modules/config/fonts/fontdir.nix
+++ b/nixos/modules/config/fonts/fontdir.nix
@@ -20,7 +20,7 @@ let
         nativeBuildInputs = [
           gzip
           xorg.mkfontscale
-          xorg.mkfontdir
+          xorg.mkfontscale
         ];
       }
       ''
diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index a9397f40c009..d4f222543119 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -24,7 +24,6 @@ let
     ;
 
   cfg = config.services.xserver;
-  xorg = pkgs.xorg;
 
   fontconfig = config.fonts.fontconfig;
   xresourcesXft = pkgs.writeText "Xresources-Xft" ''
@@ -90,11 +89,11 @@ let
     ''}
 
     # Load X defaults. This should probably be safe on wayland too.
-    ${xorg.xrdb}/bin/xrdb -merge ${xresourcesXft}
+    ${pkgs.xrdb}/bin/xrdb -merge ${xresourcesXft}
     if test -e ~/.Xresources; then
-        ${xorg.xrdb}/bin/xrdb -merge ~/.Xresources
+        ${pkgs.xrdb}/bin/xrdb -merge ~/.Xresources
     elif test -e ~/.Xdefaults; then
-        ${xorg.xrdb}/bin/xrdb -merge ~/.Xdefaults
+        ${pkgs.xrdb}/bin/xrdb -merge ~/.Xdefaults
     fi
 
     # Import environment variables into the systemd user environment.
@@ -147,8 +146,8 @@ in
 
       xauthBin = mkOption {
         internal = true;
-        default = "${xorg.xauth}/bin/xauth";
-        defaultText = literalExpression ''"''${pkgs.xorg.xauth}/bin/xauth"'';
+        default = "${pkgs.xauth}/bin/xauth";
+        defaultText = literalExpression ''"''${pkgs.xauth}/bin/xauth"'';
         description = "Path to the {command}`xauth` program used by display managers.";
       };
 
@@ -236,7 +235,7 @@ in
   config = {
     services.displayManager.sessionData.wrapper = xsessionWrapper;
 
-    services.xserver.displayManager.xserverBin = "${xorg.xorgserver.out}/bin/X";
+    services.xserver.displayManager.xserverBin = "${pkgs.xorg-server.out}/bin/X";
 
     services.xserver.displayManager.importedVariables = [
       # This is required by user units using the session bus.
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 33343b5b54fd..62ff83a437ac 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -9,28 +9,86 @@
 with lib;
 
 let
-
   # Abbreviations.
   cfg = config.services.xserver;
-  xorg = pkgs.xorg;
+
+  knownVideoDriverPackages = {
+    inherit (pkgs)
+      xf86-video-amdgpu
+      xf86-video-apm
+      xf86-video-ark
+      xf86-video-ast
+      xf86-video-ati
+      xf86-video-chips
+      xf86-video-cirrus
+      xf86-video-dummy
+      xf86-video-fbdev
+      xf86-video-geode
+      xf86-video-i128
+      xf86-video-i740
+      xf86-video-intel
+      xf86-video-mga
+      xf86-video-neomagic
+      xf86_video_nested
+      xf86-video-nouveau
+      xf86-video-nv
+      xf86-video-omap
+      xf86-video-openchrome
+      xf86-video-qxl
+      xf86-video-r128
+      xf86-video-s3virge
+      xf86-video-savage
+      xf86-video-siliconmotion
+      xf86-video-sis
+      xf86-video-sisusb
+      xf86-video-suncg6
+      xf86-video-sunffb
+      xf86-video-sunleo
+      xf86-video-tdfx
+      xf86-video-trident
+      xf86-video-v4l
+      xf86-video-vbox
+      xf86-video-vesa
+      xf86-video-vmware
+      xf86-video-voodoo
+      ;
+  };
 
   # Map video driver names to driver packages. FIXME: move into card-specific modules.
-  knownVideoDrivers = {
-    # Alias so people can keep using "virtualbox" instead of "vboxvideo".
-    virtualbox = {
-      modules = [ xorg.xf86videovboxvideo ];
-      driverName = "vboxvideo";
-    };
+  videoDrivers =
+    mapAttrs' (name: value: rec {
+      name = removePrefix "xf86-video-" value.pname;
+      value = {
+        modules = value;
+      };
+    }) knownVideoDriverPackages
+    // {
+      vbox = {
+        driverName = "vboxvideo";
+        modules = [ knownVideoDriverPackages.xf86-video-vbox ];
+      };
 
-    # Alias so that "radeon" uses the xf86-video-ati driver.
-    radeon = {
-      modules = [ xorg.xf86videoati ];
-      driverName = "ati";
-    };
+      # Alias so people can keep using "virtualbox" instead of "vboxvideo".
+      virtualbox = {
+        modules = [ pkgs.xf86-video-vbox ];
+        driverName = "vboxvideo";
+      };
 
-    # modesetting does not have a xf86videomodesetting package as it is included in xorgserver
-    modesetting = { };
-  };
+      # Alias so people can keep using "vboxvideo" instead of "vbox".
+      vboxvideo = {
+        modules = [ pkgs.xf86-video-vbox ];
+        driverName = "vboxvideo";
+      };
+
+      # Alias so that "radeon" uses the xf86-video-ati driver.
+      radeon = {
+        modules = [ pkgs.xf86-video-ati ];
+        driverName = "ati";
+      };
+
+      # modesetting does not have a xf86-video-modesetting package as it is included in xorg-server
+      modesetting = { };
+    };
 
   fontsForXServer =
     config.fonts.packages
@@ -42,8 +100,8 @@ let
     # old non-fontconfig applications.  (Possibly this could be done
     # better using a fontconfig rule.)
     [
-      pkgs.xorg.fontadobe100dpi
-      pkgs.xorg.fontadobe75dpi
+      pkgs.font-adobe-100dpi
+      pkgs.font-adobe-75dpi
     ];
 
   xrandrOptions = {
@@ -165,7 +223,7 @@ let
   # If not running a fancy desktop environment, the cursor is likely set to
   # the default `cursor.pcf` bitmap font. This is 17px wide, so it's very
   # small and almost invisible on 4K displays.
-  fontcursormisc_hidpi = pkgs.xorg.fontxfree86type1.overrideAttrs (
+  fontcursormisc_hidpi = pkgs.font-xfree86-type1.overrideAttrs (
     old:
     let
       # The scaling constant is 230/96: the scalable `left_ptr` glyph at
@@ -399,19 +457,11 @@ in
           "nvidia"
           "amdgpu"
         ];
-        # TODO(@oxij): think how to easily add the rest, like those nvidia things
-        relatedPackages = concatLists (
-          mapAttrsToList (
-            n: v:
-            optional (hasPrefix "xf86video" n) {
-              path = [
-                "xorg"
-                n
-              ];
-              title = removePrefix "xf86video" n;
-            }
-          ) pkgs.xorg
-        );
+        relatedPackages = mapAttrsToList (name: value: {
+          path = [ name ];
+          title = removePrefix "xf86-video-" value.pname;
+        }) knownVideoDriverPackages;
+
         description = ''
           The names of the video drivers the configuration
           supports. They will be tried in order until one that
@@ -775,23 +825,18 @@ in
     services.xserver.videoDrivers = mkIf (cfg.videoDriver != null) [ cfg.videoDriver ];
 
     # FIXME: somehow check for unknown driver names.
-    services.xserver.drivers = flip concatMap cfg.videoDrivers (
+    services.xserver.drivers = concatMap (
       name:
-      let
-        driver = attrByPath [ name ] (
-          if xorg ? ${"xf86video" + name} then { modules = [ xorg.${"xf86video" + name} ]; } else null
-        ) knownVideoDrivers;
-      in
-      optional (driver != null) (
+      lib.optional (videoDrivers ? name) (
         {
           inherit name;
           modules = [ ];
           driverName = name;
           display = true;
         }
-        // driver
+        // videoDrivers.${name}
       )
-    );
+    ) cfg.videoDrivers;
 
     assertions = [
       (
@@ -825,27 +870,27 @@ in
           cfgPath = "X11/xorg.conf.d/10-evdev.conf";
         in
         {
-          ${cfgPath}.source = xorg.xf86inputevdev.out + "/share/" + cfgPath;
+          ${cfgPath}.source = xf86-input-evdev.out + "/share/" + cfgPath;
         }
       );
 
     environment.systemPackages =
       utils.removePackagesByName [
-        xorg.xorgserver.out
-        xorg.xrandr
-        xorg.xrdb
-        xorg.setxkbmap
-        xorg.iceauth # required for KDE applications (it's called by dcopserver)
-        xorg.xlsclients
-        xorg.xset
-        xorg.xsetroot
-        xorg.xinput
-        xorg.xprop
-        xorg.xauth
+        pkgs.xorg-server.out
+        pkgs.xrandr
+        pkgs.xrdb
+        pkgs.setxkbmap
+        pkgs.iceauth # required for KDE applications (it's called by dcopserver)
+        pkgs.xlsclients
+        pkgs.xset
+        pkgs.xsetroot
+        pkgs.xinput
+        pkgs.xprop
+        pkgs.xauth
         pkgs.xterm
-        xorg.xf86inputevdev.out # get evdev.4 man page
+        pkgs.xf86-input-evdev.out # get evdev.4 man page
       ] config.services.xserver.excludePackages
-      ++ optional (elem "virtualbox" cfg.videoDrivers) xorg.xrefresh;
+      ++ optional (elem "virtualbox" cfg.videoDrivers) pkgs.xrefresh;
 
     environment.pathsToLink = [ "/share/X11" ];
 
@@ -894,8 +939,8 @@ in
     ++ optional cfg.terminateOnReset "-terminate";
 
     services.xserver.modules = concatLists (catAttrs "modules" cfg.drivers) ++ [
-      xorg.xorgserver.out
-      xorg.xf86inputevdev.out
+      pkgs.xorg-server.out
+      pkgs.xf86-input-evdev.out
     ];
 
     system.checks = singleton (
@@ -1020,7 +1065,7 @@ in
     '';
 
     fonts.packages = [
-      (if cfg.upscaleDefaultCursor then fontcursormisc_hidpi else pkgs.xorg.fontcursormisc)
+      (if cfg.upscaleDefaultCursor then fontcursormisc_hidpi else pkgs.font-cursor-misc)
       pkgs.font-misc-misc
       pkgs.font-alias
     ];
diff --git a/nixos/modules/virtualisation/vmware-guest.nix b/nixos/modules/virtualisation/vmware-guest.nix
index 74dc7d4156a8..2281de15b79a 100644
--- a/nixos/modules/virtualisation/vmware-guest.nix
+++ b/nixos/modules/virtualisation/vmware-guest.nix
@@ -18,7 +18,6 @@ let
     types
     ;
   cfg = config.virtualisation.vmware.guest;
-  xf86inputvmmouse = pkgs.xorg.xf86inputvmmouse;
 in
 {
   imports = [
@@ -94,7 +93,7 @@ in
     environment.etc.vmware-tools.source = "${cfg.package}/etc/vmware-tools/*";
 
     services.xserver = mkIf (!cfg.headless) {
-      modules = optionals pkgs.stdenv.hostPlatform.isx86 [ xf86inputvmmouse ];
+      modules = optionals pkgs.stdenv.hostPlatform.isx86 [ pkgs.xf86-input-vmmouse ];
 
       config = optionalString (pkgs.stdenv.hostPlatform.isx86) ''
         Section "InputClass"
diff --git a/pkgs/by-name/ah/ahk_x11/package.nix b/pkgs/by-name/ah/ahk_x11/package.nix
index d426783ec477..ce7d81777268 100644
--- a/pkgs/by-name/ah/ahk_x11/package.nix
+++ b/pkgs/by-name/ah/ahk_x11/package.nix
@@ -5,7 +5,10 @@
   copyDesktopItems,
   gtk3,
   libxkbcommon,
-  xorg,
+  libxinerama,
+  libxtst,
+  libxext,
+  libxi,
   libnotify,
   gobject-introspection, # needed to build gi-crystal
   openbox,
@@ -22,13 +25,6 @@ let
   pname = "ahk_x11";
   version = "1.0.7";
 
-  inherit (xorg)
-    libXinerama
-    libXtst
-    libXext
-    libXi
-    ;
-
 in
 crystal.buildCrystalPackage {
   inherit pname version;
@@ -75,10 +71,10 @@ crystal.buildCrystalPackage {
   buildInputs = [
     gtk3
     libxkbcommon
-    libXinerama
-    libXtst
-    libXext
-    libXi
+    libxinerama
+    libxtst
+    libxext
+    libxi
     libnotify
   ];
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ar/arphic-ukai/package.nix b/pkgs/by-name/ar/arphic-ukai/package.nix
index c4addb593b51..f3dee81b3721 100644
--- a/pkgs/by-name/ar/arphic-ukai/package.nix
+++ b/pkgs/by-name/ar/arphic-ukai/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  mkfontdir,
   mkfontscale,
 }:
 
@@ -17,7 +16,7 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [
     mkfontscale
-    mkfontdir
+    mkfontscale
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/ar/arphic-uming/package.nix b/pkgs/by-name/ar/arphic-uming/package.nix
index 942b157f7f26..aca7e5d18e0a 100644
--- a/pkgs/by-name/ar/arphic-uming/package.nix
+++ b/pkgs/by-name/ar/arphic-uming/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  mkfontdir,
   mkfontscale,
 }:
 
@@ -17,7 +16,7 @@ stdenvNoCC.mkDerivation rec {
 
   nativeBuildInputs = [
     mkfontscale
-    mkfontdir
+    mkfontscale
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/be/beon/package.nix b/pkgs/by-name/be/beon/package.nix
index 068ae8da78a9..13559a48b7df 100644
--- a/pkgs/by-name/be/beon/package.nix
+++ b/pkgs/by-name/be/beon/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  mkfontdir,
   mkfontscale,
 }:
 
@@ -19,7 +18,7 @@ stdenvNoCC.mkDerivation {
 
   nativeBuildInputs = [
     mkfontscale
-    mkfontdir
+    mkfontscale
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index 236033814bcc..0581372bd563 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -19,7 +19,7 @@
   libXScrnSaver,
   bdftopcf,
   ncompress,
-  mkfontdir,
+  mkfontscale,
   tcl,
   libXaw,
   libxcrypt,
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
     makeWrapper
     autoreconfHook
     bdftopcf
-    mkfontdir
+    mkfontscale
     xset
     xrdb
     opensp
diff --git a/pkgs/by-name/ch/cherry/package.nix b/pkgs/by-name/ch/cherry/package.nix
index 55f778cc7372..7b7e3406b76b 100644
--- a/pkgs/by-name/ch/cherry/package.nix
+++ b/pkgs/by-name/ch/cherry/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     xorg.fonttosfnt
-    xorg.mkfontdir
+    xorg.mkfontscale
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/do/dosemu_fonts/package.nix b/pkgs/by-name/do/dosemu_fonts/package.nix
index 8b568e3efd6c..8c64ee3804e8 100644
--- a/pkgs/by-name/do/dosemu_fonts/package.nix
+++ b/pkgs/by-name/do/dosemu_fonts/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   bdftopcf,
-  mkfontdir,
   mkfontscale,
 }:
 
@@ -28,7 +27,7 @@ stdenv.mkDerivation rec {
     done
     cp */etc/dosemu.alias "$fontPath/fonts.alias"
     cd "$fontPath"
-    ${mkfontdir}/bin/mkfontdir
+    ${mkfontscale}/bin/mkfontdir
     ${mkfontscale}/bin/mkfontscale
   '';
 
diff --git a/pkgs/by-name/fe/feather-tk/package.nix b/pkgs/by-name/fe/feather-tk/package.nix
index 8f1890ed47cf..86ca0e289908 100644
--- a/pkgs/by-name/fe/feather-tk/package.nix
+++ b/pkgs/by-name/fe/feather-tk/package.nix
@@ -14,7 +14,7 @@
   nativefiledialog-extended,
   nlohmann_json,
   plutovg,
-  xorg,
+  xvfb-run,
   zlib,
   python3Packages ? null,
   enableNFD ? true,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = enableTests;
 
   nativeCheckInputs = lib.optionals (enableTests && stdenv.isLinux) [
-    xorg.xvfb-run
+    xvfb-run
   ];
 
   checkPhase = lib.optionalString enableTests ''
diff --git a/pkgs/by-name/fx/fxlinuxprintutil/package.nix b/pkgs/by-name/fx/fxlinuxprintutil/package.nix
index 6db57516e01d..667b5fb9cd1c 100644
--- a/pkgs/by-name/fx/fxlinuxprintutil/package.nix
+++ b/pkgs/by-name/fx/fxlinuxprintutil/package.nix
@@ -8,7 +8,7 @@
   cups,
   tcl,
   tk,
-  xorg,
+  libx11,
   makeWrapper,
 }:
 let
@@ -40,9 +40,9 @@ stdenv.mkDerivation rec {
     ./fxlputil.tcl.patch
 
     # replaces the code that looks for X11’s locale.alias in /usr/share/X11/locale or
-    # /usr/lib/X11/locale with /nix/store/libX11/share/X11/locale
+    # /usr/lib/X11/locale with /nix/store/libx11/share/X11/locale
     (replaceVars ./fxlocalechk.tcl.patch {
-      inherit (xorg) libX11;
+      libX11 = libx11;
     })
   ];
 
diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
index d81cb58d5295..ce03f3130dca 100644
--- a/pkgs/by-name/gd/gdm/package.nix
+++ b/pkgs/by-name/gd/gdm/package.nix
@@ -26,7 +26,7 @@
   gobject-introspection,
   plymouth,
   coreutils,
-  xorgserver,
+  xorg-server,
   dbus,
   nixos-icons,
   runCommand,
@@ -110,9 +110,9 @@ stdenv.mkDerivation (finalAttrs: {
       inherit
         coreutils
         plymouth
-        xorgserver
         dbus
         ;
+      xorgserver = xorg-server;
     })
 
     # The following patches implement certain environment variables in GDM which are set by
@@ -135,7 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     # Upstream checks some common paths to find an `X` binary. We already know it.
     echo #!/bin/sh > build-aux/find-x-server.sh
-    echo "echo ${lib.getBin xorgserver}/bin/X" >> build-aux/find-x-server.sh
+    echo "echo ${lib.getBin xorg-server}/bin/X" >> build-aux/find-x-server.sh
     patchShebangs build-aux/find-x-server.sh
 
     # Reverts https://gitlab.gnome.org/GNOME/gdm/-/commit/b0f802e36ff948a415bfd2bccaa268b6990515b7
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index ddec31d3fbb3..300ed43280db 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -33,7 +33,7 @@
   libsndfile,
   libtiff,
   libxcb,
-  mkfontdir,
+  mkfontscale,
   pcre2,
   perl,
   pkg-config,
@@ -90,7 +90,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libsndfile
     libtiff
     libxcb
-    mkfontdir
+    mkfontscale
     pcre2
   ];
 
diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
index 4f1f7b44ccc2..53c0dc015f7f 100644
--- a/pkgs/by-name/ne/nethack/package.nix
+++ b/pkgs/by-name/ne/nethack/package.nix
@@ -16,7 +16,7 @@
   libXext,
   libXpm,
   bdftopcf,
-  mkfontdir,
+  mkfontscale,
   pkg-config,
   qt5,
   copyDesktopItems,
@@ -92,12 +92,12 @@ stdenvUsed.mkDerivation (finalAttrs: {
     copyDesktopItems
   ]
   ++ lib.optionals x11Mode [
-    mkfontdir
+    mkfontscale
     bdftopcf
   ]
   ++ lib.optionals qtMode [
     pkg-config
-    mkfontdir
+    mkfontscale
     qt5.qtbase.dev
     qt5.qtmultimedia.dev
     qt5.wrapQtAppsHook
diff --git a/pkgs/by-name/pl/plplot/package.nix b/pkgs/by-name/pl/plplot/package.nix
index eae33774a01e..e763e463a2cc 100644
--- a/pkgs/by-name/pl/plplot/package.nix
+++ b/pkgs/by-name/pl/plplot/package.nix
@@ -7,7 +7,7 @@
   enableWX ? false,
   wxGTK32,
   enableXWin ? false,
-  xorg,
+  libx11,
   enablePNG ? false,
   cairo,
   pango,
@@ -29,14 +29,14 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     lib.optional enableWX wxGTK32
-    ++ lib.optional enableXWin xorg.libX11
+    ++ lib.optional enableXWin libx11
     ++ lib.optionals enablePNG [
       cairo
       pango
     ];
 
   passthru = {
-    inherit (xorg) libX11;
+    inherit libx11;
     inherit
       enableWX
       enableXWin
diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index 6322fc3a99b4..e001ea6ce5b7 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -78,14 +78,14 @@ buildFHSEnv rec {
       # This seems ugly - can we override `libpng = libpng12` for all `pkgs`?
       freetype = pkgs.freetype.override { libpng = libpng12; };
       fontconfig = pkgs.fontconfig.override { inherit freetype; };
-      libXft = pkgs.xorg.libXft.override { inherit freetype fontconfig; };
+      libxft = pkgs.libxft.override { inherit freetype fontconfig; };
     in
     [
       # questa requirements
       libxml2
       ncurses5
       unixODBC
-      libXft
+      libxft
       # common requirements
       freetype
       fontconfig
diff --git a/pkgs/by-name/uw/uw-ttyp0/package.nix b/pkgs/by-name/uw/uw-ttyp0/package.nix
index 18405b0b978e..eee4734715fd 100644
--- a/pkgs/by-name/uw/uw-ttyp0/package.nix
+++ b/pkgs/by-name/uw/uw-ttyp0/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     bdftopcf
     bdf2psf
     xorg.fonttosfnt
-    xorg.mkfontdir
+    xorg.mkfontscale
   ];
 
   # configure sizes, encodings and variants
diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index fc7026083f22..a5d8e45a56c8 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -24,7 +24,6 @@
 }:
 
 assert x11Support || waylandSupport;
-assert x11Support -> xorg != null;
 assert waylandSupport -> wayland != null;
 assert waylandSupport -> libxkbcommon != null;
 
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix b/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
index 44a61008c9a3..6bb4cff5b2f0 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/libdockapp.nix
@@ -7,7 +7,7 @@
   libX11,
   libXext,
   libXpm,
-  mkfontdir,
+  mkfontscale,
   pkg-config,
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXext
     libXpm
     fontutil
-    mkfontdir
+    mkfontscale
   ];
 
   # There is a bug on --with-font
diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index 997349a24bc1..155546ccda5b 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -10,7 +10,7 @@
   libXaw,
   libXmu,
   bdftopcf,
-  mkfontdir,
+  mkfontscale,
   fontadobe100dpi,
   fontadobeutopia100dpi,
   fontbh100dpi,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXaw
     libXmu
     bdftopcf
-    mkfontdir
+    mkfontscale
     fontadobe100dpi
     fontadobeutopia100dpi
     fontbh100dpi
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index f1562e55a8ac..946c4d67c83e 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -42,6 +42,7 @@
   xauth,
   xdg-utils,
   xorg,
+  xf86-video-dummy,
   xorgserver,
   xxHash,
   clang,
@@ -53,7 +54,7 @@
 let
   inherit (python3.pkgs) cython buildPythonApplication;
 
-  xf86videodummy = xorg.xf86videodummy.overrideDerivation (p: {
+  xf86-video-dummy-with-patches = xf86-video-dummy.overrideDerivation (p: {
     patches = [
       # patch provided by Xpra upstream
       ./0002-Constant-DPI.patch
@@ -67,7 +68,7 @@ let
       ModulePath "${xorgserver}/lib/xorg/modules"
       ModulePath "${xorgserver}/lib/xorg/modules/extensions"
       ModulePath "${xorgserver}/lib/xorg/modules/drivers"
-      ModulePath "${xf86videodummy}/lib/xorg/modules/drivers"
+      ModulePath "${xf86-video-dummy-with-patches}/lib/xorg/modules/drivers"
     EndSection
   '';
 
@@ -276,7 +277,9 @@ effectiveBuildPythonApplication rec {
   enableParallelBuilding = true;
 
   passthru = {
-    inherit xf86videodummy;
+    xf86-video-dummy = xf86-video-dummy-with-patches;
+    # old name for backwards compat
+    xf86videodummy = xf86-video-dummy-with-patches;
     updateScript = ./update.sh;
   };
 
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 7e9fe7e558cf..fe39f5ede07d 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,9 @@
   gnused,
   writeScript,
   xorg,
+  font-encodings,
+  mkfontscale,
+  font-alias,
   bashInteractive,
   xterm,
   xcbuild,
@@ -97,7 +100,12 @@ let
     ];
   };
   fonts = import ./system-fonts.nix {
-    inherit stdenv xorg fontDirs;
+    inherit
+      stdenv
+      fontDirs
+      mkfontscale
+      font-alias
+      ;
   };
   # any X related programs expected to be available via $PATH
   pkgs = [
@@ -115,7 +123,7 @@ let
     xorg.lndir
     xorg.luit
     xorg.makedepend
-    xorg.mkfontdir
+    xorg.mkfontscale
     xorg.mkfontscale
     xorg.sessreg
     xorg.setxkbmap
@@ -228,9 +236,9 @@ stdenv.mkDerivation {
     substituteInPlace $out/bin/font_cache \
       --subst-var-by "shell"           "${stdenv.shell}" \
       --subst-var-by "PATH"            "$out/bin" \
-      --subst-var-by "ENCODINGSDIR"    "${xorg.encodings}/share/fonts/X11/encodings" \
-      --subst-var-by "MKFONTDIR"       "${xorg.mkfontdir}/bin/mkfontdir" \
-      --subst-var-by "MKFONTSCALE"     "${xorg.mkfontscale}/bin/mkfontscale" \
+      --subst-var-by "ENCODINGSDIR"    "${font-encodings}/share/fonts/X11/encodings" \
+      --subst-var-by "MKFONTDIR"       "${mkfontscale}/bin/mkfontdir" \
+      --subst-var-by "MKFONTSCALE"     "${mkfontscale}/bin/mkfontscale" \
       --subst-var-by "FC_CACHE"        "${fontconfig.bin}/bin/fc-cache" \
       --subst-var-by "FONTCONFIG_FILE" "$fontsConfPath"
   '';
diff --git a/pkgs/by-name/xq/xquartz/system-fonts.nix b/pkgs/by-name/xq/xquartz/system-fonts.nix
index 6f32a0295725..346e7c325376 100644
--- a/pkgs/by-name/xq/xquartz/system-fonts.nix
+++ b/pkgs/by-name/xq/xquartz/system-fonts.nix
@@ -1,14 +1,15 @@
 {
   stdenv,
-  xorg,
   fontDirs,
+  font-alias,
+  mkfontscale,
 }:
 
 stdenv.mkDerivation {
   name = "xquartz-system-fonts";
   buildInputs = [
-    xorg.mkfontdir
-    xorg.mkfontscale
+    mkfontscale
+    mkfontscale
   ];
   buildCommand = ''
     for i in ${toString fontDirs} ; do
@@ -32,6 +33,6 @@ stdenv.mkDerivation {
     rm -f fonts.dir fonts.scale fonts.alias
     mkfontdir
     mkfontscale
-    cat $( find ${xorg.fontalias}/ -name fonts.alias) >fonts.alias
+    cat $( find ${font-alias}/ -name fonts.alias) >fonts.alias
   '';
 }
diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
index eb1d3d5410ee..880b2d335d43 100644
--- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
+++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
@@ -14,7 +14,11 @@
   runCommandCC,
   setJavaClassPath,
   unzip,
-  xorg,
+  libx11,
+  libxext,
+  libxi,
+  libxrender,
+  libxtst,
   zlib,
   # extra params
   extraCLibs ? [ ],
@@ -42,7 +46,11 @@ let
     "runCommandCC"
     "setJavaClassPath"
     "unzip"
-    "xorg"
+    "libx11"
+    "libxext"
+    "libxi"
+    "libxrender"
+    "libxtst"
     "zlib"
     "extraCLibs"
     "gtkSupport"
@@ -128,11 +136,11 @@ let
         alsa-lib # libasound.so wanted by lib/libjsound.so
         fontconfig
         (lib.getLib stdenv.cc.cc) # libstdc++.so.6
-        xorg.libX11
-        xorg.libXext
-        xorg.libXi
-        xorg.libXrender
-        xorg.libXtst
+        libx11
+        libxext
+        libxi
+        libxrender
+        libxtst
       ];
 
       postInstall =
diff --git a/pkgs/development/python-modules/pythonocc-core/default.nix b/pkgs/development/python-modules/pythonocc-core/default.nix
index 6f55eb6a5c82..93684b2441c7 100644
--- a/pkgs/development/python-modules/pythonocc-core/default.nix
+++ b/pkgs/development/python-modules/pythonocc-core/default.nix
@@ -8,10 +8,10 @@
   freetype,
   libGL,
   libGLU,
-  libX11,
-  libXext,
-  libXi,
-  libXmu,
+  libx11,
+  libxext,
+  libxi,
+  libxmu,
   opencascade-occt,
   numpy,
   rapidjson,
@@ -39,10 +39,10 @@ stdenv.mkDerivation rec {
     freetype
     libGL
     libGLU
-    libX11
-    libXext
-    libXmu
-    libXi
+    libx11
+    libxext
+    libxmu
+    libxi
     fontconfig
     numpy
     rapidjson
diff --git a/pkgs/development/python-modules/ueberzug/default.nix b/pkgs/development/python-modules/ueberzug/default.nix
index 2cf48e3b9b13..14949a7d1f2a 100644
--- a/pkgs/development/python-modules/ueberzug/default.nix
+++ b/pkgs/development/python-modules/ueberzug/default.nix
@@ -4,8 +4,8 @@
   buildPythonPackage,
   docopt,
   fetchPypi,
-  libX11,
-  libXext,
+  libx11,
+  libxext,
   libXres,
   meson-python,
   meson,
@@ -33,9 +33,9 @@ buildPythonPackage rec {
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
-    libX11
+    libx11
     libXres
-    libXext
+    libxext
   ];
 
   dependencies = [
diff --git a/pkgs/tools/graphics/graphviz/default.nix b/pkgs/tools/graphics/graphviz/default.nix
index d5133e0ffc91..911122027a15 100644
--- a/pkgs/tools/graphics/graphviz/default.nix
+++ b/pkgs/tools/graphics/graphviz/default.nix
@@ -68,7 +68,8 @@ stdenv.mkDerivation rec {
     "--with-ltdl-lib=${libtool.lib}/lib"
     "--with-ltdl-include=${libtool}/include"
   ]
-  ++ optional (xorg == null) "--without-x";
+  # TODO: fix this
+  ++ optional false "--without-x";
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index 767c95770940..274dd71f8c08 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -11,7 +11,7 @@
   xdg-utils,
   dbus,
   libGL,
-  libX11,
+  libx11,
   hwdata,
   mangohud32,
   addDriverRunpath,
@@ -138,7 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       libdbus = dbus.lib;
       libGL = libGL;
-      libX11 = libX11;
+      libX11 = libx11;
       inherit hwdata;
     })
   ];
@@ -191,7 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
     spdlog
   ]
   ++ lib.optional waylandSupport wayland
-  ++ lib.optional x11Support libX11
+  ++ lib.optional x11Support libx11
   ++ lib.optional nvidiaSupport libXNVCtrl
   ++ lib.optional (x11Support || waylandSupport) libxkbcommon
   ++ lib.optionals mangoappSupport [
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 6055b609e506..f2d8cb4d20eb 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -66,7 +66,7 @@ let
   emacsWithPackages =
     { pkgs, lib }:
     pkgs.callPackage ../applications/editors/emacs/build-support/wrapper.nix {
-      inherit (pkgs.xorg) lndir;
+      inherit (pkgs) lndir;
       inherit lib;
     };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7ee5e6e9ddc9..cbf6a87e8377 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12171,8 +12171,8 @@ self: super: with self; {
       libwebp
       openjpeg
       zlib-ng
+      libxcb
       ;
-    inherit (pkgs.xorg) libxcb;
   };
 
   pillow-heif = callPackage ../development/python-modules/pillow-heif { };
@@ -15667,12 +15667,13 @@ self: super: with self; {
 
   pythonocc-core = toPythonModule (
     callPackage ../development/python-modules/pythonocc-core {
-      inherit (pkgs) fontconfig rapidjson;
-      inherit (pkgs.xorg)
-        libX11
-        libXi
-        libXmu
-        libXext
+      inherit (pkgs)
+        fontconfig
+        rapidjson
+        libx11
+        libxi
+        libxmu
+        libxext
         ;
     }
   );
@@ -19955,7 +19956,7 @@ self: super: with self; {
   ueagle = callPackage ../development/python-modules/ueagle { };
 
   ueberzug = callPackage ../development/python-modules/ueberzug {
-    inherit (pkgs.xorg) libX11 libXext;
+    inherit (pkgs) libx11 libxext;
   };
 
   ufal-chu-liu-edmonds = callPackage ../development/python-modules/ufal-chu-liu-edmonds { };
