From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/59] nixos: remove Deepin
Date: Sat, 02 Aug 2025 07:02:05 +0000
Message-ID: <430298.patch.314fe5f12f46@nixpkgs.nixlore.dev>
In-Reply-To: <430298@nixpkgs.nixlore.dev>
References: <430298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430298/commits/314fe5f12f46e864ed9e41471680d8dba0c77acd
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   4 -
 nixos/modules/rename.nix                      |  10 +
 .../services/desktops/deepin/app-services.nix |  46 ----
 .../services/desktops/deepin/dde-api.nix      |  51 ----
 .../services/desktops/deepin/dde-daemon.nix   |  41 ---
 .../desktops/deepin/deepin-anything.nix       |  43 ----
 .../services/x11/desktop-managers/deepin.nix  | 233 ------------------
 .../services/x11/desktop-managers/default.nix |   1 -
 nixos/release.nix                             |   9 -
 nixos/tests/all-tests.nix                     |   1 -
 nixos/tests/deepin.nix                        |  55 -----
 nixos/tests/terminal-emulators.nix            |   2 -
 .../src/config/modules/packagechooser.conf    |   8 -
 .../src/modules/nixos/main.py                 |  11 -
 14 files changed, 10 insertions(+), 505 deletions(-)
 delete mode 100644 nixos/modules/services/desktops/deepin/app-services.nix
 delete mode 100644 nixos/modules/services/desktops/deepin/dde-api.nix
 delete mode 100644 nixos/modules/services/desktops/deepin/dde-daemon.nix
 delete mode 100644 nixos/modules/services/desktops/deepin/deepin-anything.nix
 delete mode 100644 nixos/modules/services/x11/desktop-managers/deepin.nix
 delete mode 100644 nixos/tests/deepin.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8713082efb4c..9415089e180e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -543,10 +543,6 @@
   ./services/desktops/blueman.nix
   ./services/desktops/bonsaid.nix
   ./services/desktops/cpupower-gui.nix
-  ./services/desktops/deepin/app-services.nix
-  ./services/desktops/deepin/dde-api.nix
-  ./services/desktops/deepin/dde-daemon.nix
-  ./services/desktops/deepin/deepin-anything.nix
   ./services/desktops/dleyna.nix
   ./services/desktops/espanso.nix
   ./services/desktops/flatpak.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index 4934df421eeb..d2c016861133 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -127,6 +127,10 @@ in
       "services"
       "dd-agent"
     ] "dd-agent was removed from nixpkgs in favor of the newer datadog-agent.")
+    (mkRemovedOptionModule [
+      "services"
+      "deepin"
+    ] "the Deepin desktop environment has been removed from nixpkgs due to lack of maintenance.")
     (mkRemovedOptionModule [ "services" "dnscrypt-proxy" ] "Use services.dnscrypt-proxy2 instead")
     (mkRemovedOptionModule [ "services" "dnscrypt-wrapper" ] ''
       The dnscrypt-wrapper module was removed since the project has been effectively unmaintained since 2018;
@@ -271,6 +275,12 @@ in
       "desktopManager"
       "plasma5"
     ] "the Plasma 5 desktop environment has been removed from nixpkgs, as it has reached EOL upstream.")
