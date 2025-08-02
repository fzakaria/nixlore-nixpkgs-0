From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/59] nixos: remove Plasma 5
Date: Sat, 02 Aug 2025 07:02:04 +0000
Message-ID: <430298.patch.15a586f29d59@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/15a586f29d593dfd030dca1c0c6e7c257ca26d15
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...llation-cd-graphical-calamares-plasma5.nix |  53 --
 ...lation-cd-graphical-plasma5-new-kernel.nix |   7 -
 .../installation-cd-graphical-plasma5.nix     |  50 --
 nixos/modules/rename.nix                      |   6 +
 .../services/x11/desktop-managers/default.nix |   1 -
 .../services/x11/desktop-managers/plasma5.nix | 635 ------------------
 nixos/tests/all-tests.nix                     |   2 -
 nixos/tests/plasma-bigscreen.nix              |  41 --
 nixos/tests/plasma5-systemd-start.nix         |  46 --
 nixos/tests/plasma5.nix                       |  70 --
 10 files changed, 6 insertions(+), 905 deletions(-)
 delete mode 100644 nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma5.nix
 delete mode 100644 nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix
 delete mode 100644 nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
 delete mode 100644 nixos/modules/services/x11/desktop-managers/plasma5.nix
 delete mode 100644 nixos/tests/plasma-bigscreen.nix
 delete mode 100644 nixos/tests/plasma5-systemd-start.nix
 delete mode 100644 nixos/tests/plasma5.nix

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma5.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma5.nix
deleted file mode 100644
index 84d0ea44bb84..000000000000
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-plasma5.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-# This module defines a NixOS installation CD that contains X11 and
-# Plasma 5.
-
-{ lib, pkgs, ... }:
-
-{
-  imports = [ ./installation-cd-graphical-calamares.nix ];
-
-  isoImage.edition = lib.mkDefault "plasma5";
-
-  services.xserver.desktopManager.plasma5 = {
-    enable = true;
-  };
-
-  # Automatically login as nixos.
-  services.displayManager = {
-    sddm.enable = true;
-    autoLogin = {
-      enable = true;
-      user = "nixos";
-    };
-  };
-
-  environment.systemPackages = with pkgs; [
-    # Graphical text editor
-    plasma5Packages.kate
-  ];
-
-  system.activationScripts.installerDesktop =
-    let
-
-      # Comes from documentation.nix when xserver and nixos.enable are true.
-      manualDesktopFile = "/run/current-system/sw/share/applications/nixos-manual.desktop";
-
-      homeDir = "/home/nixos/";
-      desktopDir = homeDir + "Desktop/";
-
-    in
-    ''
-      mkdir -p ${desktopDir}
-      chown nixos ${homeDir} ${desktopDir}
-
-      ln -sfT ${manualDesktopFile} ${desktopDir + "nixos-manual.desktop"}
-      ln -sfT ${pkgs.gparted}/share/applications/gparted.desktop ${desktopDir + "gparted.desktop"}
-      ln -sfT ${pkgs.plasma5Packages.konsole}/share/applications/org.kde.konsole.desktop ${
-        desktopDir + "org.kde.konsole.desktop"
-      }
-      ln -sfT ${pkgs.calamares-nixos}/share/applications/calamares.desktop ${
-        desktopDir + "calamares.desktop"
-      }
-    '';
-
-}
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix
deleted file mode 100644
index d98325a99ac2..000000000000
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5-new-kernel.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ pkgs, ... }:
-
-{
-  imports = [ ./installation-cd-graphical-plasma5.nix ];
-
-  boot.kernelPackages = pkgs.linuxPackages_latest;
-}
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
deleted file mode 100644
index f41d34c65e79..000000000000
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-# This module defines a NixOS installation CD that contains X11 and
-# Plasma 5.
-
-{ lib, pkgs, ... }:
-
-{
-  imports = [ ./installation-cd-graphical-base.nix ];
-
-  isoImage.edition = lib.mkDefault "plasma5";
-
-  services.xserver.desktopManager.plasma5 = {
-    enable = true;
-  };
-
-  # Automatically login as nixos.
-  services.displayManager = {
-    sddm.enable = true;
-    autoLogin = {
-      enable = true;
-      user = "nixos";
-    };
-  };
-
-  environment.systemPackages = with pkgs; [
-    # Graphical text editor
-    plasma5Packages.kate
-  ];
-
-  system.activationScripts.installerDesktop =
-    let
-
-      # Comes from documentation.nix when xserver and nixos.enable are true.
-      manualDesktopFile = "/run/current-system/sw/share/applications/nixos-manual.desktop";
-
-      homeDir = "/home/nixos/";
-      desktopDir = homeDir + "Desktop/";
-
-    in
-    ''
-      mkdir -p ${desktopDir}
-      chown nixos ${homeDir} ${desktopDir}
-
-      ln -sfT ${manualDesktopFile} ${desktopDir + "nixos-manual.desktop"}
-      ln -sfT ${pkgs.gparted}/share/applications/gparted.desktop ${desktopDir + "gparted.desktop"}
-      ln -sfT ${pkgs.plasma5Packages.konsole}/share/applications/org.kde.konsole.desktop ${
-        desktopDir + "org.kde.konsole.desktop"
-      }
-    '';
-
-}
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 8ab897ecba56..4934df421eeb 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -265,6 +265,12 @@ in
       LightDM. Please use the services.displayManager.autoLogin options
       instead, or any other display manager in NixOS as they all support auto-login.
     '')
