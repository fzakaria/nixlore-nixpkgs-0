From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] nixos/cinnamon: Move out of X11
Date: Sun, 15 Nov 2026 05:49:28 +0000
Message-ID: <588480.patch.2eaa8660aca8@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/2eaa8660aca819e7685ea8825aae04a1e6325d59
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cinnamon wayland is no longer experimental.
---
 .github/labeler.yml                           |   2 +-
 nixos/modules/programs/gpaste.nix             |   2 +-
 nixos/modules/programs/zoom-us.nix            |   2 +-
 .../services/desktop-managers/cinnamon.nix    | 311 ++++++++++++++++++
 .../x11/desktop-managers/cinnamon.nix         | 304 -----------------
 .../services/x11/desktop-managers/default.nix |   2 +-
 nixos/tests/cinnamon-wayland.nix              |   4 +-
 nixos/tests/cinnamon.nix                      |   4 +-
 .../src/modules/nixos/main.py                 |   2 +-
 9 files changed, 320 insertions(+), 313 deletions(-)
 create mode 100644 nixos/modules/services/desktop-managers/cinnamon.nix
 delete mode 100644 nixos/modules/services/x11/desktop-managers/cinnamon.nix

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 51a10a54daac..4008794bad41 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -26,7 +26,7 @@
   - any:
       - changed-files:
           - any-glob-to-any-file:
-              - nixos/modules/services/x11/desktop-managers/cinnamon.nix
+              - nixos/modules/services/desktop-managers/cinnamon.nix
               - nixos/tests/cinnamon.nix
               - nixos/tests/cinnamon-wayland.nix
               - pkgs/by-name/ci/cinnamon/**/*
diff --git a/nixos/modules/programs/gpaste.nix b/nixos/modules/programs/gpaste.nix
index 4918edc95bfa..11609c9b691a 100644
--- a/nixos/modules/programs/gpaste.nix
+++ b/nixos/modules/programs/gpaste.nix
@@ -29,6 +29,6 @@
     # gnome-control-center crashes in Keyboard Shortcuts pane without the GSettings schemas.
     services.desktopManager.gnome.sessionPath = [ pkgs.gpaste ];
     # gpaste-reloaded applet doesn't work without the typelib
-    services.xserver.desktopManager.cinnamon.sessionPath = [ pkgs.gpaste ];
+    services.desktopManager.cinnamon.sessionPath = [ pkgs.gpaste ];
   };
 }
diff --git a/nixos/modules/programs/zoom-us.nix b/nixos/modules/programs/zoom-us.nix
index f1626849215b..5398d1be4f20 100644
--- a/nixos/modules/programs/zoom-us.nix
+++ b/nixos/modules/programs/zoom-us.nix
@@ -46,7 +46,7 @@
         # The site claims that it's also used for Xfce4 and MATE; consider adding those to the
         # default in the future.
         xappXdgDesktopPortalSupport =
-          prev.xappXdgDesktopPortalSupport or config.services.xserver.desktopManager.cinnamon.enable;
+          prev.xappXdgDesktopPortalSupport or config.services.desktopManager.cinnamon.enable;
 
         # Finally, if the `xdg.portal.enable` option is set somehow, use the `targetPkgs` function
         # to add those relevant packages in.