+    (mkRemovedOptionModule [
+      "services"
+      "xserver"
+      "desktopManager"
+      "deepin"
+    ] "the Deepin desktop environment has been removed from nixpkgs due to lack of maintenance.")
     (mkRemovedOptionModule [ "services" "xserver" "multitouch" ] ''
       services.xserver.multitouch (which uses xf86_input_mtrack) has been removed
       as the underlying package isn't being maintained. Working alternatives are
diff --git a/nixos/modules/services/desktops/deepin/app-services.nix b/nixos/modules/services/desktops/deepin/app-services.nix
deleted file mode 100644
index 270889b66f92..000000000000
--- a/nixos/modules/services/desktops/deepin/app-services.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-{
-
-  meta = {
-    maintainers = lib.teams.deepin.members;
-  };
-
-  ###### interface
-
-  options = {
-
-    services.deepin.app-services = {
-
-      enable = lib.mkEnableOption "service collection of DDE applications, including dconfig-center";
-
-    };
-
-  };
-
-  ###### implementation
-
-  config = lib.mkIf config.services.deepin.app-services.enable {
-
-    users.groups.dde-dconfig-daemon = { };
-    users.users.dde-dconfig-daemon = {
-      description = "Dconfig daemon user";
-      home = "/var/lib/dde-dconfig-daemon";
-      createHome = true;
-      group = "dde-dconfig-daemon";
-      isSystemUser = true;
-    };
-
-    environment.systemPackages = [ pkgs.deepin.dde-app-services ];
-    systemd.packages = [ pkgs.deepin.dde-app-services ];
-    services.dbus.packages = [ pkgs.deepin.dde-app-services ];
-
-    environment.pathsToLink = [ "/share/dsg" ];
-
-  };
-
-}
diff --git a/nixos/modules/services/desktops/deepin/dde-api.nix b/nixos/modules/services/desktops/deepin/dde-api.nix
deleted file mode 100644
index 9994c4359e9a..000000000000
--- a/nixos/modules/services/desktops/deepin/dde-api.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-{
-
-  meta = {
-    maintainers = lib.teams.deepin.members;
-  };
-
-  ###### interface
-
-  options = {
-
-    services.deepin.dde-api = {
-
-      enable = lib.mkEnableOption ''
-        the DDE API, which provides some dbus interfaces that is used for screen zone detecting,
-        thumbnail generating, and sound playing in Deepin Desktop Environment
-      '';
-
-    };
-
-  };
-
-  ###### implementation
-
-  config = lib.mkIf config.services.deepin.dde-api.enable {
-
-    environment.systemPackages = [ pkgs.deepin.dde-api ];
-
-    services.dbus.packages = [ pkgs.deepin.dde-api ];
-
-    systemd.packages = [ pkgs.deepin.dde-api ];
-
-    environment.pathsToLink = [ "/lib/deepin-api" ];
-
-    users.groups.deepin-sound-player = { };
-    users.users.deepin-sound-player = {
-      description = "Deepin sound player";
-      home = "/var/lib/deepin-sound-player";
-      createHome = true;
-      group = "deepin-sound-player";
-      isSystemUser = true;
-    };
-
-  };
-
-}
diff --git a/nixos/modules/services/desktops/deepin/dde-daemon.nix b/nixos/modules/services/desktops/deepin/dde-daemon.nix
deleted file mode 100644
index 809b2a3fec6d..000000000000
--- a/nixos/modules/services/desktops/deepin/dde-daemon.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-{
-
-  meta = {
-    maintainers = lib.teams.deepin.members;
-  };
-
-  ###### interface
-
-  options = {
-
-    services.deepin.dde-daemon = {
-
-      enable = lib.mkEnableOption "daemon for handling the deepin session settings";
-
-    };
-
-  };
-
-  ###### implementation
-
-  config = lib.mkIf config.services.deepin.dde-daemon.enable {
-
-    environment.systemPackages = [ pkgs.deepin.dde-daemon ];
-
-    services.dbus.packages = [ pkgs.deepin.dde-daemon ];
-
-    services.udev.packages = [ pkgs.deepin.dde-daemon ];
-
-    systemd.packages = [ pkgs.deepin.dde-daemon ];
-
-    environment.pathsToLink = [ "/lib/deepin-daemon" ];
-
-  };
-
-}
diff --git a/nixos/modules/services/desktops/deepin/deepin-anything.nix b/nixos/modules/services/desktops/deepin/deepin-anything.nix
deleted file mode 100644
index 9b69e6442edb..000000000000
--- a/nixos/modules/services/desktops/deepin/deepin-anything.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-
-{
-
-  meta = {
-    maintainers = lib.teams.deepin.members;
-  };
-
-  options = {
-
-    services.deepin.deepin-anything = {
-
-      enable = lib.mkEnableOption "deepin anything file search tool";
-
-    };
-
-  };
-
-  config = lib.mkIf config.services.deepin.dde-api.enable {
-    environment.systemPackages = [ pkgs.deepin.deepin-anything ];
-
-    services.dbus.packages = [ pkgs.deepin.deepin-anything ];
-
-    users.groups.deepin-anything = { };
-
-    users.users.deepin-anything = {
-      description = "Deepin Anything Server";
-      home = "/var/lib/deepin-anything";
-      createHome = true;
-      group = "deepin-anything";
-      isSystemUser = true;
-    };
-
-    boot.extraModulePackages = [ config.boot.kernelPackages.deepin-anything-module ];
-    boot.kernelModules = [ "vfs_monitor" ];
-  };
-
-}
diff --git a/nixos/modules/services/x11/desktop-managers/deepin.nix b/nixos/modules/services/x11/desktop-managers/deepin.nix
deleted file mode 100644
index 2735ef19aa77..000000000000
--- a/nixos/modules/services/x11/desktop-managers/deepin.nix
+++ /dev/null
@@ -1,233 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  utils,
-  ...
-}:
-
-with lib;
-
-let
-  xcfg = config.services.xserver;
-  cfg = xcfg.desktopManager.deepin;
-
-  nixos-gsettings-overrides = pkgs.deepin.dde-gsettings-schemas.override {
-    extraGSettingsOverridePackages = cfg.extraGSettingsOverridePackages;
-    extraGSettingsOverrides = cfg.extraGSettingsOverrides;
-  };
-in
-{
-  options = {
-
-    services.xserver.desktopManager.deepin = {
-      enable = mkEnableOption "Deepin desktop manager";
-      extraGSettingsOverrides = mkOption {
-        default = "";
-        type = types.lines;
-        description = "Additional gsettings overrides.";
-      };
-      extraGSettingsOverridePackages = mkOption {
-        default = [ ];
-        type = types.listOf types.path;
-        description = "List of packages for which gsettings are overridden.";
-      };
-    };
-
-    environment.deepin.excludePackages = mkOption {
-      default = [ ];
-      type = types.listOf types.package;
-      description = "List of default packages to exclude from the configuration";
-    };
-
-  };
-
-  config = mkIf cfg.enable {
-    services.displayManager.sessionPackages = [ pkgs.deepin.dde-session ];
-    services.displayManager.defaultSession = mkDefault "dde-x11";
-
-    # Update the DBus activation environment after launching the desktop manager.
-    services.xserver.displayManager.sessionCommands = ''
-      ${lib.getBin pkgs.dbus}/bin/dbus-update-activation-environment --systemd --all
-    '';
-
-    hardware.bluetooth.enable = mkDefault true;
-    security.polkit.enable = true;
-
-    services.deepin.dde-daemon.enable = mkForce true;
-    services.deepin.dde-api.enable = mkForce true;
-    services.deepin.app-services.enable = mkForce true;
-
-    services.colord.enable = mkDefault true;
-    services.accounts-daemon.enable = mkDefault true;
-    services.gvfs.enable = mkDefault true;
-    services.gnome.glib-networking.enable = mkDefault true;
-    services.gnome.gnome-keyring.enable = mkDefault true;
-    services.gnome.gcr-ssh-agent.enable = mkDefault true;
-    services.bamf.enable = mkDefault true;
-
-    services.libinput.enable = mkDefault true;
-    services.udisks2.enable = true;
-    services.upower.enable = mkDefault config.powerManagement.enable;
-    networking.networkmanager.enable = mkDefault true;
-    programs.dconf.enable = mkDefault true;
-    programs.gnupg.agent.pinentryPackage = mkDefault pkgs.pinentry-qt;
-
-    fonts.packages = with pkgs; [ noto-fonts ];
-    xdg.mime.enable = true;
-    xdg.menus.enable = true;
-    xdg.icons.enable = true;
-    xdg.portal.enable = mkDefault true;
-    xdg.portal.extraPortals = mkDefault [
-      pkgs.xdg-desktop-portal-gtk
-    ];
-
-    # https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1722839259
-    xdg.portal.config.deepin.default = mkDefault [ "gtk" ];
-
-    environment.sessionVariables = {
-      NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-overrides}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
-      DDE_POLKIT_AGENT_PLUGINS_DIRS = [ "${pkgs.deepin.dpa-ext-gnomekeyring}/lib/polkit-1-dde/plugins" ];
-    };
-
-    environment.pathsToLink = [
-      "/lib/dde-dock/plugins"
-      "/lib/dde-control-center"
-      "/lib/dde-session-shell"
-      "/lib/dde-file-manager"
-      "/share/backgrounds"
-      "/share/wallpapers"
-      "/share/dde-daemon"
-      "/share/dsg"
-      "/share/deepin-themes"
-      "/share/deepin"
-      "/share/dde-shell"
-    ];
-
-    environment.etc = {
-      "deepin-installer.conf".text = ''
-        system_info_vendor_name="Copyright (c) 2003-2024 NixOS contributors"
-      '';
-    };
-
-    systemd.tmpfiles.rules = [
-      "d /var/lib/AccountsService 0775 root root - -"
-      "C /var/lib/AccountsService/icons 0775 root root - ${pkgs.deepin.dde-account-faces}/var/lib/AccountsService/icons"
-    ];
-
-    security.pam.services.dde-lock.text = ''
-      # original at {dde-session-shell}/etc/pam.d/dde-lock
-      auth      substack      login
-      account   include       login
-      password  substack      login
-      session   include       login
-    '';
-
-    environment.systemPackages =
-      with pkgs;
-      with deepin;
-      let
-        requiredPackages = [
-          pciutils # for dtkcore/startdde
-          xdotool # for dde-daemon
-          glib # for gsettings program / gdbus
-          gtk3 # for gtk-launch program
-          xdg-user-dirs # Update user dirs
-          util-linux # runuser
-          polkit_gnome
-          librsvg # dde-api use rsvg-convert
-          lshw # for dtkcore
-          libsForQt5.kde-gtk-config # deepin-api/gtk-thumbnailer need
-          libsForQt5.kglobalaccel
-          xsettingsd # lightdm-deepin-greeter
-          dtkcommon
-          dtkcore
-          dtkgui
-          dtkwidget
-          dtkdeclarative
-          qt5platform-plugins
-          qt6platform-plugins
-          qt5integration
-          qt6integration
-          deepin-pw-check
-
-          dde-account-faces
-          deepin-icon-theme
-          deepin-desktop-theme
-          deepin-sound-theme
-          deepin-gtk-theme
-          deepin-wallpapers
-          deepin-desktop-base
-
-          startdde
-          dde-shell
-          dde-launchpad
-          dde-session-ui
-          dde-session-shell
-          dde-file-manager
-          dde-control-center
-          dde-network-core
-          dde-clipboard
-          dde-polkit-agent
-          dpa-ext-gnomekeyring
-          deepin-desktop-schemas
-          deepin-kwin
-          dde-session
-          dde-widgets
-          dde-appearance
-          dde-application-manager
-          deepin-service-manager
-          dde-api-proxy
-          dde-tray-loader
-        ];
-        optionalPackages = [
-          dde-calendar
-          dde-grand-search
-          deepin-terminal
-          onboard # dde-dock plugin
-          deepin-calculator
-          deepin-compressor
-          deepin-editor
-          deepin-system-monitor
-          deepin-shortcut-viewer
-        ];
-      in
-      requiredPackages
-      ++ utils.removePackagesByName optionalPackages config.environment.deepin.excludePackages;
-
-    services.dbus.packages = with pkgs.deepin; [
-      dde-shell
-      dde-launchpad
-      dde-session-ui
-      dde-session-shell
-      dde-file-manager
-      dde-control-center
-      dde-calendar
-      dde-clipboard
-      deepin-kwin
-      deepin-pw-check
-      dde-widgets
-      dde-session
-      dde-appearance
-      dde-application-manager
-      deepin-service-manager
-      dde-grand-search
-      dde-api-proxy
-    ];
-
-    systemd.packages = with pkgs.deepin; [
-      dde-shell
-      dde-launchpad
-      dde-file-manager
-      dde-calendar
-      dde-clipboard
-      deepin-kwin
-      dde-appearance
-      dde-widgets
-      dde-session
-      dde-application-manager
-      deepin-service-manager
-      dde-api-proxy
-    ];
-  };
-}
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 6219d11fda05..25fc53285aa7 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -38,7 +38,6 @@ in
     ./cde.nix
     ./cinnamon.nix
     ./budgie.nix