+    (mkRemovedOptionModule [
+      "services"
+      "xserver"
+      "desktopManager"
+      "plasma5"
+    ] "the Plasma 5 desktop environment has been removed from nixpkgs, as it has reached EOL upstream.")
     (mkRemovedOptionModule [ "services" "xserver" "multitouch" ] ''
       services.xserver.multitouch (which uses xf86_input_mtrack) has been removed
       as the underlying package isn't being maintained. Working alternatives are
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 9dbb9a42d4fa..6219d11fda05 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -26,7 +26,6 @@ in
     ./xterm.nix
     ./phosh.nix
     ./xfce.nix
-    ./plasma5.nix
     ../../desktop-managers/plasma6.nix
     ./lumina.nix
     ./lxqt.nix
diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
deleted file mode 100644
index db525adc8f7f..000000000000
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ /dev/null
@@ -1,635 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  utils,
-  ...
-}:
-
-let
-  xcfg = config.services.xserver;
-  cfg = xcfg.desktopManager.plasma5;
-
-  # Use only for **internal** options.
-  # This is not exactly user-friendly.
-  kdeConfigurationType =
-    with types;
-    let
-      valueTypes =
-        (oneOf [
-          bool
-          float
-          int
-          str
-        ])
-        // {
-          description = "KDE Configuration value";
-          emptyValue.value = "";
-        };
-      set = (nullOr (lazyAttrsOf valueTypes)) // {
-        description = "KDE Configuration set";
-        emptyValue.value = { };
-      };
-    in
-    (lazyAttrsOf set)
-    // {
-      description = "KDE Configuration file";
-      emptyValue.value = { };
-    };
-
-  inherit (lib)
-    getBin
-    optionalAttrs
-    literalExpression
-    mkRemovedOptionModule
-    mkRenamedOptionModule
-    mkDefault
-    mkIf
-    mkMerge
-    mkOption
-    mkPackageOption
-    types
-    ;
-
-  activationScript = ''
-    ${set_XDG_CONFIG_HOME}
-
-    # The KDE icon cache is supposed to update itself automatically, but it uses
-    # the timestamp on the icon theme directory as a trigger. This doesn't work
-    # on NixOS because the timestamp never changes. As a workaround, delete the
-    # icon cache at login and session activation.
-    # See also: http://lists-archives.org/kde-devel/26175-what-when-will-icon-cache-refresh.html
-    rm -fv "$HOME"/.cache/icon-cache.kcache
-
-    # xdg-desktop-settings generates this empty file but
-    # it makes kbuildsyscoca5 fail silently. To fix this
-    # remove that menu if it exists.
-    rm -fv "''${XDG_CONFIG_HOME}"/menus/applications-merged/xdg-desktop-menu-dummy.menu
-
-    # Qt writes a weird ‘libraryPath’ line to
-    # ~/.config/Trolltech.conf that causes the KDE plugin
-    # paths of previous KDE invocations to be searched.
-    # Obviously using mismatching KDE libraries is potentially
-    # disastrous, so here we nuke references to the Nix store
-    # in Trolltech.conf.  A better solution would be to stop
-    # Qt from doing this wackiness in the first place.
-    trolltech_conf="''${XDG_CONFIG_HOME}/Trolltech.conf"
-    if [ -e "$trolltech_conf" ]; then
-      ${getBin pkgs.gnused}/bin/sed -i "$trolltech_conf" -e '/nix\\store\|nix\/store/ d'
-    fi
-
-    # Remove the kbuildsyscoca5 cache. It will be regenerated
-    # immediately after. This is necessary for kbuildsyscoca5 to
-    # recognize that software that has been removed.
-    rm -fv "$HOME"/.cache/ksycoca*
-
-    ${pkgs.plasma5Packages.kservice}/bin/kbuildsycoca5
-  '';
-
-  set_XDG_CONFIG_HOME = ''
-    # Set the default XDG_CONFIG_HOME if it is unset.
-    # Per the XDG Base Directory Specification:
-    # https://specifications.freedesktop.org/basedir-spec/latest
-    # 1. Never export this variable! If it is unset, then child processes are
-    # expected to set the default themselves.
-    # 2. Contaminate / if $HOME is unset; do not check if $HOME is set.
-    XDG_CONFIG_HOME=''${XDG_CONFIG_HOME:-$HOME/.config}
-  '';
-
-in
-
-{
-  options = {
-    services.xserver.desktopManager.plasma5 = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable the Plasma 5 (KDE 5) desktop environment.";
-      };
-
-      phononBackend = mkOption {
-        type = types.enum [
-          "gstreamer"
-          "vlc"
-        ];
-        default = "vlc";
-        example = "gstreamer";
-        description = "Phonon audio backend to install.";
-      };
-
-      useQtScaling = mkOption {
-        type = types.bool;
-        default = false;
-        description = "Enable HiDPI scaling in Qt.";
-      };
-
-      runUsingSystemd = mkOption {
-        description = "Use systemd to manage the Plasma session";
-        type = types.bool;
-        default = true;
-      };
-
-      notoPackage = mkPackageOption pkgs "Noto fonts" {
-        default = [ "noto-fonts" ];
-        example = "noto-fonts-lgc-plus";
-      };
-
-      # Internally allows configuring kdeglobals globally
-      kdeglobals = mkOption {
-        internal = true;
-        default = { };
-        type = kdeConfigurationType;
-      };
-
-      # Internally allows configuring kwin globally
-      kwinrc = mkOption {
-        internal = true;
-        default = { };
-        type = kdeConfigurationType;
-      };
-
-      mobile.enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable support for running the Plasma Mobile shell.
-        '';
-      };
-
-      mobile.installRecommendedSoftware = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Installs software recommended for use with Plasma Mobile, but which
-          is not strictly required for Plasma Mobile to run.
-        '';
-      };
-
-      bigscreen.enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable support for running the Plasma Bigscreen session.
-        '';
-      };
-    };
-    environment.plasma5.excludePackages = mkOption {
-      description = "List of default packages to exclude from the configuration";
-      type = types.listOf types.package;
-      default = [ ];
-      example = literalExpression "[ pkgs.plasma5Packages.oxygen ]";
-    };
-  };
-
-  imports = [
-    (mkRemovedOptionModule [
-      "services"
-      "xserver"
-      "desktopManager"
-      "plasma5"
-      "enableQt4Support"
-    ] "Phonon no longer supports Qt 4.")
-    (mkRemovedOptionModule [
-      "services"
-      "xserver"
-      "desktopManager"
-      "plasma5"
-      "supportDDC"
-    ] "DDC/CI is no longer supported upstream.")
-    (mkRenamedOptionModule
-      [ "services" "xserver" "desktopManager" "kde5" ]
-      [ "services" "xserver" "desktopManager" "plasma5" ]
-    )
-    (mkRenamedOptionModule
-      [ "services" "xserver" "desktopManager" "plasma5" "excludePackages" ]
-      [ "environment" "plasma5" "excludePackages" ]
-    )
-  ];
-
-  config = mkMerge [
-    # Common Plasma dependencies
-    (mkIf (cfg.enable || cfg.mobile.enable || cfg.bigscreen.enable) {
-      warnings = [
-        "Plasma 5 has been deprecated and will be removed in NixOS 25.11. Please migrate your configuration to Plasma 6."
-      ];
-
-      security.wrappers = {
-        kwin_wayland = {
-          owner = "root";
-          group = "root";
-          capabilities = "cap_sys_nice+ep";
-          source = "${getBin pkgs.plasma5Packages.kwin}/bin/kwin_wayland";
-        };
-      }
-      // optionalAttrs (!cfg.runUsingSystemd) {
-        start_kdeinit = {
-          setuid = true;
-          owner = "root";
-          group = "root";
-          source = "${getBin pkgs.plasma5Packages.kinit}/libexec/kf5/start_kdeinit";
-        };
-      };
-
-      qt.enable = true;
-
-      environment.systemPackages =
-        with pkgs.plasma5Packages;
-        let
-          requiredPackages = [
-            frameworkintegration
-            kactivities
-            kauth
-            kcmutils
-            kconfig
-            kconfigwidgets
-            kcoreaddons
-            kdoctools
-            kdbusaddons
-            kdeclarative
-            kded
-            kdesu
-            kdnssd
-            kemoticons
-            kfilemetadata
-            kglobalaccel
-            kguiaddons
-            kiconthemes
-            kidletime
-            kimageformats
-            kinit
-            kirigami2 # In system profile for SDDM theme. TODO: wrapper.
-            kio
-            kjobwidgets
-            knewstuff
-            knotifications
-            knotifyconfig
-            kpackage
-            kparts
-            kpeople
-            krunner
-            kservice
-            ktextwidgets
-            kwallet
-            kwallet-pam
-            kwalletmanager
-            kwayland
-            kwayland-integration
-            kwidgetsaddons
-            kxmlgui
-            kxmlrpcclient
-            plasma-framework
-            solid
-            sonnet
-            threadweaver
-
-            breeze-qt5
-            kactivitymanagerd
-            kde-cli-tools
-            kdecoration
-            kdeplasma-addons
-            kgamma5
-            khotkeys
-            kscreen
-            kscreenlocker
-            kwayland
-            kwin
-            kwrited
-            libkscreen
-            libksysguard
-            milou
-            plasma-integration
-            polkit-kde-agent
-
-            qqc2-breeze-style
-            qqc2-desktop-style
-
-            plasma-desktop
-            plasma-workspace
-            plasma-workspace-wallpapers
-
-            oxygen-sounds
-
-            breeze-icons
-            pkgs.hicolor-icon-theme
-
-            kde-gtk-config
-            breeze-gtk
-
-            qtvirtualkeyboard
-
-            pkgs.xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
-          ];
-          optionalPackages = [
-            pkgs.aha # needed by kinfocenter for fwupd support
-            plasma-browser-integration
-            konsole
-            oxygen
-            (lib.getBin qttools) # Expose qdbus in PATH
-          ];
-        in
-        requiredPackages
-        ++ utils.removePackagesByName optionalPackages config.environment.plasma5.excludePackages
-
-        # Phonon audio backend
-        ++ lib.optional (cfg.phononBackend == "gstreamer") pkgs.plasma5Packages.phonon-backend-gstreamer
-        ++ lib.optional (cfg.phononBackend == "vlc") pkgs.plasma5Packages.phonon-backend-vlc
-
-        # Optional hardware support features
-        ++ lib.optionals config.hardware.bluetooth.enable [
-          bluedevil
-          bluez-qt
-          pkgs.openobex
-          pkgs.obexftp
-        ]
-        ++ lib.optional config.networking.networkmanager.enable plasma-nm
-        ++ lib.optional config.services.pulseaudio.enable plasma-pa
-        ++ lib.optional config.services.pipewire.pulse.enable plasma-pa
-        ++ lib.optional config.powerManagement.enable powerdevil
-        ++ lib.optional config.services.colord.enable pkgs.colord-kde
-        ++ lib.optional config.services.hardware.bolt.enable pkgs.plasma5Packages.plasma-thunderbolt
-        ++ lib.optional config.services.samba.enable kdenetwork-filesharing
-        ++ lib.optional config.services.xserver.wacom.enable pkgs.wacomtablet
-        ++ lib.optional config.services.flatpak.enable flatpak-kcm;
-
-      # Extra services for D-Bus activation
-      services.dbus.packages = [
-        pkgs.plasma5Packages.kactivitymanagerd
-      ];
-
-      environment.pathsToLink = [
-        # FIXME: modules should link subdirs of `/share` rather than relying on this
-        "/share"
-      ];
-
-      environment.etc."X11/xkb".source = xcfg.xkb.dir;
-
-      environment.sessionVariables = {
-        PLASMA_USE_QT_SCALING = mkIf cfg.useQtScaling "1";
-
-        # Needed for things that depend on other store.kde.org packages to install correctly,
-        # notably Plasma look-and-feel packages (a.k.a. Global Themes)
-        #
-        # FIXME: this is annoyingly impure and should really be fixed at source level somehow,
-        # but kpackage is a library so we can't just wrap the one thing invoking it and be done.
-        # This also means things won't work for people not on Plasma, but at least this way it
-        # works for SOME people.
-        KPACKAGE_DEP_RESOLVERS_PATH = "${pkgs.plasma5Packages.frameworkintegration.out}/libexec/kf5/kpackagehandlers";
-      };
-
-      # Enable GTK applications to load SVG icons
-      programs.gdk-pixbuf.modulePackages = [ pkgs.librsvg ];
-
-      fonts.packages = with pkgs; [
-        cfg.notoPackage
-        hack-font
-      ];
-      fonts.fontconfig.defaultFonts = {
-        monospace = [
-          "Hack"
-          "Noto Sans Mono"
-        ];
-        sansSerif = [ "Noto Sans" ];
-        serif = [ "Noto Serif" ];
-      };
-
-      programs.gnupg.agent.pinentryPackage = mkDefault pkgs.pinentry-qt;
-      programs.ssh.askPassword = mkDefault "${pkgs.plasma5Packages.ksshaskpass.out}/bin/ksshaskpass";
-
-      # Enable helpful DBus services.
-      services.accounts-daemon.enable = true;
-      programs.dconf.enable = true;
-      # when changing an account picture the accounts-daemon reads a temporary file containing the image which systemsettings5 may place under /tmp
-      systemd.services.accounts-daemon.serviceConfig.PrivateTmp = false;
-      services.power-profiles-daemon.enable = mkDefault true;
-      services.system-config-printer.enable = mkIf config.services.printing.enable (mkDefault true);
-      services.udisks2.enable = true;
-      services.upower.enable = config.powerManagement.enable;
-      services.libinput.enable = mkDefault true;
-
-      # Extra UDEV rules used by Solid
-      services.udev.packages = [
-        # libmtp has "bin", "dev", "out" outputs. UDEV rules file is in "out".
-        pkgs.libmtp.out
-        pkgs.media-player-info
-      ];
-
-      # Enable screen reader by default
-      services.orca.enable = mkDefault true;
-
-      services.displayManager.sddm = {
-        theme = mkDefault "breeze";
-      };
-
-      security.pam.services.kde = {
-        allowNullPassword = true;
-      };
-
-      security.pam.services.login.kwallet.enable = true;
-
-      systemd.user.services = {
-        plasma-early-setup = mkIf cfg.runUsingSystemd {
-          description = "Early Plasma setup";
-          wantedBy = [ "graphical-session-pre.target" ];
-          serviceConfig.Type = "oneshot";
-          script = activationScript;
-        };
-      };
-
-      xdg.icons.enable = true;
-
-      xdg.portal.enable = true;
-      xdg.portal.extraPortals = [ pkgs.plasma5Packages.xdg-desktop-portal-kde ];
-      xdg.portal.configPackages = mkDefault [ pkgs.plasma5Packages.xdg-desktop-portal-kde ];
-      # xdg-desktop-portal-kde expects PipeWire to be running.
-      services.pipewire.enable = mkDefault true;
-
-      # Update the start menu for each user that is currently logged in
-      system.userActivationScripts.plasmaSetup = activationScript;
-
-      programs.firefox.nativeMessagingHosts.packages = [
-        pkgs.plasma5Packages.plasma-browser-integration
-      ];
-      programs.chromium.enablePlasmaBrowserIntegration = true;
-    })
-
-    (mkIf (cfg.kwinrc != { }) {
-      environment.etc."xdg/kwinrc".text = lib.generators.toINI { } cfg.kwinrc;
-    })
-
-    (mkIf (cfg.kdeglobals != { }) {
-      environment.etc."xdg/kdeglobals".text = lib.generators.toINI { } cfg.kdeglobals;
-    })
-
-    # Plasma Desktop
-    (mkIf cfg.enable {
-
-      # Seed our configuration into nixos-generate-config
-      system.nixos-generate-config.desktopConfiguration = [
-        ''
-          # Enable the Plasma 5 Desktop Environment.
-          services.displayManager.sddm.enable = true;
-          services.xserver.desktopManager.plasma5.enable = true;
-        ''
-      ];
-
-      services.displayManager.sessionPackages = [ pkgs.plasma5Packages.plasma-workspace ];
-      # Default to be `plasma` (X11) instead of `plasmawayland`, since plasma wayland currently has
-      # many tiny bugs.
-      # See: https://github.com/NixOS/nixpkgs/issues/143272
-      services.displayManager.defaultSession = mkDefault "plasma";
-
-      environment.systemPackages =
-        with pkgs.plasma5Packages;
-        let
-          requiredPackages = [
-            ksystemstats
-            kinfocenter
-            kmenuedit
-            plasma-systemmonitor
-            spectacle
-            systemsettings
-
-            dolphin
-            dolphin-plugins
-            ffmpegthumbs
-            kdegraphics-thumbnailers
-            kde-inotify-survey
-            kio-admin
-            kio-extras
-          ];
-          optionalPackages = [
-            ark
-            elisa
-            gwenview
-            okular
-            khelpcenter
-            print-manager
-          ];
-        in
-        requiredPackages
-        ++ utils.removePackagesByName optionalPackages config.environment.plasma5.excludePackages;
-
-      systemd.user.services = {
-        plasma-run-with-systemd = {
-          description = "Run KDE Plasma via systemd";
-          wantedBy = [ "basic.target" ];
-          serviceConfig.Type = "oneshot";
-          script = ''
-            ${set_XDG_CONFIG_HOME}
-
-            ${pkgs.plasma5Packages.kconfig}/bin/kwriteconfig5 \
-              --file startkderc --group General --key systemdBoot ${lib.boolToString cfg.runUsingSystemd}
-          '';
-        };
-      };
-    })
-
-    # Plasma Mobile
-    (mkIf cfg.mobile.enable {
-      assertions = [
-        {
-          # The user interface breaks without NetworkManager
-          assertion = config.networking.networkmanager.enable;
-          message = "Plasma Mobile requires NetworkManager.";
-        }
-        {
-          # The user interface breaks without bluetooth
-          assertion = config.hardware.bluetooth.enable;
-          message = "Plasma Mobile requires Bluetooth.";
-        }
-        {
-          # The user interface breaks without pulse
-          assertion =
-            config.services.pulseaudio.enable
-            || (config.services.pipewire.enable && config.services.pipewire.pulse.enable);
-          message = "Plasma Mobile requires a Pulseaudio compatible sound server.";
-        }
-      ];
-
-      environment.systemPackages =
-        with pkgs.plasma5Packages;
-        [
-          # Basic packages without which Plasma Mobile fails to work properly.
-          plasma-mobile
-          plasma-nano
-          pkgs.maliit-framework
-          pkgs.maliit-keyboard
-        ]
-        ++ lib.optionals (cfg.mobile.installRecommendedSoftware) (
-          with pkgs.plasma5Packages.plasmaMobileGear;
-          [
-            # Additional software made for Plasma Mobile.
-            alligator
-            angelfish
-            audiotube
-            calindori
-            kalk
-            kasts
-            kclock
-            keysmith
-            koko
-            krecorder
-            ktrip
-            kweather
-            plasma-dialer
-            plasma-phonebook
-            plasma-settings
-            spacebar
-          ]
-        );
-
-      # The following services are needed or the UI is broken.
-      hardware.bluetooth.enable = true;
-      networking.networkmanager.enable = true;
-      # Required for autorotate
-      hardware.sensor.iio.enable = lib.mkDefault true;
-
-      # Recommendations can be found here:
-      #  - https://invent.kde.org/plasma-mobile/plasma-phone-settings/-/tree/master/etc/xdg
-      # This configuration is the minimum required for Plasma Mobile to *work*.
-      services.xserver.desktopManager.plasma5 = {
-        kdeglobals = {
-          KDE = {
-            # This forces a numeric PIN for the lockscreen, which is the
-            # recommendation from upstream.
-            LookAndFeelPackage = lib.mkDefault "org.kde.plasma.phone";
-          };
-        };
-        kwinrc = {
-          "Wayland" = {
-            "InputMethod[$e]" = "/run/current-system/sw/share/applications/com.github.maliit.keyboard.desktop";
-            "VirtualKeyboardEnabled" = "true";
-          };
-          "org.kde.kdecoration2" = {
-            # No decorations (title bar)
-            NoPlugin = lib.mkDefault "true";
-          };
-        };
-      };
-
-      services.displayManager.sessionPackages = [ pkgs.plasma5Packages.plasma-mobile ];
-    })
-
-    # Plasma Bigscreen
-    (mkIf cfg.bigscreen.enable {
-      environment.systemPackages = with pkgs.plasma5Packages; [
-        plasma-nano
-        plasma-settings
-        plasma-bigscreen
-        plasma-remotecontrollers
-
-        aura-browser
-        plank-player
-
-        plasma-pa
-        plasma-nm
-        kdeconnect-kde
-      ];
-
-      services.displayManager.sessionPackages = [ pkgs.plasma5Packages.plasma-bigscreen ];
-
-      # required for plasma-remotecontrollers to work correctly
-      hardware.uinput.enable = true;
-    })
-  ];
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ef183c57b3ac..30972cc6c516 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1189,9 +1189,7 @@ in
   pinnwand = runTest ./pinnwand.nix;
   plantuml-server = runTest ./plantuml-server.nix;
   plasma-bigscreen = runTest ./plasma-bigscreen.nix;
