From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/budgie: Move out from X11
Date: Sun, 11 Jan 2026 06:01:53 +0000
Message-ID: <478935.patch.7ba7683f7d86@nixpkgs.nixlore.dev>
In-Reply-To: <478935@nixpkgs.nixlore.dev>
References: <478935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478935/commits/7ba7683f7d864171543c7b3f6c2657ffa50f184f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Budgie 10.10 is wayland only.
---
 .../manual/release-notes/rl-2305.section.md   |   2 +-
 .../services/desktop-managers/budgie.nix      | 288 ++++++++++++++++++
 .../services/x11/desktop-managers/budgie.nix  | 281 -----------------
 .../services/x11/desktop-managers/default.nix |   2 +-
 nixos/tests/budgie.nix                        |  12 +-
 .../src/modules/nixos/main.py                 |   2 +-
 6 files changed, 296 insertions(+), 291 deletions(-)
 create mode 100644 nixos/modules/services/desktop-managers/budgie.nix
 delete mode 100644 nixos/modules/services/x11/desktop-managers/budgie.nix

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index d791ffe57acf..ac0a647e66a2 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -61,7 +61,7 @@ In addition to numerous new and updated packages, this release has the following
 
 - [blesh](https://github.com/akinomyoga/ble.sh), a line editor written in pure bash. Available as [programs.bash.blesh](#opt-programs.bash.blesh.enable).
 
-- [Budgie Desktop](https://github.com/BuddiesOfBudgie/budgie-desktop), a familiar, modern desktop environment. Available as [services.xserver.desktopManager.budgie](options.html#opt-services.xserver.desktopManager.budgie).
+- [Budgie Desktop](https://github.com/BuddiesOfBudgie/budgie-desktop), a familiar, modern desktop environment. Available as `services.xserver.desktopManager.budgie`.
 
 - [clash-verge](https://github.com/zzzgydi/clash-verge), a Clash GUI based on tauri. Available as [programs.clash-verge](#opt-programs.clash-verge.enable).
 
diff --git a/nixos/modules/services/desktop-managers/budgie.nix b/nixos/modules/services/desktop-managers/budgie.nix
new file mode 100644
index 000000000000..80511c4e9116
--- /dev/null
+++ b/nixos/modules/services/desktop-managers/budgie.nix
@@ -0,0 +1,288 @@
+{
+  lib,
+  pkgs,
+  config,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib)
+    concatMapStrings
+    literalExpression
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkOption
+    types
+    ;
+
+  cfg = config.services.desktopManager.budgie;
+
+  nixos-background-light = pkgs.nixos-artwork.wallpapers.nineish;
+  nixos-background-dark = pkgs.nixos-artwork.wallpapers.nineish-dark-gray;
+
+  nixos-gsettings-overrides = pkgs.budgie-gsettings-overrides.override {
+    inherit (cfg) extraGSettingsOverrides extraGSettingsOverridePackages;
+    inherit nixos-background-dark nixos-background-light;
+  };
+
+  nixos-background-info = pkgs.writeTextFile {
+    name = "nixos-background-info";
+    text = ''
+      <?xml version="1.0"?>
+      <!DOCTYPE wallpapers SYSTEM "gnome-wp-list.dtd">
+      <wallpapers>
+        <wallpaper deleted="false">
+          <name>Nineish</name>
+          <filename>${nixos-background-light.gnomeFilePath}</filename>
+          <options>zoom</options>
+          <shade_type>solid</shade_type>
+          <pcolor>#d1dcf8</pcolor>
+          <scolor>#e3ebfe</scolor>
+        </wallpaper>
+        <wallpaper deleted="false">
+          <name>Nineish Dark Gray</name>
+          <filename>${nixos-background-dark.gnomeFilePath}</filename>
+          <options>zoom</options>
+          <shade_type>solid</shade_type>
+          <pcolor>#151515</pcolor>
+          <scolor>#262626</scolor>
+        </wallpaper>
+      </wallpapers>
+    '';
+    destination = "/share/gnome-background-properties/nixos.xml";
+  };
+
+  budgie-control-center' = pkgs.budgie-control-center.override {
+    enableSshSocket = config.services.openssh.startWhenNeeded;
+  };
+
+  notExcluded = pkg: utils.disablePackageByName pkg config.environment.budgie.excludePackages;
+in
+{
+  meta.maintainers = lib.teams.budgie.members;
+
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "services" "xserver" "desktopManager" "budgie" ]
+      [ "services" "desktopManager" "budgie" ]
+    )
+  ];
+
+  options = {
+    services.desktopManager.budgie = {
+      enable = mkEnableOption "the Budgie desktop";
+
+      sessionPath = mkOption {
+        description = ''
+          Additional list of packages to be added to the session search path.
+          Useful for GSettings-conditional autostart.
+
+          Note that this should be a last resort; patching the package is preferred (see GPaste).
+        '';
+        type = types.listOf types.package;
+        default = [ ];
+        example = literalExpression "[ pkgs.gpaste ]";
+      };
+
+      extraGSettingsOverrides = mkOption {
+        description = "Additional GSettings overrides.";
+        type = types.lines;
+        default = "";
+      };
+
+      extraGSettingsOverridePackages = mkOption {
+        description = "List of packages for which GSettings are overridden.";
+        type = types.listOf types.path;
+        default = [ ];
+      };
+
+      extraPlugins = mkOption {
+        description = "Extra plugins for the Budgie desktop";
+        type = types.listOf types.package;
+        default = [ ];
+        example = literalExpression "[ pkgs.budgie-analogue-clock-applet ]";
+      };
+    };
+
+    environment.budgie.excludePackages = mkOption {
+      description = "Which packages Budgie should exclude from the default environment.";
+      type = types.listOf types.package;
+      default = [ ];
+      example = literalExpression "[ pkgs.mate-terminal ]";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    services.displayManager.sessionPackages = with pkgs; [
+      budgie-desktop
+    ];
+
+    services.xserver.displayManager.lightdm.greeters.slick = {
+      enable = mkDefault true;
+      theme = mkDefault {
+        name = "Qogir";
+        package = pkgs.qogir-theme;
+      };
+      iconTheme = mkDefault {
+        name = "Qogir";
+        package = pkgs.qogir-icon-theme;
+      };
+      cursorTheme = mkDefault {
+        name = "Qogir";
+        package = pkgs.qogir-icon-theme;
+      };
+    };
+
+    services.desktopManager.budgie.sessionPath = [ pkgs.budgie-desktop-view ];
+
+    environment.extraInit = ''
+      ${concatMapStrings (p: ''
+        if [ -d "${p}/share/gsettings-schemas/${p.name}" ]; then
+          export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${p}/share/gsettings-schemas/${p.name}
+        fi
+        if [ -d "${p}/lib/girepository-1.0" ]; then
+          export GI_TYPELIB_PATH=$GI_TYPELIB_PATH''${GI_TYPELIB_PATH:+:}${p}/lib/girepository-1.0
+          export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}${p}/lib
+        fi
+      '') cfg.sessionPath}
+    ''
+    + lib.optionalString config.services.gnome.gcr-ssh-agent.enable ''
+      # Hack: https://bugzilla.redhat.com/show_bug.cgi?id=2250704 still
+      # applies to sessions not managed by systemd.
+      if [ -z "$SSH_AUTH_SOCK" ] && [ -n "$XDG_RUNTIME_DIR" ]; then
+        export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
+      fi
+    '';
+
+    environment.systemPackages =
+      with pkgs;
+      [
+        # Budgie Desktop.
+        budgie-backgrounds
+        budgie-control-center'
+        (budgie-desktop-with-plugins.override { plugins = cfg.extraPlugins; })
+        budgie-desktop-view
+        budgie-screensaver
+        budgie-session
+
+        # Required by Budgie Menu.
+        gnome-menus
+
+        # Required by Budgie Control Center.
+        zenity
+
+        # Provides `gsettings`.
+        glib
+
+        # Update user directories.
+        xdg-user-dirs
+      ]
+      ++ lib.optional config.networking.networkmanager.enable pkgs.networkmanagerapplet
+      ++ (utils.removePackagesByName [
+        nemo
+        mate.eom
+        mate.pluma
+        mate.atril
+        mate.engrampa
+        mate.mate-calc
+        mate.mate-system-monitor
+        vlc
+
+        # Desktop themes.
+        qogir-theme
+        qogir-icon-theme
+        nixos-background-info
+
+        # Default settings.
+        nixos-gsettings-overrides
+      ] config.environment.budgie.excludePackages)
+      ++ cfg.sessionPath;
+
+    # Both budgie-desktop-view and nemo defaults to this emulator.
+    programs.gnome-terminal.enable = mkDefault (notExcluded pkgs.gnome-terminal);
+
+    # Fonts.
+    fonts.packages = [
+      pkgs.noto-fonts
+      pkgs.hack-font
+    ];
+    fonts.fontconfig.defaultFonts = {
+      sansSerif = mkDefault [ "Noto Sans" ];
+      monospace = mkDefault [ "Hack" ];
+    };
+
+    environment.pathsToLink = [
+      "/share" # TODO: https://github.com/NixOS/nixpkgs/issues/47173
+    ];
+
+    # GSettings overrides.
+    environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-overrides}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
+
+    # Required by Budgie Desktop.
+    services.xserver.updateDbusEnvironment = true;
+    programs.dconf.enable = true;
+
+    # Required by Budgie Screensaver.
+    security.pam.services.budgie-screensaver = { };
+
+    # Required by Budgie's Polkit Dialog.
+    security.polkit.enable = mkDefault true;
+
+    # Required by Budgie Panel plugins and/or Budgie Control Center panels.
+    networking.networkmanager.enable = mkDefault true; # for BCC's Network panel.
+    programs.nm-applet.enable = config.networking.networkmanager.enable; # Budgie has no Network applet.
+    programs.nm-applet.indicator = true; # Budgie uses AppIndicators.
+
+    hardware.bluetooth.enable = mkDefault true; # for Budgie's Status Indicator and BCC's Bluetooth panel.
+
+    xdg.portal.enable = mkDefault true; # for BCC's Applications panel.
+    xdg.portal.extraPortals = with pkgs; [
+      xdg-desktop-portal-gtk # provides a XDG Portals implementation.
+    ];
+    xdg.portal.configPackages = mkDefault [ pkgs.budgie-desktop ];
+
+    services.geoclue2.enable = mkDefault true; # for BCC's Privacy > Location Services panel.
+    services.upower.enable = config.powerManagement.enable; # for Budgie's Status Indicator and BCC's Power panel.
+    services.libinput.enable = mkDefault true; # for BCC's Mouse panel.
+    services.colord.enable = mkDefault true; # for BCC's Color panel.
+    services.gnome.at-spi2-core.enable = mkDefault true; # for BCC's A11y panel.
+    services.accounts-daemon.enable = mkDefault true; # for BCC's Users panel.
+    services.udisks2.enable = mkDefault true; # for BCC's Details panel.
+
+    # For BCC's Online Accounts panel.
+    services.gnome.gnome-online-accounts.enable = mkDefault true;
+
+    # For BCC's Printers panel.
+    services.printing.enable = mkDefault true;
+    services.system-config-printer.enable = config.services.printing.enable;
+
+    # For BCC's Sharing panel.
+    services.dleyna.enable = mkDefault true;
+    services.gnome.gnome-user-share.enable = mkDefault true;
+    services.gnome.rygel.enable = mkDefault true;
+
+    # Other default services.
+    services.gnome.evolution-data-server.enable = mkDefault true;
+    services.gnome.glib-networking.enable = mkDefault true;
+    services.gnome.gnome-keyring.enable = mkDefault true;
+    services.gnome.gcr-ssh-agent.enable = mkDefault true;
+    services.gnome.gnome-settings-daemon.enable = mkDefault true;
+    services.gvfs.enable = mkDefault true;
+
+    # Register packages for DBus.
+    services.dbus.packages = [
+      budgie-control-center'
+    ];
+
+    # Register packages for udev.
+    services.udev.packages = with pkgs; [
+      magpie
+    ];
+
+    # Shell integration for MATE Terminal.
+    programs.bash.vteIntegration = true;
+    programs.zsh.vteIntegration = true;
+  };
+}
diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
deleted file mode 100644
index 4ba659fd115e..000000000000
--- a/nixos/modules/services/x11/desktop-managers/budgie.nix
+++ /dev/null
@@ -1,281 +0,0 @@
-{
-  lib,
-  pkgs,
-  config,
-  utils,
-  ...
-}:
-
-let
-  inherit (lib)
-    concatMapStrings
-    literalExpression
-    mkDefault
-    mkEnableOption
-    mkIf
-    mkOption
-    types
-    ;
-
-  cfg = config.services.xserver.desktopManager.budgie;
-
-  nixos-background-light = pkgs.nixos-artwork.wallpapers.nineish;
-  nixos-background-dark = pkgs.nixos-artwork.wallpapers.nineish-dark-gray;
-
-  nixos-gsettings-overrides = pkgs.budgie-gsettings-overrides.override {
-    inherit (cfg) extraGSettingsOverrides extraGSettingsOverridePackages;
-    inherit nixos-background-dark nixos-background-light;
-  };
-
-  nixos-background-info = pkgs.writeTextFile {
-    name = "nixos-background-info";
-    text = ''
-      <?xml version="1.0"?>
-      <!DOCTYPE wallpapers SYSTEM "gnome-wp-list.dtd">
-      <wallpapers>
-        <wallpaper deleted="false">
-          <name>Nineish</name>
-          <filename>${nixos-background-light.gnomeFilePath}</filename>
-          <options>zoom</options>
-          <shade_type>solid</shade_type>
-          <pcolor>#d1dcf8</pcolor>
-          <scolor>#e3ebfe</scolor>
-        </wallpaper>
-        <wallpaper deleted="false">
-          <name>Nineish Dark Gray</name>
-          <filename>${nixos-background-dark.gnomeFilePath}</filename>
-          <options>zoom</options>
-          <shade_type>solid</shade_type>
-          <pcolor>#151515</pcolor>
-          <scolor>#262626</scolor>
-        </wallpaper>
-      </wallpapers>
-    '';
-    destination = "/share/gnome-background-properties/nixos.xml";
-  };
-
-  budgie-control-center' = pkgs.budgie-control-center.override {
-    enableSshSocket = config.services.openssh.startWhenNeeded;
-  };
-
-  notExcluded = pkg: utils.disablePackageByName pkg config.environment.budgie.excludePackages;
-in
-{
-  meta.maintainers = lib.teams.budgie.members;
-
-  options = {
-    services.xserver.desktopManager.budgie = {
-      enable = mkEnableOption "the Budgie desktop";
-
-      sessionPath = mkOption {
-        description = ''
-          Additional list of packages to be added to the session search path.
-          Useful for GSettings-conditional autostart.
-
-          Note that this should be a last resort; patching the package is preferred (see GPaste).
-        '';
-        type = types.listOf types.package;
-        default = [ ];
-        example = literalExpression "[ pkgs.gpaste ]";
-      };
-
-      extraGSettingsOverrides = mkOption {
-        description = "Additional GSettings overrides.";
-        type = types.lines;
-        default = "";
-      };
-
-      extraGSettingsOverridePackages = mkOption {
-        description = "List of packages for which GSettings are overridden.";
-        type = types.listOf types.path;
-        default = [ ];
-      };
-
-      extraPlugins = mkOption {
-        description = "Extra plugins for the Budgie desktop";
-        type = types.listOf types.package;
-        default = [ ];
-        example = literalExpression "[ pkgs.budgie-analogue-clock-applet ]";
-      };
-    };
-
-    environment.budgie.excludePackages = mkOption {
-      description = "Which packages Budgie should exclude from the default environment.";
-      type = types.listOf types.package;
-      default = [ ];
-      example = literalExpression "[ pkgs.mate-terminal ]";
-    };
-  };
-
-  config = mkIf cfg.enable {
-    services.displayManager.sessionPackages = with pkgs; [
-      budgie-desktop
-    ];
-
-    services.xserver.displayManager.lightdm.greeters.slick = {
-      enable = mkDefault true;
-      theme = mkDefault {
-        name = "Qogir";
-        package = pkgs.qogir-theme;
-      };
-      iconTheme = mkDefault {
-        name = "Qogir";
-        package = pkgs.qogir-icon-theme;
-      };
-      cursorTheme = mkDefault {
-        name = "Qogir";
-        package = pkgs.qogir-icon-theme;
-      };
-    };
-
-    services.xserver.desktopManager.budgie.sessionPath = [ pkgs.budgie-desktop-view ];
-
-    environment.extraInit = ''
-      ${concatMapStrings (p: ''
-        if [ -d "${p}/share/gsettings-schemas/${p.name}" ]; then
-          export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${p}/share/gsettings-schemas/${p.name}
-        fi
-        if [ -d "${p}/lib/girepository-1.0" ]; then
-          export GI_TYPELIB_PATH=$GI_TYPELIB_PATH''${GI_TYPELIB_PATH:+:}${p}/lib/girepository-1.0
-          export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}${p}/lib
-        fi
-      '') cfg.sessionPath}
-    ''
-    + lib.optionalString config.services.gnome.gcr-ssh-agent.enable ''
-      # Hack: https://bugzilla.redhat.com/show_bug.cgi?id=2250704 still
-      # applies to sessions not managed by systemd.
-      if [ -z "$SSH_AUTH_SOCK" ] && [ -n "$XDG_RUNTIME_DIR" ]; then
-        export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
-      fi
-    '';
-
-    environment.systemPackages =
-      with pkgs;
-      [
-        # Budgie Desktop.
-        budgie-backgrounds
-        budgie-control-center'
-        (budgie-desktop-with-plugins.override { plugins = cfg.extraPlugins; })
-        budgie-desktop-view
-        budgie-screensaver
-        budgie-session
-
-        # Required by Budgie Menu.
-        gnome-menus
-
-        # Required by Budgie Control Center.
-        zenity
-
-        # Provides `gsettings`.
-        glib
-
-        # Update user directories.
-        xdg-user-dirs
-      ]
-      ++ lib.optional config.networking.networkmanager.enable pkgs.networkmanagerapplet
-      ++ (utils.removePackagesByName [
-        nemo
-        mate.eom
-        mate.pluma
-        mate.atril
-        mate.engrampa
-        mate.mate-calc
-        mate.mate-system-monitor
-        vlc
-
-        # Desktop themes.
-        qogir-theme
-        qogir-icon-theme
-        nixos-background-info
-
-        # Default settings.
-        nixos-gsettings-overrides
-      ] config.environment.budgie.excludePackages)
-      ++ cfg.sessionPath;
-
-    # Both budgie-desktop-view and nemo defaults to this emulator.
-    programs.gnome-terminal.enable = mkDefault (notExcluded pkgs.gnome-terminal);
-
-    # Fonts.
-    fonts.packages = [
-      pkgs.noto-fonts
-      pkgs.hack-font
-    ];
-    fonts.fontconfig.defaultFonts = {
-      sansSerif = mkDefault [ "Noto Sans" ];
-      monospace = mkDefault [ "Hack" ];
-    };
-
-    environment.pathsToLink = [
-      "/share" # TODO: https://github.com/NixOS/nixpkgs/issues/47173
-    ];
-
-    # GSettings overrides.
-    environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-overrides}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
-
-    # Required by Budgie Desktop.
-    services.xserver.updateDbusEnvironment = true;
-    programs.dconf.enable = true;
-
-    # Required by Budgie Screensaver.
-    security.pam.services.budgie-screensaver = { };
-
-    # Required by Budgie's Polkit Dialog.
-    security.polkit.enable = mkDefault true;
-
-    # Required by Budgie Panel plugins and/or Budgie Control Center panels.
-    networking.networkmanager.enable = mkDefault true; # for BCC's Network panel.
-    programs.nm-applet.enable = config.networking.networkmanager.enable; # Budgie has no Network applet.
-    programs.nm-applet.indicator = true; # Budgie uses AppIndicators.
-
-    hardware.bluetooth.enable = mkDefault true; # for Budgie's Status Indicator and BCC's Bluetooth panel.
-
-    xdg.portal.enable = mkDefault true; # for BCC's Applications panel.
-    xdg.portal.extraPortals = with pkgs; [
-      xdg-desktop-portal-gtk # provides a XDG Portals implementation.
-    ];
-    xdg.portal.configPackages = mkDefault [ pkgs.budgie-desktop ];
-
-    services.geoclue2.enable = mkDefault true; # for BCC's Privacy > Location Services panel.
-    services.upower.enable = config.powerManagement.enable; # for Budgie's Status Indicator and BCC's Power panel.
-    services.libinput.enable = mkDefault true; # for BCC's Mouse panel.
-    services.colord.enable = mkDefault true; # for BCC's Color panel.
-    services.gnome.at-spi2-core.enable = mkDefault true; # for BCC's A11y panel.
-    services.accounts-daemon.enable = mkDefault true; # for BCC's Users panel.
-    services.udisks2.enable = mkDefault true; # for BCC's Details panel.
-
-    # For BCC's Online Accounts panel.
-    services.gnome.gnome-online-accounts.enable = mkDefault true;
-
-    # For BCC's Printers panel.
-    services.printing.enable = mkDefault true;
-    services.system-config-printer.enable = config.services.printing.enable;
-
-    # For BCC's Sharing panel.
-    services.dleyna.enable = mkDefault true;
-    services.gnome.gnome-user-share.enable = mkDefault true;
-    services.gnome.rygel.enable = mkDefault true;
-
-    # Other default services.
-    services.gnome.evolution-data-server.enable = mkDefault true;
-    services.gnome.glib-networking.enable = mkDefault true;
-    services.gnome.gnome-keyring.enable = mkDefault true;
-    services.gnome.gcr-ssh-agent.enable = mkDefault true;
-    services.gnome.gnome-settings-daemon.enable = mkDefault true;
-    services.gvfs.enable = mkDefault true;
-
-    # Register packages for DBus.
-    services.dbus.packages = [
-      budgie-control-center'
-    ];
-
-    # Register packages for udev.
-    services.udev.packages = with pkgs; [
-      magpie
-    ];
-
-    # Shell integration for MATE Terminal.
-    programs.bash.vteIntegration = true;
-    programs.zsh.vteIntegration = true;
-  };
-}
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 528a049b3582..7ff8cabe244a 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -37,7 +37,7 @@ in
     ./surf-display.nix
     ./cde.nix
     ./cinnamon.nix