diff --git a/nixos/modules/services/desktop-managers/cinnamon.nix b/nixos/modules/services/desktop-managers/cinnamon.nix
new file mode 100644
index 000000000000..a4671c263557
--- /dev/null
+++ b/nixos/modules/services/desktop-managers/cinnamon.nix
@@ -0,0 +1,311 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+with lib;
+
+let
+
+  cfg = config.services.desktopManager.cinnamon;
+  serviceCfg = config.services.cinnamon;
+
+  nixos-gsettings-overrides = pkgs.cinnamon-gsettings-overrides.override {
+    extraGSettingsOverridePackages = cfg.extraGSettingsOverridePackages;
+    extraGSettingsOverrides = cfg.extraGSettingsOverrides;
+  };
+
+  notExcluded = pkg: utils.disablePackageByName pkg config.environment.cinnamon.excludePackages;
+in
+
+{
+  imports = [
+    (mkRenamedOptionModule
+      [ "services" "xserver" "desktopManager" "cinnamon" ]
+      [ "services" "desktopManager" "cinnamon" ]
+    )
+  ];
+
+  options = {
+    services.cinnamon = {
+      apps.enable = mkEnableOption "Cinnamon default applications";
+    };
+
+    services.desktopManager.cinnamon = {
+      enable = mkEnableOption "the cinnamon desktop manager";
+
+      sessionPath = mkOption {
+        default = [ ];
+        type = types.listOf types.package;
+        example = literalExpression "[ pkgs.gpaste ]";
+        description = ''
+          Additional list of packages to be added to the session search path.
+          Useful for GSettings-conditional autostart.
+
+          Note that this should be a last resort; patching the package is preferred (see GPaste).
+        '';
+      };
+
+      extraGSettingsOverrides = mkOption {
+        default = "";
+        type = types.lines;
+        description = "Additional gsettings overrides.";
+      };
+
+      extraGSettingsOverridePackages = mkOption {
+        default = [ ];
+        type = types.listOf types.path;
+        description = "List of packages for which gsettings are overridden.";
+      };
+    };
+
+    environment.cinnamon.excludePackages = mkOption {
+      default = [ ];
+      example = literalExpression "[ pkgs.blueman ]";
+      type = types.listOf types.package;
+      description = "Which packages cinnamon should exclude from the default environment";
+    };
+
+  };
+
+  config = mkMerge [
+    (mkIf cfg.enable {
+      services.displayManager.sessionPackages = [ pkgs.cinnamon ];
+
+      services.xserver.displayManager.lightdm.greeters.slick = {
+        enable = mkDefault true;
+
+        # Taken from mint-artwork.gschema.override
+        theme = mkIf (notExcluded pkgs.mint-themes) {
+          name = mkDefault "Mint-Y-Aqua";
+          package = mkDefault pkgs.mint-themes;
+        };
+        iconTheme = mkIf (notExcluded pkgs.mint-y-icons) {
+          name = mkDefault "Mint-Y-Sand";
+          package = mkDefault pkgs.mint-y-icons;
+        };
+        cursorTheme = mkIf (notExcluded pkgs.mint-cursor-themes) {
+          name = mkDefault "Bibata-Modern-Classic";
+          package = mkDefault pkgs.mint-cursor-themes;
+        };
+      };
+
+      # Have to take care of GDM + Cinnamon on Wayland users
+      environment.extraInit = ''
+        ${concatMapStrings (p: ''
+          if [ -d "${p}/share/gsettings-schemas/${p.name}" ]; then
+            export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${p}/share/gsettings-schemas/${p.name}
+          fi
+
+          if [ -d "${p}/lib/girepository-1.0" ]; then
+            export GI_TYPELIB_PATH=$GI_TYPELIB_PATH''${GI_TYPELIB_PATH:+:}${p}/lib/girepository-1.0
+            export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}${p}/lib
+          fi
+        '') cfg.sessionPath}
+      ''
+      + lib.optionalString config.services.gnome.gcr-ssh-agent.enable ''
+        # Hack: https://bugzilla.redhat.com/show_bug.cgi?id=2250704 still
+        # applies to sessions not managed by systemd.
+        if [ -z "$SSH_AUTH_SOCK" ] && [ -n "$XDG_RUNTIME_DIR" ]; then
+          export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
+        fi
+      '';
+
+      # Default services
+      services.blueman.enable = mkDefault (notExcluded pkgs.blueman);
+      services.hardware.bolt.enable = mkDefault (notExcluded pkgs.bolt);
+      hardware.bluetooth.enable = mkDefault true;
+      security.polkit = {
+        enable = true;
+        enablePkexecWrapper = lib.mkDefault true;
+      };
+      services.accounts-daemon.enable = true;
+      services.dbus.packages = with pkgs; [
+        cinnamon
+        cinnamon-screensaver
+        nemo-with-extensions
+        xapp
+      ];
+      systemd.packages =
+        with pkgs;
+        [
+          cinnamon
+          cinnamon-session
+        ]
+        ++ utils.removePackagesByName [
+          xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
+          xdg-user-dirs-gtk
+        ] config.environment.cinnamon.excludePackages;
+      services.cinnamon.apps.enable = mkDefault true;
+      services.gnome.evolution-data-server.enable = true;
+      services.gnome.glib-networking.enable = true;
+      services.gnome.gnome-keyring.enable = true;
+      services.gnome.gnome-online-accounts.enable = mkDefault true;
+      services.gnome.gcr-ssh-agent.enable = mkDefault true;
+      services.gvfs.enable = true;
+      services.power-profiles-daemon.enable = mkDefault true;
+      services.switcherooControl.enable = mkDefault true; # xapp-gpu-offload-helper
+      services.touchegg.enable = mkDefault true;
+      services.udisks2.enable = true;
+      services.upower.enable = mkDefault config.powerManagement.enable;
+      services.libinput.enable = mkDefault true;
+      services.xserver.updateDbusEnvironment = true;
+      networking.networkmanager.enable = mkDefault true;
+
+      # Enable colord server
+      services.colord.enable = true;
+
+      # Enable dconf
+      programs.dconf.enable = true;
+
+      # Enable org.a11y.Bus
+      services.gnome.at-spi2-core.enable = true;
+
+      # Fix lockscreen
+      security.pam.services = {
+        cinnamon = { };
+        cinnamon-screensaver = { };
+      };
+
+      services.udev.packages = [ pkgs.muffin ];
+
+      environment.systemPackages =
+        with pkgs;
+        (
+          [
+            # Teach nemo-desktop how to launch file browser.
+            # https://github.com/linuxmint/nemo/blob/6.4.0/src/nemo-desktop-application.c#L398
+            (writeTextFile {
+              name = "x-cinnamon-mimeapps";
+              destination = "/share/applications/x-cinnamon-mimeapps.list";
+              text = ''
+                [Default Applications]
+                inode/directory=nemo.desktop
+              '';
+            })
+
+            desktop-file-utils
+
+            # common-files
+            cinnamon
+            cinnamon-session
+            cinnamon-desktop
+            cinnamon-menus
+            cinnamon-translations
+
+            # utils needed by some scripts
+            inxi
+            killall
+
+            # session requirements
+            cinnamon-screensaver
+            # cinnamon-killer-daemon: provided by cinnamon
+            networkmanagerapplet # session requirement - also nm-applet not needed
+
+            # packages
+            nemo-with-extensions
+            gnome-online-accounts-gtk
+            cinnamon-control-center
+            cinnamon-settings-daemon
+
+            # theme
+            adwaita-icon-theme
+            gnome-themes-extra
+            gtk3.out
+
+            # other
+            glib # for gsettings
+            muffin # for cinnamon-list-windows
+            xdg-user-dirs
+          ]
+          ++ utils.removePackagesByName [
+            # accessibility
+            onboard
+
+            # theme
+            sound-theme-freedesktop
+            nixos-artwork.wallpapers.simple-dark-gray
+            mint-artwork
+            mint-cursor-themes
+            mint-l-icons
+            mint-l-theme
+            mint-themes
+            mint-x-icons
+            mint-y-icons
+            xapp # provides some xapp-* icons
+            xapp-symbolic-icons
+            xdg-user-dirs-gtk
+          ] config.environment.cinnamon.excludePackages
+        );
+
+      # For printers@cinnamon.org applet
+      programs.system-config-printer.enable = (mkIf config.services.printing.enable (mkDefault true));
+
+      xdg.mime.enable = true;
+      xdg.icons.enable = true;
+
+      xdg.portal.enable = true;
+      xdg.portal.extraPortals = [
+        pkgs.xdg-desktop-portal-xapp
+        pkgs.xdg-desktop-portal-gtk
+      ];
+
+      services.orca.enable = mkDefault (notExcluded pkgs.orca);
+
+      xdg.portal.configPackages = mkDefault [ pkgs.cinnamon ];
+
+      # Override GSettings schemas
+      environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-overrides}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
+
+      environment.pathsToLink = [
+        # FIXME: modules should link subdirs of `/share` rather than relying on this
+        "/share" # TODO: https://github.com/NixOS/nixpkgs/issues/47173
+      ];
+
+      # Shell integration for VTE terminals
+      programs.bash.vteIntegration = mkDefault true;
+      programs.zsh.vteIntegration = mkDefault true;
+
+      # Default Fonts
+      fonts.packages = with pkgs; [
+        dejavu_fonts # Default monospace font in LMDE 6+
+        ubuntu-classic # required for default theme
+      ];
+    })
+
+    (mkIf serviceCfg.apps.enable {
+      programs.gnome-disks.enable = mkDefault (notExcluded pkgs.gnome-disk-utility);
+
+      systemd.packages = utils.removePackagesByName [
+        pkgs.clockenstein
+      ] config.environment.cinnamon.excludePackages;
+
+      environment.systemPackages =
+        with pkgs;
+        utils.removePackagesByName [
+          # cinnamon team apps
+          bulky
+          warpinator
+
+          # cinnamon xapp
+          clockenstein
+          xepub
+          xviewer
+          xreader
+          xed-editor
+          pix
+          superlight
+          unfold
+
+          # external apps shipped with linux-mint
+          celluloid
+          gnome-calculator
+          gucharmap
+          velocitty
+        ] config.environment.cinnamon.excludePackages;
+    })
+  ];
+}
diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
deleted file mode 100644
index e4ab8b96d228..000000000000
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ /dev/null
@@ -1,304 +0,0 @@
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
-
-  cfg = config.services.xserver.desktopManager.cinnamon;
-  serviceCfg = config.services.cinnamon;
-
-  nixos-gsettings-overrides = pkgs.cinnamon-gsettings-overrides.override {
-    extraGSettingsOverridePackages = cfg.extraGSettingsOverridePackages;
-    extraGSettingsOverrides = cfg.extraGSettingsOverrides;
-  };
-
-  notExcluded = pkg: utils.disablePackageByName pkg config.environment.cinnamon.excludePackages;
-in
-
-{
-  options = {
-    services.cinnamon = {
-      apps.enable = mkEnableOption "Cinnamon default applications";
-    };
-
-    services.xserver.desktopManager.cinnamon = {
-      enable = mkEnableOption "the cinnamon desktop manager";
-
-      sessionPath = mkOption {
-        default = [ ];
-        type = types.listOf types.package;
-        example = literalExpression "[ pkgs.gpaste ]";
-        description = ''
-          Additional list of packages to be added to the session search path.
-          Useful for GSettings-conditional autostart.
-
-          Note that this should be a last resort; patching the package is preferred (see GPaste).
-        '';
-      };
-
-      extraGSettingsOverrides = mkOption {
-        default = "";
-        type = types.lines;
-        description = "Additional gsettings overrides.";
-      };
-
-      extraGSettingsOverridePackages = mkOption {
-        default = [ ];
-        type = types.listOf types.path;
-        description = "List of packages for which gsettings are overridden.";
-      };
-    };
-
-    environment.cinnamon.excludePackages = mkOption {
-      default = [ ];
-      example = literalExpression "[ pkgs.blueman ]";
-      type = types.listOf types.package;
-      description = "Which packages cinnamon should exclude from the default environment";
-    };
-
-  };
-
-  config = mkMerge [
-    (mkIf cfg.enable {
-      services.displayManager.sessionPackages = [ pkgs.cinnamon ];
-
-      services.xserver.displayManager.lightdm.greeters.slick = {
-        enable = mkDefault true;
-
-        # Taken from mint-artwork.gschema.override
-        theme = mkIf (notExcluded pkgs.mint-themes) {
-          name = mkDefault "Mint-Y-Aqua";
-          package = mkDefault pkgs.mint-themes;
-        };
-        iconTheme = mkIf (notExcluded pkgs.mint-y-icons) {
-          name = mkDefault "Mint-Y-Sand";
-          package = mkDefault pkgs.mint-y-icons;
-        };
-        cursorTheme = mkIf (notExcluded pkgs.mint-cursor-themes) {
-          name = mkDefault "Bibata-Modern-Classic";
-          package = mkDefault pkgs.mint-cursor-themes;
-        };
-      };
-
-      # Have to take care of GDM + Cinnamon on Wayland users
-      environment.extraInit = ''
-        ${concatMapStrings (p: ''
-          if [ -d "${p}/share/gsettings-schemas/${p.name}" ]; then
-            export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${p}/share/gsettings-schemas/${p.name}
-          fi
-
-          if [ -d "${p}/lib/girepository-1.0" ]; then
-            export GI_TYPELIB_PATH=$GI_TYPELIB_PATH''${GI_TYPELIB_PATH:+:}${p}/lib/girepository-1.0
-            export LD_LIBRARY_PATH=$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}${p}/lib
-          fi
-        '') cfg.sessionPath}
-      ''
-      + lib.optionalString config.services.gnome.gcr-ssh-agent.enable ''
-        # Hack: https://bugzilla.redhat.com/show_bug.cgi?id=2250704 still
-        # applies to sessions not managed by systemd.
-        if [ -z "$SSH_AUTH_SOCK" ] && [ -n "$XDG_RUNTIME_DIR" ]; then
-          export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/gcr/ssh"
-        fi
-      '';
-
-      # Default services
-      services.blueman.enable = mkDefault (notExcluded pkgs.blueman);
-      services.hardware.bolt.enable = mkDefault (notExcluded pkgs.bolt);
-      hardware.bluetooth.enable = mkDefault true;
-      security.polkit = {
-        enable = true;
-        enablePkexecWrapper = lib.mkDefault true;
-      };
-      services.accounts-daemon.enable = true;
-      services.dbus.packages = with pkgs; [
-        cinnamon
-        cinnamon-screensaver
-        nemo-with-extensions
-        xapp
-      ];
-      systemd.packages =
-        with pkgs;
-        [
-          cinnamon
-          cinnamon-session
-        ]
-        ++ utils.removePackagesByName [
-          xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
-          xdg-user-dirs-gtk
-        ] config.environment.cinnamon.excludePackages;
-      services.cinnamon.apps.enable = mkDefault true;
-      services.gnome.evolution-data-server.enable = true;
-      services.gnome.glib-networking.enable = true;
-      services.gnome.gnome-keyring.enable = true;
-      services.gnome.gnome-online-accounts.enable = mkDefault true;
-      services.gnome.gcr-ssh-agent.enable = mkDefault true;
-      services.gvfs.enable = true;
-      services.power-profiles-daemon.enable = mkDefault true;
-      services.switcherooControl.enable = mkDefault true; # xapp-gpu-offload-helper
-      services.touchegg.enable = mkDefault true;
-      services.udisks2.enable = true;
-      services.upower.enable = mkDefault config.powerManagement.enable;
-      services.libinput.enable = mkDefault true;
-      services.xserver.updateDbusEnvironment = true;
-      networking.networkmanager.enable = mkDefault true;
-
-      # Enable colord server
-      services.colord.enable = true;
-
-      # Enable dconf
-      programs.dconf.enable = true;
-
-      # Enable org.a11y.Bus
-      services.gnome.at-spi2-core.enable = true;
-
-      # Fix lockscreen
-      security.pam.services = {
-        cinnamon = { };
-        cinnamon-screensaver = { };
-      };
-
-      services.udev.packages = [ pkgs.muffin ];
-
-      environment.systemPackages =
-        with pkgs;
-        (
-          [
-            # Teach nemo-desktop how to launch file browser.
-            # https://github.com/linuxmint/nemo/blob/6.4.0/src/nemo-desktop-application.c#L398
-            (writeTextFile {
-              name = "x-cinnamon-mimeapps";
-              destination = "/share/applications/x-cinnamon-mimeapps.list";
-              text = ''
-                [Default Applications]
-                inode/directory=nemo.desktop
-              '';
-            })
-
-            desktop-file-utils
-
-            # common-files
-            cinnamon
-            cinnamon-session
-            cinnamon-desktop
-            cinnamon-menus
-            cinnamon-translations
-
-            # utils needed by some scripts
-            inxi
-            killall
-
-            # session requirements
-            cinnamon-screensaver
-            # cinnamon-killer-daemon: provided by cinnamon
-            networkmanagerapplet # session requirement - also nm-applet not needed
-
-            # packages
-            nemo-with-extensions
-            gnome-online-accounts-gtk
-            cinnamon-control-center
-            cinnamon-settings-daemon
-
-            # theme
-            adwaita-icon-theme
-            gnome-themes-extra
-            gtk3.out
-
-            # other
-            glib # for gsettings
-            muffin # for cinnamon-list-windows
-            xdg-user-dirs
-          ]
-          ++ utils.removePackagesByName [
-            # accessibility
-            onboard
-
-            # theme
-            sound-theme-freedesktop
-            nixos-artwork.wallpapers.simple-dark-gray
-            mint-artwork
-            mint-cursor-themes
-            mint-l-icons
-            mint-l-theme
-            mint-themes
-            mint-x-icons
-            mint-y-icons
-            xapp # provides some xapp-* icons
-            xapp-symbolic-icons
-            xdg-user-dirs-gtk
-          ] config.environment.cinnamon.excludePackages
-        );
-
-      # For printers@cinnamon.org applet
-      programs.system-config-printer.enable = (mkIf config.services.printing.enable (mkDefault true));
-
-      xdg.mime.enable = true;
-      xdg.icons.enable = true;
-
-      xdg.portal.enable = true;
-      xdg.portal.extraPortals = [
-        pkgs.xdg-desktop-portal-xapp
-        pkgs.xdg-desktop-portal-gtk
-      ];
-
-      services.orca.enable = mkDefault (notExcluded pkgs.orca);
-
-      xdg.portal.configPackages = mkDefault [ pkgs.cinnamon ];
-
-      # Override GSettings schemas
-      environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-overrides}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
-
-      environment.pathsToLink = [
-        # FIXME: modules should link subdirs of `/share` rather than relying on this
-        "/share" # TODO: https://github.com/NixOS/nixpkgs/issues/47173
-      ];
-
-      # Shell integration for VTE terminals
-      programs.bash.vteIntegration = mkDefault true;
-      programs.zsh.vteIntegration = mkDefault true;
-
-      # Default Fonts
-      fonts.packages = with pkgs; [
-        dejavu_fonts # Default monospace font in LMDE 6+
-        ubuntu-classic # required for default theme
-      ];
-    })
-
-    (mkIf serviceCfg.apps.enable {
-      programs.gnome-disks.enable = mkDefault (notExcluded pkgs.gnome-disk-utility);
-
-      systemd.packages = utils.removePackagesByName [
-        pkgs.clockenstein
-      ] config.environment.cinnamon.excludePackages;
-
-      environment.systemPackages =
-        with pkgs;
-        utils.removePackagesByName [
-          # cinnamon team apps
-          bulky
-          warpinator
-
-          # cinnamon xapp
-          clockenstein
-          xepub
-          xviewer
-          xreader
-          xed-editor
-          pix
-          superlight
-          unfold
-
-          # external apps shipped with linux-mint
-          celluloid
-          gnome-calculator
-          gucharmap
-          velocitty
-        ] config.environment.cinnamon.excludePackages;
-    })
-  ];
-}
diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
index 245986fa1470..023c366eb398 100644
--- a/nixos/modules/services/x11/desktop-managers/default.nix
+++ b/nixos/modules/services/x11/desktop-managers/default.nix
@@ -36,7 +36,7 @@ in
     ../../desktop-managers/pantheon.nix
     ./surf-display.nix
     ./cde.nix