-    ./deepin.nix
     ../../desktop-managers/lomiri.nix
     ../../desktop-managers/cosmic.nix
     ../../desktop-managers/gnome.nix
diff --git a/nixos/release.nix b/nixos/release.nix
index 1000bf9c6bc7..207d76704b5e 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -623,15 +623,6 @@ rec {
       }
     );
 
-    deepin = makeClosure (
-      { ... }:
-      {
-        services.xserver.enable = true;
-        services.xserver.displayManager.lightdm.enable = true;
-        services.xserver.desktopManager.deepin.enable = true;
-      }
-    );
-
     # Linux/Apache/PostgreSQL/PHP stack.
     lapp = makeClosure (
       { pkgs, ... }:
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 30972cc6c516..9631036f035c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -423,7 +423,6 @@ in
   dconf = runTest ./dconf.nix;
   ddns-updater = runTest ./ddns-updater.nix;
   deconz = runTest ./deconz.nix;
-  deepin = runTest ./deepin.nix;
   deluge = runTest ./deluge.nix;
   dendrite = runTest ./matrix/dendrite.nix;
   dependency-track = runTest ./dependency-track.nix;
diff --git a/nixos/tests/deepin.nix b/nixos/tests/deepin.nix
deleted file mode 100644
index 677e58942079..000000000000
--- a/nixos/tests/deepin.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ pkgs, lib, ... }:
-{
-  name = "deepin";
-
-  meta.maintainers = lib.teams.deepin.members;
-
-  nodes.machine =
-    { ... }:
-    {
-      imports = [
-        ./common/user-account.nix
-      ];
-
-      virtualisation.memorySize = 2048;
-
-      services.xserver.enable = true;
-
-      services.xserver.displayManager = {
-        lightdm.enable = true;
-        autoLogin = {
-          enable = true;
-          user = "alice";
-        };
-      };
-
-      services.xserver.desktopManager.deepin.enable = true;
-    };
-
-  testScript =
-    { nodes, ... }:
-    let
-      user = nodes.machine.users.users.alice;
-    in
-    ''
-      with subtest("Wait for login"):
-          machine.wait_for_x()
-          machine.wait_for_file("${user.home}/.Xauthority")
-          machine.succeed("xauth merge ${user.home}/.Xauthority")
-
-      with subtest("Check that logging in has given the user ownership of devices"):
-          machine.succeed("getfacl -p /dev/snd/timer | grep -q ${user.name}")
-
-      with subtest("Check if Deepin session components actually start"):
-          machine.wait_until_succeeds("pgrep -f dde-session-daemon")
-          machine.wait_for_window("dde-session-daemon")
-          machine.wait_until_succeeds("pgrep -f dde-desktop")
-          machine.wait_for_window("dde-desktop")
-
-      with subtest("Open deepin-terminal"):
-          machine.succeed("su - ${user.name} -c 'DISPLAY=:0 deepin-terminal >&2 &'")
-          machine.wait_for_window("deepin-terminal")
-          machine.sleep(20)
-          machine.screenshot("screen")
-    '';
-}
diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index dfa5d9150ba5..fa8ab05fd5ea 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -36,8 +36,6 @@ let
 
     darktile.pkg = p: p.darktile;
 