-    ./budgie.nix
+    ../../desktop-managers/budgie.nix
     ../../desktop-managers/lomiri.nix
     ../../desktop-managers/cosmic.nix
     ../../desktop-managers/gnome.nix
diff --git a/nixos/tests/budgie.nix b/nixos/tests/budgie.nix
index 6fbf13ca9111..a9bb55756797 100644
--- a/nixos/tests/budgie.nix
+++ b/nixos/tests/budgie.nix
@@ -12,20 +12,18 @@
       ];
 
       services.xserver.enable = true;
+      services.xserver.displayManager.lightdm.enable = true;
 
-      services.xserver.displayManager = {
-        lightdm.enable = true;
-        autoLogin = {
-          enable = true;
-          user = "alice";
-        };
+      services.displayManager.autoLogin = {
+        enable = true;
+        user = "alice";
       };
 
       # We don't ship gnome-text-editor in Budgie module, we add this line mainly
       # to catch eval issues related to this option.
       environment.budgie.excludePackages = [ pkgs.gnome-text-editor ];
 
-      services.xserver.desktopManager.budgie = {
+      services.desktopManager.budgie = {
         enable = true;
         extraPlugins = [
           pkgs.budgie-analogue-clock-applet
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
index 261a03cc9a8c..5987724728f8 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
@@ -197,7 +197,7 @@ cfgbudgie = """  # Enable the X11 windowing system.
 
   # Enable the Budgie Desktop environment.
   services.xserver.displayManager.lightdm.enable = true;
-  services.xserver.desktopManager.budgie.enable = true;
+  services.desktopManager.budgie.enable = true;
 
 """
 