-  plasma5 = runTest ./plasma5.nix;
   plasma6 = runTest ./plasma6.nix;
-  plasma5-systemd-start = runTest ./plasma5-systemd-start.nix;
   plausible = runTest ./plausible.nix;
   playwright-python = runTest ./playwright-python.nix;
   please = runTest ./please.nix;
diff --git a/nixos/tests/plasma-bigscreen.nix b/nixos/tests/plasma-bigscreen.nix
deleted file mode 100644
index b429117b3a44..000000000000
--- a/nixos/tests/plasma-bigscreen.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ pkgs, ... }:
-
-{
-  name = "plasma-bigscreen";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [
-      ttuegel
-      k900
-    ];
-  };
-
-  nodes.machine =
-    { ... }:
-
-    {
-      imports = [ ./common/user-account.nix ];
-      services.xserver.enable = true;
-      services.displayManager.sddm.enable = true;
-      services.displayManager.defaultSession = "plasma-bigscreen-x11";
-      services.xserver.desktopManager.plasma5.bigscreen.enable = true;
-      services.displayManager.autoLogin = {
-        enable = true;
-        user = "alice";
-      };
-
-      users.users.alice.extraGroups = [ "uinput" ];
-    };
-
-  testScript =
-    { nodes, ... }:
-    ''
-      with subtest("Wait for login"):
-          start_all()
-          machine.wait_for_file("/tmp/xauth_*")
-          machine.succeed("xauth merge /tmp/xauth_*")
-
-      with subtest("Check plasmashell started"):
-          machine.wait_until_succeeds("pgrep plasmashell")
-          machine.wait_for_window("Plasma Big Screen")
-    '';
-}
diff --git a/nixos/tests/plasma5-systemd-start.nix b/nixos/tests/plasma5-systemd-start.nix
deleted file mode 100644
index 6a62f356f839..000000000000
--- a/nixos/tests/plasma5-systemd-start.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ pkgs, ... }:
-
-{
-  name = "plasma5-systemd-start";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ oxalica ];
-  };
-
-  nodes.machine =
-    { ... }:
-
-    {
-      imports = [ ./common/user-account.nix ];
-      services.xserver = {
-        enable = true;
-        desktopManager.plasma5.enable = true;
-        desktopManager.plasma5.runUsingSystemd = true;
-      };
-
-      services.displayManager = {
-        sddm.enable = true;
-        defaultSession = "plasma";
-        autoLogin = {
-          enable = true;
-          user = "alice";
-        };
-      };
-    };
-
-  testScript =
-    { nodes, ... }:
-    ''
-      with subtest("Wait for login"):
-          start_all()
-          machine.wait_for_file("/tmp/xauth_*")
-          machine.succeed("xauth merge /tmp/xauth_*")
-
-      with subtest("Check plasmashell started"):
-          machine.wait_until_succeeds("pgrep plasmashell")
-          machine.wait_for_window("^Desktop ")
-
-      status, result = machine.systemctl('--no-pager show plasma-plasmashell.service', user='alice')
-      assert status == 0, 'Service not found'
-      assert 'ActiveState=active' in result.split('\n'), 'Systemd service not active'
-    '';
-}
diff --git a/nixos/tests/plasma5.nix b/nixos/tests/plasma5.nix
deleted file mode 100644
index 7fe677feae92..000000000000
--- a/nixos/tests/plasma5.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ pkgs, ... }:
-
-{
-  name = "plasma5";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ ttuegel ];
-  };
-
-  nodes.machine =
-    { ... }:
-
-    {
-      imports = [ ./common/user-account.nix ];
-      services.xserver.enable = true;
-      services.displayManager.sddm.enable = true;
-      services.displayManager.defaultSession = "plasma";
-      services.xserver.desktopManager.plasma5.enable = true;
-      environment.plasma5.excludePackages = [ pkgs.plasma5Packages.elisa ];
-      services.displayManager.autoLogin = {
-        enable = true;
-        user = "alice";
-      };
-    };
-
-  testScript =
-    { nodes, ... }:
-    let
-      user = nodes.machine.users.users.alice;
-      xdo = "${pkgs.xdotool}/bin/xdotool";
-    in
-    ''
-      with subtest("Wait for login"):
-          start_all()
-          machine.wait_for_file("/tmp/xauth_*")
-          machine.succeed("xauth merge /tmp/xauth_*")
-
-      with subtest("Check plasmashell started"):
-          machine.wait_until_succeeds("pgrep plasmashell")
-          machine.wait_for_window("^Desktop ")
-
-      with subtest("Check that KDED is running"):
-          machine.succeed("pgrep kded5")
-
-      with subtest("Check that logging in has given the user ownership of devices"):
-          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
-
-      with subtest("Ensure Elisa is not installed"):
-          machine.fail("which elisa")
-
-      machine.succeed("su - ${user.name} -c 'xauth merge /tmp/xauth_*'")
-
-      with subtest("Run Dolphin"):
-          machine.execute("su - ${user.name} -c 'DISPLAY=:0.0 dolphin >&2 &'")
-          machine.wait_for_window(" Dolphin")
-
-      with subtest("Run Konsole"):
-          machine.execute("su - ${user.name} -c 'DISPLAY=:0.0 konsole >&2 &'")
-          machine.wait_for_window("Konsole")
-
-      with subtest("Run systemsettings"):
-          machine.execute("su - ${user.name} -c 'DISPLAY=:0.0 systemsettings5 >&2 &'")
-          machine.wait_for_window("Settings")
-
-      with subtest("Wait to get a screenshot"):
-          machine.execute(
-              "${xdo} key Alt+F1 sleep 10"
-          )
-          machine.screenshot("screen")
-    '';
-}