-    deepin-terminal.pkg = p: p.deepin.deepin-terminal;
-
     eterm.pkg = p: p.eterm;
     eterm.executable = "Eterm";
     eterm.pinkValue = "#D40055";
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/packagechooser.conf b/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/packagechooser.conf
index de647152fb83..362084beda17 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/packagechooser.conf
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/config/modules/packagechooser.conf
@@ -90,14 +90,6 @@ items:
                     Learn more at <a href=\"https://docs.buddiesofbudgie.org/\">buddiesofbudgie.org</a></html>"
       screenshot: "images/budgie.jpg"
 
-    - id: deepin
-      packages: [ deepin ]
-      name: Deepin
-      description: "<html>The Deepin Desktop Environment is an elegant, easy to use and reliable desktop environment.<br/>
-                    <br/>
-                    Learn more at <a href=\"https://www.deepin.org/\">deepin.org</a></html>"
-      screenshot: "images/deepin.jpg"
-
     - id: ""
       packages: []
       name: "No desktop"
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
index 017fb01b737d..d947fdf296b8 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
@@ -201,15 +201,6 @@ cfgbudgie = """  # Enable the X11 windowing system.
 
 """
 
-cfgdeepin = """  # Enable the X11 windowing system.
-  services.xserver.enable = true;
-
-  # Enable the Deepin Desktop Environment.
-  services.xserver.displayManager.lightdm.enable = true;
-  services.xserver.desktopManager.deepin.enable = true;
-
-"""
-
 cfgkeymap = """  # Configure keymap in X11
   services.xserver.xkb = {
     layout = "@@kblayout@@";
@@ -589,8 +580,6 @@ def run():
         cfg += cfglumina
     elif gs.value("packagechooser_packagechooser") == "budgie":
         cfg += cfgbudgie
-    elif gs.value("packagechooser_packagechooser") == "deepin":
-        cfg += cfgdeepin
 
     if (
         gs.value("keyboardLayout") is not None