-    ./cinnamon.nix
+    ../../desktop-managers/cinnamon.nix
     ../../desktop-managers/budgie.nix
     ../../desktop-managers/lomiri.nix
     ../../desktop-managers/cosmic.nix
diff --git a/nixos/tests/cinnamon-wayland.nix b/nixos/tests/cinnamon-wayland.nix
index 5385af50e841..5a55b2ec4813 100644
--- a/nixos/tests/cinnamon-wayland.nix
+++ b/nixos/tests/cinnamon-wayland.nix
@@ -9,7 +9,7 @@
     {
       imports = [ ./common/user-account.nix ];
       services.xserver.enable = true;
-      services.xserver.desktopManager.cinnamon.enable = true;
+      services.desktopManager.cinnamon.enable = true;
       services.displayManager = {
         autoLogin.enable = true;
         autoLogin.user = nodes.machine.users.users.alice.name;
@@ -19,7 +19,7 @@
       virtualisation.memorySize = 2047;
 
       # For the sessionPath subtest.
-      services.xserver.desktopManager.cinnamon.sessionPath = [ pkgs.gpaste ];
+      services.desktopManager.cinnamon.sessionPath = [ pkgs.gpaste ];
     };
 
   enableOCR = true;
diff --git a/nixos/tests/cinnamon.nix b/nixos/tests/cinnamon.nix
index 722236c67ca2..ec8e1dd65ee4 100644
--- a/nixos/tests/cinnamon.nix
+++ b/nixos/tests/cinnamon.nix
@@ -9,14 +9,14 @@
     {
       imports = [ ./common/user-account.nix ];
       services.xserver.enable = true;
-      services.xserver.desktopManager.cinnamon.enable = true;
+      services.desktopManager.cinnamon.enable = true;
 
       # We don't ship gnome-text-editor in Cinnamon module, we add this line mainly
       # to catch eval issues related to this option.
       environment.cinnamon.excludePackages = [ pkgs.gnome-text-editor ];
 
       # For the sessionPath subtest.
-      services.xserver.desktopManager.cinnamon.sessionPath = [ pkgs.gpaste ];
+      services.desktopManager.cinnamon.sessionPath = [ pkgs.gpaste ];
 
       virtualisation.memorySize = 2047;
 
diff --git a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
index 067424ec2cdf..0df55b088511 100644
--- a/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
+++ b/pkgs/by-name/ca/calamares-nixos-extensions/src/modules/nixos/main.py
@@ -174,7 +174,7 @@ cfgcinnamon = """\
 
   # Enable the Cinnamon Desktop Environment.
   services.xserver.displayManager.lightdm.enable = true;
-  services.xserver.desktopManager.cinnamon.enable = true;
+  services.desktopManager.cinnamon.enable = true;
 
 """
 
