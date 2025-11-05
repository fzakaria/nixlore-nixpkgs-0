From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] various: remove `allowSubstitutes = false`
Date: Wed, 05 Nov 2025 17:10:05 +0000
Message-ID: <458878.patch.e81585821c57@nixpkgs.nixlore.dev>
In-Reply-To: <458878@nixpkgs.nixlore.dev>
References: <458878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458878/commits/e81585821c573457e3d0468ca1371d75944e429b
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit removes explicit `allowSubstitutes = false` from 99% of usages
in-tree, excluding some special cases like test FODs that we can just
leave be for now, and impure derivations that need it for obvious
reasons.

Historically, this attribute has caused much more pain compared to any
compute time it'd save, so much so that Nix has a flag to completely
ignore it!
---
 nixos/lib/systemd-lib.nix                                      | 3 ---
 nixos/modules/config/malloc.nix                                | 1 -
 nixos/modules/i18n/input-method/default.nix                    | 2 --
 nixos/modules/programs/firejail.nix                            | 1 -
 nixos/modules/programs/fish.nix                                | 1 -
 nixos/modules/services/display-managers/default.nix            | 1 -
 nixos/modules/services/hardware/udev.nix                       | 2 --
 nixos/modules/services/logging/journalwatch.nix                | 1 -
 nixos/modules/system/activation/top-level.nix                  | 1 -
 .../editors/android-studio-for-platform/common.nix             | 1 -
 pkgs/applications/editors/android-studio/common.nix            | 1 -
 pkgs/applications/editors/emacs/build-support/wrapper.nix      | 1 -
 pkgs/applications/misc/blucontrol/wrapper.nix                  | 1 -
 pkgs/applications/window-managers/taffybar/default.nix         | 1 -
 pkgs/applications/window-managers/xmonad/wrapper.nix           | 1 -
 pkgs/build-support/build-fhsenv-chroot/env.nix                 | 1 -
 pkgs/build-support/buildenv/default.nix                        | 1 -
 pkgs/build-support/replace-vars/replace-vars-with.nix          | 1 -
 pkgs/build-support/substitute/substitute.nix                   | 1 -
 pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix        | 1 -
 pkgs/by-name/gn/gnome-panel/wrapper.nix                        | 1 -
 pkgs/by-name/mu/mullvad-browser/package.nix                    | 1 -
 pkgs/by-name/ph/phoc/package.nix                               | 1 -
 pkgs/by-name/te/termonad/package.nix                           | 1 -
 pkgs/by-name/to/tor-browser/package.nix                        | 1 -
 pkgs/by-name/va/vapoursynth/plugin-interface.nix               | 1 -
 pkgs/desktops/mate/caja/with-extensions.nix                    | 1 -
 pkgs/desktops/mate/mate-panel/with-applets.nix                 | 1 -
 pkgs/desktops/pantheon/apps/switchboard/wrapper.nix            | 1 -
 pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix           | 1 -
 pkgs/development/haskell-modules/make-package-set.nix          | 1 -
 pkgs/development/libraries/dbus/make-dbus-conf.nix             | 1 -
 pkgs/development/libraries/fontconfig/make-fonts-cache.nix     | 1 -
 pkgs/development/misc/msp430/newlib.nix                        | 1 -
 pkgs/development/r-modules/wrapper-radian.nix                  | 1 -
 pkgs/development/r-modules/wrapper-rstudio.nix                 | 1 -
 pkgs/development/r-modules/wrapper.nix                         | 1 -
 pkgs/development/ruby-modules/bundler-app/default.nix          | 2 +-
 pkgs/games/papermc/derivation.nix                              | 1 -
 pkgs/servers/dns/knot-resolver/default.nix                     | 1 -
 pkgs/test/cc-wrapper/hardening.nix                             | 1 -
 41 files changed, 1 insertion(+), 45 deletions(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index 2d5dbdfcbf36..75bd768ce63b 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -75,7 +75,6 @@ rec {
       pkgs.runCommand "unit-${mkPathSafeName name}"
         {
           preferLocalBuild = true;
-          allowSubstitutes = false;
           # unit.text can be null. But variables that are null listed in
           # passAsFile are ignored by nix, resulting in no file being created,
           # making the mv operation fail.
@@ -91,7 +90,6 @@ rec {
       pkgs.runCommand "unit-${mkPathSafeName name}-disabled"
         {
           preferLocalBuild = true;
-          allowSubstitutes = false;
         }
         ''
           name=${shellEscape name}
@@ -381,7 +379,6 @@ rec {
     pkgs.runCommand "${type}-units"
       {
         preferLocalBuild = true;
-        allowSubstitutes = false;
       }
       ''
         mkdir -p $out
diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
index 8959a99f7b7b..ca10e573fc0d 100644
--- a/nixos/modules/config/malloc.nix
+++ b/nixos/modules/config/malloc.nix
@@ -78,7 +78,6 @@ let
     pkgs.runCommand "malloc-provider-${cfg.provider}"
       rec {
         preferLocalBuild = true;
-        allowSubstitutes = false;
         origLibPath = providerConf.libPath;
         libName = baseNameOf origLibPath;
       }
diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
index 4bbc5f59b0bb..d2ad22c5c456 100644
--- a/nixos/modules/i18n/input-method/default.nix
+++ b/nixos/modules/i18n/input-method/default.nix
@@ -20,7 +20,6 @@ let
     pkgs.runCommand "gtk2-immodule.cache"
       {
         preferLocalBuild = true;
-        allowSubstitutes = false;
         buildInputs = [
           cfg.package
         ];
@@ -34,7 +33,6 @@ let
     pkgs.runCommand "gtk3-immodule.cache"
       {
         preferLocalBuild = true;
-        allowSubstitutes = false;
         buildInputs = [
           cfg.package
         ];
diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index 8276f2394fd9..ae6a48c962b1 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -12,7 +12,6 @@ let
     pkgs.runCommand "firejail-wrapped-binaries"
       {
         preferLocalBuild = true;
-        allowSubstitutes = false;
         # take precedence over non-firejailed versions
         meta.priority = -1;
       }
diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 98915f530e82..419cd7c1e584 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -266,7 +266,6 @@ in
                 cp * $out/
               '';
               preferLocalBuild = true;
-              allowSubstitutes = false;
             };
             generateCompletions =
               package:
diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
index 800a10f17d80..917d5d287bdf 100644
--- a/nixos/modules/services/display-managers/default.nix
+++ b/nixos/modules/services/display-managers/default.nix
@@ -13,7 +13,6 @@ let
       {
         # trivial derivation
         preferLocalBuild = true;
-        allowSubstitutes = false;
       }
       ''
         mkdir -p "$out/share/"{xsessions,wayland-sessions}
diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 2a76e1a8b26f..0037595f4322 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -53,7 +53,6 @@ let
     pkgs.runCommand name
       {
         preferLocalBuild = true;
-        allowSubstitutes = false;
         packages = lib.unique (map toString udevPackages);
 
         nativeBuildInputs = [
@@ -171,7 +170,6 @@ let
     pkgs.runCommand "hwdb.bin"
       {
         preferLocalBuild = true;
-        allowSubstitutes = false;
         packages = lib.unique (map toString ([ udev ] ++ cfg.packages));
       }
       ''
diff --git a/nixos/modules/services/logging/journalwatch.nix b/nixos/modules/services/logging/journalwatch.nix
index 7ec2144230ed..94242cc0f43c 100644
--- a/nixos/modules/services/logging/journalwatch.nix
+++ b/nixos/modules/services/logging/journalwatch.nix
@@ -49,7 +49,6 @@ let
     pkgs.runCommand "journalwatch-config"
       {
         preferLocalBuild = true;
-        allowSubstitutes = false;
       }
       ''
         mkdir -p $out/journalwatch
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index f09bd38aa393..8f5355c75140 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -64,7 +64,6 @@ let
     {
       name = "nixos-system-${config.system.name}-${config.system.nixos.label}";
       preferLocalBuild = true;
-      allowSubstitutes = false;
       passAsFile = [ "extraDependencies" ];
       buildCommand = systemBuilder;
 
diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index a172d983e3af..603484e91839 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -165,7 +165,6 @@ runCommand drvName
       ${fhsEnv}/bin/${drvName}-fhs-env ${androidStudioForPlatform}/bin/studio.sh "$@"
     '';
     preferLocalBuild = true;
-    allowSubstitutes = false;
     passthru = {
       unwrapped = androidStudioForPlatform;
     };
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 8c837cfdd851..dc6a329a91fb 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -286,7 +286,6 @@ let
             exec ${fhsEnv}/bin/${drvName}-fhs-env ${lib.getExe androidStudio} "$@"
           '';
         preferLocalBuild = true;
-        allowSubstitutes = false;
         passthru =
           let
             withSdk = androidSdk: mkAndroidStudioWrapper { inherit androidStudio androidSdk; };
diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
index 8a36c507afff..52e7c1c0c797 100644
--- a/pkgs/applications/editors/emacs/build-support/wrapper.nix
+++ b/pkgs/applications/editors/emacs/build-support/wrapper.nix
@@ -56,7 +56,6 @@ runCommand (lib.appendToName "with-packages" emacs).name
     ];
 
     preferLocalBuild = true;
-    allowSubstitutes = false;
 
     # Store all paths we want to add to emacs here, so that we only need to add
     # one path to the load lists
diff --git a/pkgs/applications/misc/blucontrol/wrapper.nix b/pkgs/applications/misc/blucontrol/wrapper.nix
index 714f2cf7f54d..aa11b56cd8f5 100644
--- a/pkgs/applications/misc/blucontrol/wrapper.nix
+++ b/pkgs/applications/misc/blucontrol/wrapper.nix
@@ -21,7 +21,6 @@ stdenv.mkDerivation {
 
   # trivial derivation
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   meta = with lib; {
     description = "Configurable blue light filter";
diff --git a/pkgs/applications/window-managers/taffybar/default.nix b/pkgs/applications/window-managers/taffybar/default.nix
index 97da6cede96e..68af7c5bcae2 100644
--- a/pkgs/applications/window-managers/taffybar/default.nix
+++ b/pkgs/applications/window-managers/taffybar/default.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation {
 
   # Trivial derivation
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   # For hacking purposes
   passthru.env = taffybarEnv;
diff --git a/pkgs/applications/window-managers/xmonad/wrapper.nix b/pkgs/applications/window-managers/xmonad/wrapper.nix
index 5128f0698827..3c20061e2526 100644
--- a/pkgs/applications/window-managers/xmonad/wrapper.nix
+++ b/pkgs/applications/window-managers/xmonad/wrapper.nix
@@ -24,5 +24,4 @@ stdenv.mkDerivation {
 
   # trivial derivation
   preferLocalBuild = true;
-  allowSubstitutes = false;
 }
diff --git a/pkgs/build-support/build-fhsenv-chroot/env.nix b/pkgs/build-support/build-fhsenv-chroot/env.nix
index 1f774da847a7..a6632801837b 100644
--- a/pkgs/build-support/build-fhsenv-chroot/env.nix
+++ b/pkgs/build-support/build-fhsenv-chroot/env.nix
@@ -286,5 +286,4 @@ stdenv.mkDerivation {
     ${lib.optionalString isMultiBuild extraBuildCommandsMulti}
   '';
   preferLocalBuild = true;
-  allowSubstitutes = false;
 }
diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 5996239a16b4..3cb8dce74f51 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -109,7 +109,6 @@ lib.makeOverridable (
         pkgs = builtins.toJSON chosenOutputs;
         extraPathsFrom = lib.optional includeClosures (writeClosure pathsForClosure);
         preferLocalBuild = true;
-        allowSubstitutes = false;
         # XXX: The size is somewhat arbitrary
         passAsFile = if builtins.stringLength pkgs >= 128 * 1024 then [ "pkgs" ] else [ ];
       }
diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
index c863c6fb617f..090768d8afda 100644
--- a/pkgs/build-support/replace-vars/replace-vars-with.nix
+++ b/pkgs/build-support/replace-vars/replace-vars-with.nix
@@ -80,7 +80,6 @@ let
     doCheck = true;
     dontUnpack = true;
     preferLocalBuild = true;
-    allowSubstitutes = false;
 
     buildPhase = ''
       runHook preBuild
diff --git a/pkgs/build-support/substitute/substitute.nix b/pkgs/build-support/substitute/substitute.nix
index ef8571e6beeb..043b2f6868c9 100644
--- a/pkgs/build-support/substitute/substitute.nix
+++ b/pkgs/build-support/substitute/substitute.nix
@@ -49,7 +49,6 @@ optionalDeprecationWarning stdenvNoCC.mkDerivation (
     builder = ./substitute.sh;
     inherit (args) src;
     preferLocalBuild = true;
-    allowSubstitutes = false;
   }
   // args
   // lib.optionalAttrs (args ? substitutions) {
diff --git a/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix b/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
index 05e1e2eebf26..0f4aae0c6cc0 100644
--- a/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop-with-plugins/package.nix
@@ -32,7 +32,6 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   installPhase = ''
     mkdir -p $out
diff --git a/pkgs/by-name/gn/gnome-panel/wrapper.nix b/pkgs/by-name/gn/gnome-panel/wrapper.nix
index 0d7fb34e4772..230b25f91574 100644
--- a/pkgs/by-name/gn/gnome-panel/wrapper.nix
+++ b/pkgs/by-name/gn/gnome-panel/wrapper.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation {
   dontMoveSystemdUserUnits = true;
 
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index b99df370bc72..9cf1d6c891c1 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -156,7 +156,6 @@ stdenv.mkDerivation rec {
   patchelfFlags = [ "--no-clobber-old-sections" ];
 
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   desktopItems = [
     (makeDesktopItem {
diff --git a/pkgs/by-name/ph/phoc/package.nix b/pkgs/by-name/ph/phoc/package.nix
index 36bbec837ade..5e8d32b3c84b 100644
--- a/pkgs/by-name/ph/phoc/package.nix
+++ b/pkgs/by-name/ph/phoc/package.nix
@@ -90,7 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
         name = "0001-Revert-layer-shell-error-on-0-dimension-without-anch.patch";
         inherit (finalAttrs) src;
         preferLocalBuild = true;
-        allowSubstitutes = false;
         installPhase = "cp subprojects/packagefiles/wlroots/$name $out";
       })
     ];
diff --git a/pkgs/by-name/te/termonad/package.nix b/pkgs/by-name/te/termonad/package.nix
index 54059a34a4f0..9e2d42042293 100644
--- a/pkgs/by-name/te/termonad/package.nix
+++ b/pkgs/by-name/te/termonad/package.nix
@@ -23,7 +23,6 @@ stdenv.mkDerivation {
 
   # trivial derivation
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   passthru.tests.test = nixosTests.terminal-emulators.termonad;
 
diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 89821aa54c71..da9a204b6af7 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -169,7 +169,6 @@ stdenv.mkDerivation rec {
   patchelfFlags = [ "--no-clobber-old-sections" ];
 
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   desktopItems = [
     (makeDesktopItem {
diff --git a/pkgs/by-name/va/vapoursynth/plugin-interface.nix b/pkgs/by-name/va/vapoursynth/plugin-interface.nix
index a9abdd63abef..f93b34218c91 100644
--- a/pkgs/by-name/va/vapoursynth/plugin-interface.nix
+++ b/pkgs/by-name/va/vapoursynth/plugin-interface.nix
@@ -40,7 +40,6 @@ let
       {
         executable = true;
         preferLocalBuild = true;
-        allowSubstitutes = false;
         src = ''
           char const nixPluginDir[] = "${pluginsEnv}/lib/vapoursynth";
         '';
diff --git a/pkgs/desktops/mate/caja/with-extensions.nix b/pkgs/desktops/mate/caja/with-extensions.nix
index 6a380e6b377b..8fdcefb39736 100644
--- a/pkgs/desktops/mate/caja/with-extensions.nix
+++ b/pkgs/desktops/mate/caja/with-extensions.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/desktops/mate/mate-panel/with-applets.nix b/pkgs/desktops/mate/mate-panel/with-applets.nix
index 9e81c5715ee6..3a1d464470ee 100644
--- a/pkgs/desktops/mate/mate-panel/with-applets.nix
+++ b/pkgs/desktops/mate/mate-panel/with-applets.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
index 309d40b029af..c96c36b80e3d 100644
--- a/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard/wrapper.nix
@@ -46,7 +46,6 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   installPhase = ''
     mkdir -p $out
diff --git a/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix b/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix
index 73f21f000920..94bd561691ea 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel/wrapper.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation {
   dontBuild = true;
 
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   installPhase = ''
     mkdir -p $out
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 36d0fe878970..69f378ef6c24 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -176,7 +176,6 @@ let
       {
         nativeBuildInputs = [ buildPackages.cabal2nix-unwrapped ];
         preferLocalBuild = true;
-        allowSubstitutes = false;
         LANG = "en_US.UTF-8";
         LOCALE_ARCHIVE = pkgs.lib.optionalString (
           buildPlatform.libc == "glibc"
diff --git a/pkgs/development/libraries/dbus/make-dbus-conf.nix b/pkgs/development/libraries/dbus/make-dbus-conf.nix
index 1b98e3db0376..b7363751b11b 100644
--- a/pkgs/development/libraries/dbus/make-dbus-conf.nix
+++ b/pkgs/development/libraries/dbus/make-dbus-conf.nix
@@ -18,7 +18,6 @@ runCommand "dbus-1"
   {
     inherit serviceDirectories suidHelper apparmor;
     preferLocalBuild = true;
-    allowSubstitutes = false;
 
     nativeBuildInputs = [
       libxslt.bin
diff --git a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
index 9054cf6756ba..80e7918ef246 100644
--- a/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
+++ b/pkgs/development/libraries/fontconfig/make-fonts-cache.nix
@@ -16,7 +16,6 @@ in
 runCommand "fc-cache"
   {
     preferLocalBuild = true;
-    allowSubstitutes = false;
     passAsFile = [ "fontDirs" ];
     fontDirs = ''
       <!-- Font directories -->
diff --git a/pkgs/development/misc/msp430/newlib.nix b/pkgs/development/misc/msp430/newlib.nix
index 323c26c8d3a7..4cbe82383c42 100644
--- a/pkgs/development/misc/msp430/newlib.nix
+++ b/pkgs/development/misc/msp430/newlib.nix
@@ -11,7 +11,6 @@ stdenvNoCC.mkDerivation {
   inherit msp430GccSupport;
 
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   buildCommand = ''
     mkdir $out
diff --git a/pkgs/development/r-modules/wrapper-radian.nix b/pkgs/development/r-modules/wrapper-radian.nix
index 3b9938b78db6..49aaf425778f 100644
--- a/pkgs/development/r-modules/wrapper-radian.nix
+++ b/pkgs/development/r-modules/wrapper-radian.nix
@@ -12,7 +12,6 @@
 runCommand (radian.name + "-wrapper")
   {
     preferLocalBuild = true;
-    allowSubstitutes = false;
 
     buildInputs = [
       R
diff --git a/pkgs/development/r-modules/wrapper-rstudio.nix b/pkgs/development/r-modules/wrapper-rstudio.nix
index 817888a7ce50..1ebc5bd2f4ea 100644
--- a/pkgs/development/r-modules/wrapper-rstudio.nix
+++ b/pkgs/development/r-modules/wrapper-rstudio.nix
@@ -13,7 +13,6 @@
 runCommand (rstudio.name + "-wrapper")
   {
     preferLocalBuild = true;
-    allowSubstitutes = false;
 
     nativeBuildInputs = [ makeWrapper ];
     dontWrapQtApps = true;
diff --git a/pkgs/development/r-modules/wrapper.nix b/pkgs/development/r-modules/wrapper.nix
index e1b96aecfe28..8383157717fc 100644
--- a/pkgs/development/r-modules/wrapper.nix
+++ b/pkgs/development/r-modules/wrapper.nix
@@ -9,7 +9,6 @@
 symlinkJoin {
   name = R.name + "-wrapper";
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   outputs = [
     "out"
diff --git a/pkgs/development/ruby-modules/bundler-app/default.nix b/pkgs/development/ruby-modules/bundler-app/default.nix
index d02c0cd49257..4238ecf2921f 100644
--- a/pkgs/development/ruby-modules/bundler-app/default.nix
+++ b/pkgs/development/ruby-modules/bundler-app/default.nix
@@ -30,7 +30,7 @@
   lockfile ? null,
   gemset ? null,
   preferLocalBuild ? false,
-  allowSubstitutes ? false,
+  allowSubstitutes ? true,
   installManpages ? true,
   meta ? { },
   nativeBuildInputs ? [ ],
diff --git a/pkgs/games/papermc/derivation.nix b/pkgs/games/papermc/derivation.nix
index 33171a1ab10e..e2d5755f9b0a 100644
--- a/pkgs/games/papermc/derivation.nix
+++ b/pkgs/games/papermc/derivation.nix
@@ -42,7 +42,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   dontUnpack = true;
   preferLocalBuild = true;
-  allowSubstitutes = false;
 
   passthru = {
     updateScript = ./update.py;
diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
index a589b7fb93bb..b4a828ab7346 100644
--- a/pkgs/servers/dns/knot-resolver/default.nix
+++ b/pkgs/servers/dns/knot-resolver/default.nix
@@ -167,7 +167,6 @@ let
           psl
         ];
         preferLocalBuild = true;
-        allowSubstitutes = false;
         inherit (unwrapped) meta;
       }
       (
diff --git a/pkgs/test/cc-wrapper/hardening.nix b/pkgs/test/cc-wrapper/hardening.nix
index fae8d72c2989..86298a597a26 100644
--- a/pkgs/test/cc-wrapper/hardening.nix
+++ b/pkgs/test/cc-wrapper/hardening.nix
@@ -22,7 +22,6 @@ let
         derivationArgs = {
           inherit codePath;
           preferLocalBuild = true;
-          allowSubstitutes = false;
         }
         // env;
       }
