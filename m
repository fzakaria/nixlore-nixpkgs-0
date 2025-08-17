From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Refactor
Date: Sun, 17 Aug 2025 06:24:19 +0000
Message-ID: <434391.patch.10ac21a4c512@nixpkgs.nixlore.dev>
In-Reply-To: <434391@nixpkgs.nixlore.dev>
References: <434391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434391/commits/10ac21a4c512db6cf506574725ef59f41bef9813
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  18 +-
 nixos/modules/programs/wayland/cardboard.nix  |  31 ---
 .../programs/wayland/compositors/lib.nix      |  13 ++
 .../compositors/non-wlroots/cardboard.nix     |  31 +++
 .../compositors/non-wlroots/miracle-wm.nix    |  44 ++++
 .../wayland/compositors/non-wlroots/niri.nix  |  55 +++++
 .../wayland/compositors/wayland-session.nix   |  30 +++
 .../wayland/compositors/wlroots/dwl.nix       | 104 +++++++++
 .../wayland/compositors/wlroots/hyprland.nix  | 145 ++++++++++++
 .../wayland/compositors/wlroots/labwc.nix     |  38 ++++
 .../wayland/compositors/wlroots/river.nix     |  89 ++++++++
 .../wayland/compositors/wlroots/sway.nix      | 210 ++++++++++++++++++
 .../wayland/compositors/wlroots/wayfire.nix   |  74 ++++++
 .../wayland/compositors/wlroots/wlroots.nix   |  13 ++
 nixos/modules/programs/wayland/dwl.nix        | 104 ---------
 nixos/modules/programs/wayland/hyprland.nix   | 143 ------------
 nixos/modules/programs/wayland/labwc.nix      |  35 ---
 nixos/modules/programs/wayland/lib.nix        |  13 --
 nixos/modules/programs/wayland/miracle-wm.nix |  44 ----
 nixos/modules/programs/wayland/niri.nix       |  55 -----
 nixos/modules/programs/wayland/river.nix      |  87 --------
 nixos/modules/programs/wayland/sway.nix       | 208 -----------------
 nixos/modules/programs/wayland/wayfire.nix    |  71 ------
 .../programs/wayland/wayland-session.nix      |  31 ---
 24 files changed, 855 insertions(+), 831 deletions(-)
 delete mode 100644 nixos/modules/programs/wayland/cardboard.nix
 create mode 100644 nixos/modules/programs/wayland/compositors/lib.nix
 create mode 100644 nixos/modules/programs/wayland/compositors/non-wlroots/cardboard.nix
 create mode 100644 nixos/modules/programs/wayland/compositors/non-wlroots/miracle-wm.nix
 create mode 100644 nixos/modules/programs/wayland/compositors/non-wlroots/niri.nix
 create mode 100644 nixos/modules/programs/wayland/compositors/wayland-session.nix
 create mode 100644 nixos/modules/programs/wayland/compositors/wlroots/dwl.nix
 create mode 100644 nixos/modules/programs/wayland/compositors/wlroots/hyprland.nix
 create mode 100644 nixos/modules/programs/wayland/compositors/wlroots/labwc.nix
 create mode 100644 nixos/modules/programs/wayland/compositors/wlroots/river.nix
 create mode 100644 nixos/modules/programs/wayland/compositors/wlroots/sway.nix
 create mode 100644 nixos/modules/programs/wayland/compositors/wlroots/wayfire.nix
 create mode 100644 nixos/modules/programs/wayland/compositors/wlroots/wlroots.nix
 delete mode 100644 nixos/modules/programs/wayland/dwl.nix
 delete mode 100644 nixos/modules/programs/wayland/hyprland.nix
 delete mode 100644 nixos/modules/programs/wayland/labwc.nix
 delete mode 100644 nixos/modules/programs/wayland/lib.nix
 delete mode 100644 nixos/modules/programs/wayland/miracle-wm.nix
 delete mode 100644 nixos/modules/programs/wayland/niri.nix
 delete mode 100644 nixos/modules/programs/wayland/river.nix
 delete mode 100644 nixos/modules/programs/wayland/sway.nix
 delete mode 100644 nixos/modules/programs/wayland/wayfire.nix
 delete mode 100644 nixos/modules/programs/wayland/wayland-session.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4f2d56c7f86d..e2f4d04570e1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -337,19 +337,19 @@
   ./programs/vivid.nix
   ./programs/vscode.nix
   ./programs/wavemon.nix
-  ./programs/wayland/cardboard.nix
-  ./programs/wayland/dwl.nix
+  ./programs/wayland/compositors/non-wlroots/cardboard.nix
+  ./programs/wayland/compositors/non-wlroots/miracle-wm.nix
+  ./programs/wayland/compositors/non-wlroots/niri.nix
+  ./programs/wayland/compositors/wlroots/dwl.nix
+  ./programs/wayland/compositors/wlroots/hyprland.nix
+  ./programs/wayland/compositors/wlroots/labwc.nix
+  ./programs/wayland/compositors/wlroots/river.nix
+  ./programs/wayland/compositors/wlroots/sway.nix
+  ./programs/wayland/compositors/wlroots/wayfire.nix
   ./programs/wayland/gtklock.nix
-  ./programs/wayland/hyprland.nix
   ./programs/wayland/hyprlock.nix
-  ./programs/wayland/labwc.nix
-  ./programs/wayland/miracle-wm.nix
-  ./programs/wayland/niri.nix
-  ./programs/wayland/river.nix
-  ./programs/wayland/sway.nix
   ./programs/wayland/uwsm.nix
   ./programs/wayland/waybar.nix
-  ./programs/wayland/wayfire.nix
   ./programs/weylus.nix
   ./programs/winbox.nix
   ./programs/wireshark.nix
diff --git a/nixos/modules/programs/wayland/cardboard.nix b/nixos/modules/programs/wayland/cardboard.nix
deleted file mode 100644
index 84fe878dc1f8..000000000000
--- a/nixos/modules/programs/wayland/cardboard.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.programs.cardboard;
-in
-{
-  meta.maintainers = with lib.maintainers; [ ];
-
-  options.programs.cardboard = {
-    enable = lib.mkEnableOption "cardboard";
-
-    package = lib.mkPackageOption pkgs "cardboard" { };
-  };
-
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        environment.systemPackages = [ cfg.package ];
-
-        # To make a cardboard session available for certain DMs like SDDM
-        services.displayManager.sessionPackages = [ cfg.package ];
-      }
-      (import ./wayland-session.nix { inherit lib pkgs; })
-    ]
-  );
-}
diff --git a/nixos/modules/programs/wayland/compositors/lib.nix b/nixos/modules/programs/wayland/compositors/lib.nix
new file mode 100644
index 000000000000..bc639dc6d0e0
--- /dev/null
+++ b/nixos/modules/programs/wayland/compositors/lib.nix
@@ -0,0 +1,13 @@
+{ lib }:
+
+{
+  genFinalPackage =
+    pkg: args:
+    let
+      expectedArgs = with lib; lib.naturalSort (lib.attrNames args);
+      existingArgs =
+        with lib;
+        naturalSort (intersectLists expectedArgs (attrNames (functionArgs pkg.override)));
+    in
+    if existingArgs != expectedArgs then pkg else pkg.override args;
+}
diff --git a/nixos/modules/programs/wayland/compositors/non-wlroots/cardboard.nix b/nixos/modules/programs/wayland/compositors/non-wlroots/cardboard.nix
new file mode 100644
index 000000000000..d56206cc56ae
--- /dev/null
+++ b/nixos/modules/programs/wayland/compositors/non-wlroots/cardboard.nix
@@ -0,0 +1,31 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.cardboard;
+in
+{
+  meta.maintainers = with lib.maintainers; [ ];
+
+  options.programs.cardboard = {
+    enable = lib.mkEnableOption "cardboard";
+
+    package = lib.mkPackageOption pkgs "cardboard" { };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
+
+        # To make a cardboard session available for certain DMs like SDDM
+        services.displayManager.sessionPackages = [ cfg.package ];
+      }
+      (import ../wayland-session.nix { inherit lib pkgs; })
+    ]
+  );
+}
diff --git a/nixos/modules/programs/wayland/compositors/non-wlroots/miracle-wm.nix b/nixos/modules/programs/wayland/compositors/non-wlroots/miracle-wm.nix
new file mode 100644
index 000000000000..bea95826d518
--- /dev/null
+++ b/nixos/modules/programs/wayland/compositors/non-wlroots/miracle-wm.nix
@@ -0,0 +1,44 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.wayland.miracle-wm;
+in
+{
+  options.programs.wayland.miracle-wm = {
+    enable = lib.mkEnableOption ''
+      miracle-wm, a tiling Mir based Wayland compositor. You can manually launch miracle-wm by
+      executing "exec miracle-wm" on a TTY, or launch it from a display manager.
+      Consult the USERGUIDE.md at <https://github.com/mattkae/miracle-wm> for information on
+      how to use & configure it
+    '';
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment = {
+          systemPackages = [ pkgs.miracle-wm ];
+        };
+
+        # To make the miracle-wm session available if a display manager like SDDM is enabled:
+        services.displayManager.sessionPackages = [ pkgs.miracle-wm ];
+      }
+
+      (import ../wayland-session.nix {
+        inherit lib pkgs;
+        # Hardcoded path in Mir, not really possible to disable
+        enableXWayland = true;
+        # No portal support yet: https://github.com/mattkae/miracle-wm/issues/164
+        enableWlrPortal = false;
+        enableGtkPortal = false;
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [ OPNA2608 ];
+}
diff --git a/nixos/modules/programs/wayland/compositors/non-wlroots/niri.nix b/nixos/modules/programs/wayland/compositors/non-wlroots/niri.nix
new file mode 100644
index 000000000000..216a6c6e77b8
--- /dev/null
+++ b/nixos/modules/programs/wayland/compositors/non-wlroots/niri.nix
@@ -0,0 +1,55 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.niri;
+in
+{
+  options.programs.niri = {
+    enable = lib.mkEnableOption "Niri, a scrollable-tiling Wayland compositor";
+
+    package = lib.mkPackageOption pkgs "niri" { };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
+
+        services = {
+          displayManager.sessionPackages = [ cfg.package ];
+
+          # Recommended by upstream
+          # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
+          gnome.gnome-keyring.enable = lib.mkDefault true;
+        };
+
+        systemd.packages = [ cfg.package ];
+
+        xdg.portal = {
+          enable = lib.mkDefault true;
+
+          configPackages = [ cfg.package ];
+
+          # Recommended by upstream, required for screencast support
+          # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
+          extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
+        };
+      }
+
+      (import ../wayland-session.nix {
+        inherit lib pkgs;
+        enableWlrPortal = false;
+        enableXWayland = false;
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [
+    getchoo
+    sodiboo
+  ];
+}
diff --git a/nixos/modules/programs/wayland/compositors/wayland-session.nix b/nixos/modules/programs/wayland/compositors/wayland-session.nix
new file mode 100644
index 000000000000..096a98a402cb
--- /dev/null
+++ b/nixos/modules/programs/wayland/compositors/wayland-session.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  pkgs,
+  enableXWayland ? true,
+  enableWlrPortal ? true,
+  enableGtkPortal ? true,
+}:
+
+{
+  security = {
+    polkit.enable = true;
+    pam.services.swaylock = { };
+  };
+
+  programs = {
+    dconf.enable = lib.mkDefault true;
+    xwayland.enable = lib.mkIf enableXWayland (lib.mkDefault true);
+  };
+
+  services.graphical-desktop.enable = true;
+
+  xdg.portal.wlr.enable = lib.mkIf enableWlrPortal true;
+  xdg.portal.extraPortals = lib.mkIf enableGtkPortal [
+    pkgs.xdg-desktop-portal-gtk
+  ];
+
+  # Window manager only sessions (unlike DEs) don't handle XDG
+  # autostart files, so force them to run the service
+  services.xserver.desktopManager.runXdgAutostartIfNone = lib.mkDefault true;
+}
diff --git a/nixos/modules/programs/wayland/compositors/wlroots/dwl.nix b/nixos/modules/programs/wayland/compositors/wlroots/dwl.nix
new file mode 100644
index 000000000000..5e3ac932b212
--- /dev/null
+++ b/nixos/modules/programs/wayland/compositors/wlroots/dwl.nix
@@ -0,0 +1,104 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.dwl;
+in
+{
+  options.programs.dwl = {
+    enable = lib.mkEnableOption ''
+      Dwl is a compact, hackable compositor for Wayland based on wlroots.
+      You can manually launch Dwl by executing "exec dwl" on a TTY.
+    '';
+
+    package = lib.mkPackageOption pkgs "dwl" {
+      example = ''
+        # Lets apply bar patch from:
+        # https://codeberg.org/dwl/dwl-patches/src/branch/main/patches/bar
+        (pkgs.dwl.override {
+          configH = ./dwl-config.h;
+        }).overrideAttrs (oldAttrs: {
+          buildInputs =
+            oldAttrs.buildInputs or []
+            ++ [
+              pkgs.libdrm
+              pkgs.fcft
+            ];
+          patches = oldAttrs.patches or [] ++ [
+            ./bar-0.7.patch
+          ];
+        });
+      '';
+    };
+
+    extraSessionCommands = lib.mkOption {
+      default = "";
+      type = lib.types.lines;
+      description = ''
+        Shell commands executed just before dwl is started.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    # Create systemd target for dwl session
+    systemd.user.targets.dwl-session = {
+      description = "dwl compositor session";
+      documentation = [ "man:systemd.special(7)" ];
+      bindsTo = [ "graphical-session.target" ];
+      wants = [ "graphical-session-pre.target" ];
+      after = [ "graphical-session-pre.target" ];
+    };
+
+    # Create wrapper script for dwl
+    environment.etc."xdg/dwl-session" = {
+      text = ''
+        #!${pkgs.runtimeShell}
+        # Import environment variables
+        ${cfg.extraSessionCommands}
+        # Setup systemd user environment
+        systemctl --user import-environment DISPLAY WAYLAND_DISPLAY
+        systemctl --user start dwl-session.target
+        # Start dwl
+        exec ${lib.getExe cfg.package}
+      '';
+      mode = "0755"; # Make it executable
+    };
+
+    # Create desktop entry for display managers
+    services.displayManager.sessionPackages =
+      let
+        dwlDesktopFile = pkgs.writeTextFile {
+          name = "dwl-desktop-entry";
+          destination = "/share/wayland-sessions/dwl.desktop";
+          text = ''
+            [Desktop Entry]
+            Name=dwl
+            Comment=Dynamic window manager for Wayland
+            Exec=/etc/xdg/dwl-session
+            Type=Application
+          '';
+        };
+
+        dwlSession = pkgs.symlinkJoin {
+          name = "dwl-session";
+          paths = [ dwlDesktopFile ];
+          passthru.providedSessions = [ "dwl" ];
+        };
+      in
+      [ dwlSession ];
+
+    # Configure XDG portal for dwl (minimal configuration)
+    xdg.portal.config.dwl.default = lib.mkDefault [
+      "wlr"
+      "gtk"
+    ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ gurjaka ];
+}
diff --git a/nixos/modules/programs/wayland/compositors/wlroots/hyprland.nix b/nixos/modules/programs/wayland/compositors/wlroots/hyprland.nix
new file mode 100644
index 000000000000..ce416a532bda
--- /dev/null
+++ b/nixos/modules/programs/wayland/compositors/wlroots/hyprland.nix
@@ -0,0 +1,145 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.hyprland;
+
+  wayland-lib = import ../lib.nix { inherit lib; };
+in
+{
+  options.programs.hyprland = {
+    enable = lib.mkEnableOption ''
+      Hyprland, the dynamic tiling Wayland compositor that doesn't sacrifice on its looks.
+      You can manually launch Hyprland by executing {command}`Hyprland` on a TTY.
+      A configuration file will be generated in {file}`~/.config/hypr/hyprland.conf`.
+      See <https://wiki.hyprland.org> for more information'';
+
+    package =
+      lib.mkPackageOption pkgs "hyprland" {
+        extraDescription = ''
+          If the package is not overridable with `enableXWayland`, then the module option
+          {option}`xwayland` will have no effect.
+        '';
+      }
+      // {
+        apply =
+          p:
+          wayland-lib.genFinalPackage p {
+            enableXWayland = cfg.xwayland.enable;
+          };
+      };
+
+    portalPackage =
+      lib.mkPackageOption pkgs "xdg-desktop-portal-hyprland" {
+        extraDescription = ''
+          If the package is not overridable with `hyprland`, then the Hyprland package
+          used by the portal may differ from the one set in the module option {option}`package`.
+        '';
+      }
+      // {
+        apply =
+          p:
+          wayland-lib.genFinalPackage p {
+            hyprland = cfg.package;
+          };
+      };
+
+    xwayland.enable = lib.mkEnableOption "XWayland" // {
+      default = true;
+    };
+
+    withUWSM = lib.mkEnableOption null // {
+      description = ''
+        Launch Hyprland with the UWSM (Universal Wayland Session Manager) session manager.
+        This has improved systemd support and is recommended for most users.
+        This automatically starts appropiate targets like `graphical-session.target`,
+        and `wayland-session@Hyprland.target`.
+
+        ::: {.note}
+        Some changes may need to be made to Hyprland configs depending on your setup, see
+        [Hyprland wiki](https://wiki.hyprland.org/Useful-Utilities/Systemd-start/#uwsm).
+        :::
+      '';
+    };
+
+    systemd.setPath.enable = lib.mkEnableOption null // {
+      default = lib.versionOlder cfg.package.version "0.41.2";
+      defaultText = lib.literalExpression ''lib.versionOlder cfg.package.version "0.41.2"'';
+      example = false;
+      description = ''
+        Set environment path of systemd to include the current system's bin directory.
+        This is needed in Hyprland setups, where opening links in applications do not work.
+        Enabled by default for Hyprland versions older than 0.41.2.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
+
+        xdg.portal = {
+          enable = true;
+          extraPortals = [ cfg.portalPackage ];
+          configPackages = lib.mkDefault [ cfg.package ];
+        };
+
+        systemd = lib.mkIf cfg.systemd.setPath.enable {
+          user.extraConfig = ''
+            DefaultEnvironment="PATH=/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:$PATH"
+          '';
+        };
+      }
+
+      (lib.mkIf (cfg.withUWSM) {
+        programs.uwsm.enable = true;
+        # Configure UWSM to launch Hyprland from a display manager like SDDM
+        programs.uwsm.waylandCompositors = {
+          hyprland = {
+            prettyName = "Hyprland";
+            comment = "Hyprland compositor managed by UWSM";
+            binPath = "/run/current-system/sw/bin/Hyprland";
+          };
+        };
+      })
+      (lib.mkIf (!cfg.withUWSM) {
+        # To make a vanilla Hyprland session available in DM
+        services.displayManager.sessionPackages = [ cfg.package ];
+      })
+
+      (import ./wlroots.nix { inherit lib pkgs; })
+
+      (import ../wayland-session.nix {
+        inherit lib pkgs;
+        enableXWayland = cfg.xwayland.enable;
+        enableWlrPortal = false; # Hyprland has its own portal, wlr is not needed
+      })
+    ]
+  );
+
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "programs"
+      "hyprland"
+      "xwayland"
+      "hidpi"
+    ] "XWayland patches are deprecated. Refer to https://wiki.hyprland.org/Configuring/XWayland")
+    (lib.mkRemovedOptionModule [
+      "programs"
+      "hyprland"
+      "enableNvidiaPatches"
+    ] "Nvidia patches are no longer needed")
+    (lib.mkRemovedOptionModule [
+      "programs"
+      "hyprland"
+      "nvidiaPatches"
+    ] "Nvidia patches are no longer needed")
+  ];
+
+  meta.maintainers = lib.teams.hyprland.members;
+}
diff --git a/nixos/modules/programs/wayland/compositors/wlroots/labwc.nix b/nixos/modules/programs/wayland/compositors/wlroots/labwc.nix
new file mode 100644
index 000000000000..657b5dab84a2
--- /dev/null
+++ b/nixos/modules/programs/wayland/compositors/wlroots/labwc.nix
@@ -0,0 +1,38 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.labwc;
+in
+{
+  meta.maintainers = with lib.maintainers; [ ];
+
+  options.programs.labwc = {
+    enable = lib.mkEnableOption "labwc";
+    package = lib.mkPackageOption pkgs "labwc" { };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [ cfg.package ];
+
+        xdg.portal.config.wlroots.default = lib.mkDefault [
+          "wlr"
+          "gtk"
+        ];
+
+        # To make a labwc session available for certain DMs like SDDM
+        services.displayManager.sessionPackages = [ cfg.package ];
+      }
+
+      (import ./wlroots.nix { inherit lib pkgs; })
+
+      (import ../wayland-session.nix { inherit lib pkgs; })
+    ]
+  );
+}
diff --git a/nixos/modules/programs/wayland/compositors/wlroots/river.nix b/nixos/modules/programs/wayland/compositors/wlroots/river.nix
new file mode 100644
index 000000000000..d95a5e371c2a
--- /dev/null
+++ b/nixos/modules/programs/wayland/compositors/wlroots/river.nix
@@ -0,0 +1,89 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.river;
+
+  wayland-lib = import ../lib.nix { inherit lib; };
+in
+{
+  options.programs.river = {
+    enable = lib.mkEnableOption "river, a dynamic tiling Wayland compositor";
+
+    package =
+      lib.mkPackageOption pkgs "river" {
+        nullable = true;
+        extraDescription = ''
+          If the package is not overridable with `xwaylandSupport`, then the module option
+          {option}`xwayland` will have no effect.
+
+          Set to `null` to not add any River package to your path.
+          This should be done if you want to use the Home Manager River module to install River.
+        '';
+      }
+      // {
+        apply =
+          p:
+          if p == null then
+            null
+          else
+            wayland-lib.genFinalPackage p {
+              xwaylandSupport = cfg.xwayland.enable;
+            };
+      };
+
+    xwayland.enable = lib.mkEnableOption "XWayland" // {
+      default = true;
+    };
+
+    extraPackages = lib.mkOption {
+      type = with lib.types; listOf package;
+      default = with pkgs; [
+        swaylock
+        foot
+        dmenu
+      ];
+      defaultText = lib.literalExpression ''
+        with pkgs; [ swaylock foot dmenu ];
+      '';
+      example = lib.literalExpression ''
+        with pkgs; [ termite rofi light ]
+      '';
+      description = ''
+        Extra packages to be installed system wide. See
+        [Common X11 apps used on i3 with Wayland alternatives](https://github.com/swaywm/sway/wiki/i3-Migration-Guide#common-x11-apps-used-on-i3-with-wayland-alternatives)
+        for a list of useful software.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = lib.optional (cfg.package != null) cfg.package ++ cfg.extraPackages;
+
+        # To make a river session available if a display manager like SDDM is enabled:
+        services.displayManager.sessionPackages = lib.optional (cfg.package != null) cfg.package;
+
+        # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1050913
+        xdg.portal.config.river.default = lib.mkDefault [
+          "wlr"
+          "gtk"
+        ];
+      }
+
+      (import ./wlroots.nix { inherit lib pkgs; })
+
+      (import ../wayland-session.nix {
+        inherit lib pkgs;
+        enableXWayland = cfg.xwayland.enable;
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [ GaetanLepage ];
+}
diff --git a/nixos/modules/programs/wayland/compositors/wlroots/sway.nix b/nixos/modules/programs/wayland/compositors/wlroots/sway.nix
new file mode 100644
index 000000000000..e7c49343e445
--- /dev/null
+++ b/nixos/modules/programs/wayland/compositors/wlroots/sway.nix
@@ -0,0 +1,210 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.sway;
+
+  wayland-lib = import ../lib.nix { inherit lib; };
+in
+{
+  options.programs.sway = {
+    enable = lib.mkEnableOption ''
+      Sway, the i3-compatible tiling Wayland compositor. You can manually launch
+      Sway by executing "exec sway" on a TTY. Copy /etc/sway/config to
+      ~/.config/sway/config to modify the default configuration. See
+      <https://github.com/swaywm/sway/wiki> and
+      "man 5 sway" for more information'';
+
+    package =
+      lib.mkPackageOption pkgs "sway" {
+        nullable = true;
+        extraDescription = ''
+          If the package is not overridable with `extraSessionCommands`, `extraOptions`,
+          `withBaseWrapper`, `withGtkWrapper`, `enableXWayland` and `isNixOS`,
+          then the module options {option}`wrapperFeatures`, {option}`extraSessionCommands`,
+          {option}`extraOptions` and {option}`xwayland` will have no effect.
+
+          Set to `null` to not add any Sway package to your path.
+          This should be done if you want to use the Home Manager Sway module to install Sway.
+        '';
+      }
+      // {
+        apply =
+          p:
+          if p == null then
+            null
+          else
+            wayland-lib.genFinalPackage p {
+              extraSessionCommands = cfg.extraSessionCommands;
+              extraOptions = cfg.extraOptions;
+              withBaseWrapper = cfg.wrapperFeatures.base;
+              withGtkWrapper = cfg.wrapperFeatures.gtk;
+              enableXWayland = cfg.xwayland.enable;
+              isNixOS = true;
+            };
+      };
+
+    wrapperFeatures = {
+      base =
+        lib.mkEnableOption ''
+          the base wrapper to execute extra session commands and prepend a
+          dbus-run-session to the sway command''
+        // {
+          default = true;
+        };
+      gtk = lib.mkEnableOption ''
+        the wrapGAppsHook wrapper to execute sway with required environment
+        variables for GTK applications'';
+    };
+
+    extraSessionCommands = lib.mkOption {
+      type = lib.types.lines;
+      default = "";
+      example = ''
+        # SDL:
+        export SDL_VIDEODRIVER=wayland
+        # QT (needs qt5.qtwayland in systemPackages):
+        export QT_QPA_PLATFORM=wayland-egl
+        export QT_WAYLAND_DISABLE_WINDOWDECORATION="1"
+        # Fix for some Java AWT applications (e.g. Android Studio),
+        # use this if they aren't displayed properly:
+        export _JAVA_AWT_WM_NONREPARENTING=1
+      '';
+      description = ''
+        Shell commands executed just before Sway is started. See
+        <https://github.com/swaywm/sway/wiki/Running-programs-natively-under-wayland>
+        and <https://github.com/swaywm/wlroots/blob/master/docs/env_vars.md>
+        for some useful environment variables.
+      '';
+    };
+
+    extraOptions = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "--verbose"
+        "--debug"
+        "--unsupported-gpu"
+      ];
+      description = ''
+        Command line arguments passed to launch Sway. Please DO NOT report
+        issues if you use an unsupported GPU (proprietary drivers).
+      '';
+    };
+
+    xwayland.enable = lib.mkEnableOption "XWayland" // {
+      default = true;
+    };
+
+    extraPackages = lib.mkOption {
+      type = with lib.types; listOf package;
+      # Packages used in default config
+      default = with pkgs; [
+        brightnessctl
+        foot
+        grim
+        pulseaudio
+        swayidle
+        swaylock
+        wmenu
+      ];
+      defaultText = lib.literalExpression ''
+        with pkgs; [ brightnessctl foot grim pulseaudio swayidle swaylock wmenu ];
+      '';
+      example = lib.literalExpression ''
+        with pkgs; [ i3status i3status-rust termite rofi light ]
+      '';
+      description = ''
+        Extra packages to be installed system wide. See
+        <https://github.com/swaywm/sway/wiki/Useful-add-ons-for-sway> and
+        <https://github.com/swaywm/sway/wiki/i3-Migration-Guide#common-x11-apps-used-on-i3-with-wayland-alternatives>
+        for a list of useful software.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        assertions = [
+          {
+            assertion = cfg.extraSessionCommands != "" -> cfg.wrapperFeatures.base;
+            message = ''
+              The extraSessionCommands for Sway will not be run if wrapperFeatures.base is disabled.
+            '';
+          }
+        ];
+
+        warnings =
+          lib.mkIf
+            (
+              (lib.elem "nvidia" config.services.xserver.videoDrivers)
+              && (lib.versionOlder (lib.versions.major (lib.getVersion config.hardware.nvidia.package)) "551")
+            )
+            [
+              "Using Sway with Nvidia driver version <= 550 may result in a broken system. Configure hardware.nvidia.package to use a newer version."
+            ];
+
+        environment = {
+          systemPackages = lib.optional (cfg.package != null) cfg.package ++ cfg.extraPackages;
+
+          # Needed for the default wallpaper:
+          pathsToLink = lib.optional (cfg.package != null) "/share/backgrounds/sway";
+
+          etc = {
+            "sway/config.d/nixos.conf".source = pkgs.writeText "nixos.conf" ''
+              # Import the most important environment variables into the D-Bus and systemd
+              # user environments (e.g. required for screen sharing and Pinentry prompts):
+              exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP
+              # enable systemd-integration
+              exec "systemctl --user import-environment {,WAYLAND_}DISPLAY SWAYSOCK; systemctl --user start sway-session.target"
+              exec swaymsg -t subscribe '["shutdown"]' && systemctl --user stop sway-session.target
+            '';
+          }
+          // lib.optionalAttrs (cfg.package != null) {
+            "sway/config".source = lib.mkOptionDefault "${cfg.package}/etc/sway/config";
+          };
+        };
+
+        systemd.user.targets.sway-session = {
+          description = "sway compositor session";
+          documentation = [ "man:systemd.special(7)" ];
+          bindsTo = [ "graphical-session.target" ];
+          wants = [ "graphical-session-pre.target" ];
+          after = [ "graphical-session-pre.target" ];
+        };
+
+        # To make a Sway session available if a display manager like SDDM is enabled:
+        services.displayManager.sessionPackages = lib.optional (cfg.package != null) cfg.package;
+
+        # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1050913
+        # https://github.com/emersion/xdg-desktop-portal-wlr/blob/master/contrib/wlroots-portals.conf
+        # https://github.com/emersion/xdg-desktop-portal-wlr/pull/315
+        xdg.portal.config.sway = {
+          # Use xdg-desktop-portal-gtk for every portal interface...
+          default = [ "gtk" ];
+          # ... except for the ScreenCast, Screenshot and Secret
+          "org.freedesktop.impl.portal.ScreenCast" = "wlr";
+          "org.freedesktop.impl.portal.Screenshot" = "wlr";
+          # ignore inhibit bc gtk portal always returns as success,
+          # despite sway/the wlr portal not having an implementation,
+          # stopping firefox from using wayland idle-inhibit
+          "org.freedesktop.impl.portal.Inhibit" = "none";
+        };
+      }
+
+      (import ./wlroots.nix { inherit lib pkgs; })
+
+      (import ../wayland-session.nix {
+        inherit lib pkgs;
+        enableXWayland = cfg.xwayland.enable;
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [ ];
+}
diff --git a/nixos/modules/programs/wayland/compositors/wlroots/wayfire.nix b/nixos/modules/programs/wayland/compositors/wlroots/wayfire.nix
new file mode 100644
index 000000000000..b470956e064e
--- /dev/null
+++ b/nixos/modules/programs/wayland/compositors/wlroots/wayfire.nix
@@ -0,0 +1,74 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.wayfire;
+in
+{
+  meta.maintainers = with lib.maintainers; [ rewine ];
+
+  options.programs.wayfire = {
+    enable = lib.mkEnableOption "Wayfire, a wayland compositor based on wlroots";
+
+    package = lib.mkPackageOption pkgs "wayfire" { };
+
+    plugins = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = with pkgs.wayfirePlugins; [
+        wcm
+        wf-shell
+      ];
+      defaultText = lib.literalExpression "with pkgs.wayfirePlugins; [ wcm wf-shell ]";
+      example = lib.literalExpression ''
+        with pkgs.wayfirePlugins; [
+          wcm
+          wf-shell
+          wayfire-plugins-extra
+        ];
+      '';
+      description = ''
+        Additional plugins to use with the wayfire window manager.
+      '';
+    };
+    xwayland.enable = lib.mkEnableOption "XWayland" // {
+      default = true;
+    };
+  };
+
+  config =
+    let
+      finalPackage = pkgs.wayfire-with-plugins.override {
+        wayfire = cfg.package;
+        plugins = cfg.plugins;
+      };
+    in
+    lib.mkIf cfg.enable (
+      lib.mkMerge [
+        {
+          environment.systemPackages = [ finalPackage ];
+
+          services.displayManager.sessionPackages = [ finalPackage ];
+
+          xdg.portal = {
+            enable = lib.mkDefault true;
+            wlr.enable = lib.mkDefault true;
+            # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1050914
+            config.wayfire.default = lib.mkDefault [
+              "wlr"
+              "gtk"
+            ];
+          };
+        }
+
+        (import ./wlroots.nix { inherit lib pkgs; })
+
+        (import ../wayland-session.nix {
+          inherit lib pkgs;
+          enableXWayland = cfg.xwayland.enable;
+        })
+      ]
+    );
+}
diff --git a/nixos/modules/programs/wayland/compositors/wlroots/wlroots.nix b/nixos/modules/programs/wayland/compositors/wlroots/wlroots.nix
new file mode 100644
index 000000000000..df859afcf0d8
--- /dev/null
+++ b/nixos/modules/programs/wayland/compositors/wlroots/wlroots.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  pkgs,
+}:
+
+{
+  programs.obs-studio.plugins = lib.mkAfter (
+    with pkgs.obs-studio-plugins;
+    [
+      wlrobs
+    ]
+  );
+}
diff --git a/nixos/modules/programs/wayland/dwl.nix b/nixos/modules/programs/wayland/dwl.nix
deleted file mode 100644
index 5e3ac932b212..000000000000
--- a/nixos/modules/programs/wayland/dwl.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.programs.dwl;
-in
-{
-  options.programs.dwl = {
-    enable = lib.mkEnableOption ''
-      Dwl is a compact, hackable compositor for Wayland based on wlroots.
-      You can manually launch Dwl by executing "exec dwl" on a TTY.
-    '';
-
-    package = lib.mkPackageOption pkgs "dwl" {
-      example = ''
-        # Lets apply bar patch from:
-        # https://codeberg.org/dwl/dwl-patches/src/branch/main/patches/bar
-        (pkgs.dwl.override {
-          configH = ./dwl-config.h;
-        }).overrideAttrs (oldAttrs: {
-          buildInputs =
-            oldAttrs.buildInputs or []
-            ++ [
-              pkgs.libdrm
-              pkgs.fcft
-            ];
-          patches = oldAttrs.patches or [] ++ [
-            ./bar-0.7.patch
-          ];
-        });
-      '';
-    };
-
-    extraSessionCommands = lib.mkOption {
-      default = "";
-      type = lib.types.lines;
-      description = ''
-        Shell commands executed just before dwl is started.
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-
-    # Create systemd target for dwl session
-    systemd.user.targets.dwl-session = {
-      description = "dwl compositor session";
-      documentation = [ "man:systemd.special(7)" ];
-      bindsTo = [ "graphical-session.target" ];
-      wants = [ "graphical-session-pre.target" ];
-      after = [ "graphical-session-pre.target" ];
-    };
-
-    # Create wrapper script for dwl
-    environment.etc."xdg/dwl-session" = {
-      text = ''
-        #!${pkgs.runtimeShell}
-        # Import environment variables
-        ${cfg.extraSessionCommands}
-        # Setup systemd user environment
-        systemctl --user import-environment DISPLAY WAYLAND_DISPLAY
-        systemctl --user start dwl-session.target
-        # Start dwl
-        exec ${lib.getExe cfg.package}
-      '';
-      mode = "0755"; # Make it executable
-    };
-
-    # Create desktop entry for display managers
-    services.displayManager.sessionPackages =
-      let
-        dwlDesktopFile = pkgs.writeTextFile {
-          name = "dwl-desktop-entry";
-          destination = "/share/wayland-sessions/dwl.desktop";
-          text = ''
-            [Desktop Entry]
-            Name=dwl
-            Comment=Dynamic window manager for Wayland
-            Exec=/etc/xdg/dwl-session
-            Type=Application
-          '';
-        };
-
-        dwlSession = pkgs.symlinkJoin {
-          name = "dwl-session";
-          paths = [ dwlDesktopFile ];
-          passthru.providedSessions = [ "dwl" ];
-        };
-      in
-      [ dwlSession ];
-
-    # Configure XDG portal for dwl (minimal configuration)
-    xdg.portal.config.dwl.default = lib.mkDefault [
-      "wlr"
-      "gtk"
-    ];
-  };
-
-  meta.maintainers = with lib.maintainers; [ gurjaka ];
-}
diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
deleted file mode 100644
index 1c827fc6bf31..000000000000
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ /dev/null
@@ -1,143 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.programs.hyprland;
-
-  wayland-lib = import ./lib.nix { inherit lib; };
-in
-{
-  options.programs.hyprland = {
-    enable = lib.mkEnableOption ''
-      Hyprland, the dynamic tiling Wayland compositor that doesn't sacrifice on its looks.
-      You can manually launch Hyprland by executing {command}`Hyprland` on a TTY.
-      A configuration file will be generated in {file}`~/.config/hypr/hyprland.conf`.
-      See <https://wiki.hyprland.org> for more information'';
-
-    package =
-      lib.mkPackageOption pkgs "hyprland" {
-        extraDescription = ''
-          If the package is not overridable with `enableXWayland`, then the module option
-          {option}`xwayland` will have no effect.
-        '';
-      }
-      // {
-        apply =
-          p:
-          wayland-lib.genFinalPackage p {
-            enableXWayland = cfg.xwayland.enable;
-          };
-      };
-
-    portalPackage =
-      lib.mkPackageOption pkgs "xdg-desktop-portal-hyprland" {
-        extraDescription = ''
-          If the package is not overridable with `hyprland`, then the Hyprland package
-          used by the portal may differ from the one set in the module option {option}`package`.
-        '';
-      }
-      // {
-        apply =
-          p:
-          wayland-lib.genFinalPackage p {
-            hyprland = cfg.package;
-          };
-      };
-
-    xwayland.enable = lib.mkEnableOption "XWayland" // {
-      default = true;
-    };
-
-    withUWSM = lib.mkEnableOption null // {
-      description = ''
-        Launch Hyprland with the UWSM (Universal Wayland Session Manager) session manager.
-        This has improved systemd support and is recommended for most users.
-        This automatically starts appropiate targets like `graphical-session.target`,
-        and `wayland-session@Hyprland.target`.
-
-        ::: {.note}
-        Some changes may need to be made to Hyprland configs depending on your setup, see
-        [Hyprland wiki](https://wiki.hyprland.org/Useful-Utilities/Systemd-start/#uwsm).
-        :::
-      '';
-    };
-
-    systemd.setPath.enable = lib.mkEnableOption null // {
-      default = lib.versionOlder cfg.package.version "0.41.2";
-      defaultText = lib.literalExpression ''lib.versionOlder cfg.package.version "0.41.2"'';
-      example = false;
-      description = ''
-        Set environment path of systemd to include the current system's bin directory.
-        This is needed in Hyprland setups, where opening links in applications do not work.
-        Enabled by default for Hyprland versions older than 0.41.2.
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        environment.systemPackages = [ cfg.package ];
-
-        xdg.portal = {
-          enable = true;
-          extraPortals = [ cfg.portalPackage ];
-          configPackages = lib.mkDefault [ cfg.package ];
-        };
-
-        systemd = lib.mkIf cfg.systemd.setPath.enable {
-          user.extraConfig = ''
-            DefaultEnvironment="PATH=/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:$PATH"
-          '';
-        };
-      }
-
-      (lib.mkIf (cfg.withUWSM) {
-        programs.uwsm.enable = true;
-        # Configure UWSM to launch Hyprland from a display manager like SDDM
-        programs.uwsm.waylandCompositors = {
-          hyprland = {
-            prettyName = "Hyprland";
-            comment = "Hyprland compositor managed by UWSM";
-            binPath = "/run/current-system/sw/bin/Hyprland";
-          };
-        };
-      })
-      (lib.mkIf (!cfg.withUWSM) {
-        # To make a vanilla Hyprland session available in DM
-        services.displayManager.sessionPackages = [ cfg.package ];
-      })
-
-      (import ./wayland-session.nix {
-        inherit lib pkgs;
-        enableXWayland = cfg.xwayland.enable;
-        enableWlrPortal = false; # Hyprland has its own portal, wlr is not needed
-      })
-    ]
-  );
-
-  imports = [
-    (lib.mkRemovedOptionModule [
-      "programs"
-      "hyprland"
-      "xwayland"
-      "hidpi"
-    ] "XWayland patches are deprecated. Refer to https://wiki.hyprland.org/Configuring/XWayland")
-    (lib.mkRemovedOptionModule [
-      "programs"
-      "hyprland"
-      "enableNvidiaPatches"
-    ] "Nvidia patches are no longer needed")
-    (lib.mkRemovedOptionModule [
-      "programs"
-      "hyprland"
-      "nvidiaPatches"
-    ] "Nvidia patches are no longer needed")
-  ];
-
-  meta.maintainers = lib.teams.hyprland.members;
-}
diff --git a/nixos/modules/programs/wayland/labwc.nix b/nixos/modules/programs/wayland/labwc.nix
deleted file mode 100644
index abbcfad19c6e..000000000000
--- a/nixos/modules/programs/wayland/labwc.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.programs.labwc;
-in
-{
-  meta.maintainers = with lib.maintainers; [ ];
-
-  options.programs.labwc = {
-    enable = lib.mkEnableOption "labwc";
-    package = lib.mkPackageOption pkgs "labwc" { };
-  };
-
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        environment.systemPackages = [ cfg.package ];
-
-        xdg.portal.config.wlroots.default = lib.mkDefault [
-          "wlr"
-          "gtk"
-        ];
-
-        # To make a labwc session available for certain DMs like SDDM
-        services.displayManager.sessionPackages = [ cfg.package ];
-      }
-      (import ./wayland-session.nix { inherit lib pkgs; })
-    ]
-  );
-}
diff --git a/nixos/modules/programs/wayland/lib.nix b/nixos/modules/programs/wayland/lib.nix
deleted file mode 100644
index bc639dc6d0e0..000000000000
--- a/nixos/modules/programs/wayland/lib.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ lib }:
-
-{
-  genFinalPackage =
-    pkg: args:
-    let
-      expectedArgs = with lib; lib.naturalSort (lib.attrNames args);
-      existingArgs =
-        with lib;
-        naturalSort (intersectLists expectedArgs (attrNames (functionArgs pkg.override)));
-    in
-    if existingArgs != expectedArgs then pkg else pkg.override args;
-}
diff --git a/nixos/modules/programs/wayland/miracle-wm.nix b/nixos/modules/programs/wayland/miracle-wm.nix
deleted file mode 100644
index 3cee538c8997..000000000000
--- a/nixos/modules/programs/wayland/miracle-wm.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-
-let
-  cfg = config.programs.wayland.miracle-wm;
-in
-{
-  options.programs.wayland.miracle-wm = {
-    enable = lib.mkEnableOption ''
-      miracle-wm, a tiling Mir based Wayland compositor. You can manually launch miracle-wm by
-      executing "exec miracle-wm" on a TTY, or launch it from a display manager.
-      Consult the USERGUIDE.md at <https://github.com/mattkae/miracle-wm> for information on
-      how to use & configure it
-    '';
-  };
-
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        environment = {
-          systemPackages = [ pkgs.miracle-wm ];
-        };
-
-        # To make the miracle-wm session available if a display manager like SDDM is enabled:
-        services.displayManager.sessionPackages = [ pkgs.miracle-wm ];
-      }
-
-      (import ./wayland-session.nix {
-        inherit lib pkgs;
-        # Hardcoded path in Mir, not really possible to disable
-        enableXWayland = true;
-        # No portal support yet: https://github.com/mattkae/miracle-wm/issues/164
-        enableWlrPortal = false;
-        enableGtkPortal = false;
-      })
-    ]
-  );
-
-  meta.maintainers = with lib.maintainers; [ OPNA2608 ];
-}
diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
deleted file mode 100644
index 4092969a3e45..000000000000
--- a/nixos/modules/programs/wayland/niri.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.programs.niri;
-in
-{
-  options.programs.niri = {
-    enable = lib.mkEnableOption "Niri, a scrollable-tiling Wayland compositor";
-
-    package = lib.mkPackageOption pkgs "niri" { };
-  };
-
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        environment.systemPackages = [ cfg.package ];
-
-        services = {
-          displayManager.sessionPackages = [ cfg.package ];
-
-          # Recommended by upstream
-          # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
-          gnome.gnome-keyring.enable = lib.mkDefault true;
-        };
-
-        systemd.packages = [ cfg.package ];
-
-        xdg.portal = {
-          enable = lib.mkDefault true;
-
-          configPackages = [ cfg.package ];
-
-          # Recommended by upstream, required for screencast support
-          # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
-          extraPortals = [ pkgs.xdg-desktop-portal-gnome ];
-        };
-      }
-
-      (import ./wayland-session.nix {
-        inherit lib pkgs;
-        enableWlrPortal = false;
-        enableXWayland = false;
-      })
-    ]
-  );
-
-  meta.maintainers = with lib.maintainers; [
-    getchoo
-    sodiboo
-  ];
-}
diff --git a/nixos/modules/programs/wayland/river.nix b/nixos/modules/programs/wayland/river.nix
deleted file mode 100644
index c1e62938f2e0..000000000000
--- a/nixos/modules/programs/wayland/river.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.programs.river;
-
-  wayland-lib = import ./lib.nix { inherit lib; };
-in
-{
-  options.programs.river = {
-    enable = lib.mkEnableOption "river, a dynamic tiling Wayland compositor";
-
-    package =
-      lib.mkPackageOption pkgs "river" {
-        nullable = true;
-        extraDescription = ''
-          If the package is not overridable with `xwaylandSupport`, then the module option
-          {option}`xwayland` will have no effect.
-
-          Set to `null` to not add any River package to your path.
-          This should be done if you want to use the Home Manager River module to install River.
-        '';
-      }
-      // {
-        apply =
-          p:
-          if p == null then
-            null
-          else
-            wayland-lib.genFinalPackage p {
-              xwaylandSupport = cfg.xwayland.enable;
-            };
-      };
-
-    xwayland.enable = lib.mkEnableOption "XWayland" // {
-      default = true;
-    };
-
-    extraPackages = lib.mkOption {
-      type = with lib.types; listOf package;
-      default = with pkgs; [
-        swaylock
-        foot
-        dmenu
-      ];
-      defaultText = lib.literalExpression ''
-        with pkgs; [ swaylock foot dmenu ];
-      '';
-      example = lib.literalExpression ''
-        with pkgs; [ termite rofi light ]
-      '';
-      description = ''
-        Extra packages to be installed system wide. See
-        [Common X11 apps used on i3 with Wayland alternatives](https://github.com/swaywm/sway/wiki/i3-Migration-Guide#common-x11-apps-used-on-i3-with-wayland-alternatives)
-        for a list of useful software.
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        environment.systemPackages = lib.optional (cfg.package != null) cfg.package ++ cfg.extraPackages;
-
-        # To make a river session available if a display manager like SDDM is enabled:
-        services.displayManager.sessionPackages = lib.optional (cfg.package != null) cfg.package;
-
-        # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1050913
-        xdg.portal.config.river.default = lib.mkDefault [
-          "wlr"
-          "gtk"
-        ];
-      }
-
-      (import ./wayland-session.nix {
-        inherit lib pkgs;
-        enableXWayland = cfg.xwayland.enable;
-      })
-    ]
-  );
-
-  meta.maintainers = with lib.maintainers; [ GaetanLepage ];
-}
diff --git a/nixos/modules/programs/wayland/sway.nix b/nixos/modules/programs/wayland/sway.nix
deleted file mode 100644
index aa8dbf4e5200..000000000000
--- a/nixos/modules/programs/wayland/sway.nix
+++ /dev/null
@@ -1,208 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.programs.sway;
-
-  wayland-lib = import ./lib.nix { inherit lib; };
-in
-{
-  options.programs.sway = {
-    enable = lib.mkEnableOption ''
-      Sway, the i3-compatible tiling Wayland compositor. You can manually launch
-      Sway by executing "exec sway" on a TTY. Copy /etc/sway/config to
-      ~/.config/sway/config to modify the default configuration. See
-      <https://github.com/swaywm/sway/wiki> and
-      "man 5 sway" for more information'';
-
-    package =
-      lib.mkPackageOption pkgs "sway" {
-        nullable = true;
-        extraDescription = ''
-          If the package is not overridable with `extraSessionCommands`, `extraOptions`,
-          `withBaseWrapper`, `withGtkWrapper`, `enableXWayland` and `isNixOS`,
-          then the module options {option}`wrapperFeatures`, {option}`extraSessionCommands`,
-          {option}`extraOptions` and {option}`xwayland` will have no effect.
-
-          Set to `null` to not add any Sway package to your path.
-          This should be done if you want to use the Home Manager Sway module to install Sway.
-        '';
-      }
-      // {
-        apply =
-          p:
-          if p == null then
-            null
-          else
-            wayland-lib.genFinalPackage p {
-              extraSessionCommands = cfg.extraSessionCommands;
-              extraOptions = cfg.extraOptions;
-              withBaseWrapper = cfg.wrapperFeatures.base;
-              withGtkWrapper = cfg.wrapperFeatures.gtk;
-              enableXWayland = cfg.xwayland.enable;
-              isNixOS = true;
-            };
-      };
-
-    wrapperFeatures = {
-      base =
-        lib.mkEnableOption ''
-          the base wrapper to execute extra session commands and prepend a
-          dbus-run-session to the sway command''
-        // {
-          default = true;
-        };
-      gtk = lib.mkEnableOption ''
-        the wrapGAppsHook wrapper to execute sway with required environment
-        variables for GTK applications'';
-    };
-
-    extraSessionCommands = lib.mkOption {
-      type = lib.types.lines;
-      default = "";
-      example = ''
-        # SDL:
-        export SDL_VIDEODRIVER=wayland
-        # QT (needs qt5.qtwayland in systemPackages):
-        export QT_QPA_PLATFORM=wayland-egl
-        export QT_WAYLAND_DISABLE_WINDOWDECORATION="1"
-        # Fix for some Java AWT applications (e.g. Android Studio),
-        # use this if they aren't displayed properly:
-        export _JAVA_AWT_WM_NONREPARENTING=1
-      '';
-      description = ''
-        Shell commands executed just before Sway is started. See
-        <https://github.com/swaywm/sway/wiki/Running-programs-natively-under-wayland>
-        and <https://github.com/swaywm/wlroots/blob/master/docs/env_vars.md>
-        for some useful environment variables.
-      '';
-    };
-
-    extraOptions = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
-      default = [ ];
-      example = [
-        "--verbose"
-        "--debug"
-        "--unsupported-gpu"
-      ];
-      description = ''
-        Command line arguments passed to launch Sway. Please DO NOT report
-        issues if you use an unsupported GPU (proprietary drivers).
-      '';
-    };
-
-    xwayland.enable = lib.mkEnableOption "XWayland" // {
-      default = true;
-    };
-
-    extraPackages = lib.mkOption {
-      type = with lib.types; listOf package;
-      # Packages used in default config
-      default = with pkgs; [
-        brightnessctl
-        foot
-        grim
-        pulseaudio
-        swayidle
-        swaylock
-        wmenu
-      ];
-      defaultText = lib.literalExpression ''
-        with pkgs; [ brightnessctl foot grim pulseaudio swayidle swaylock wmenu ];
-      '';
-      example = lib.literalExpression ''
-        with pkgs; [ i3status i3status-rust termite rofi light ]
-      '';
-      description = ''
-        Extra packages to be installed system wide. See
-        <https://github.com/swaywm/sway/wiki/Useful-add-ons-for-sway> and
-        <https://github.com/swaywm/sway/wiki/i3-Migration-Guide#common-x11-apps-used-on-i3-with-wayland-alternatives>
-        for a list of useful software.
-      '';
-    };
-  };
-
-  config = lib.mkIf cfg.enable (
-    lib.mkMerge [
-      {
-        assertions = [
-          {
-            assertion = cfg.extraSessionCommands != "" -> cfg.wrapperFeatures.base;
-            message = ''
-              The extraSessionCommands for Sway will not be run if wrapperFeatures.base is disabled.
-            '';
-          }
-        ];
-
-        warnings =
-          lib.mkIf
-            (
-              (lib.elem "nvidia" config.services.xserver.videoDrivers)
-              && (lib.versionOlder (lib.versions.major (lib.getVersion config.hardware.nvidia.package)) "551")
-            )
-            [
-              "Using Sway with Nvidia driver version <= 550 may result in a broken system. Configure hardware.nvidia.package to use a newer version."
-            ];
-
-        environment = {
-          systemPackages = lib.optional (cfg.package != null) cfg.package ++ cfg.extraPackages;
-
-          # Needed for the default wallpaper:
-          pathsToLink = lib.optional (cfg.package != null) "/share/backgrounds/sway";
-
-          etc = {
-            "sway/config.d/nixos.conf".source = pkgs.writeText "nixos.conf" ''
-              # Import the most important environment variables into the D-Bus and systemd
-              # user environments (e.g. required for screen sharing and Pinentry prompts):
-              exec dbus-update-activation-environment --systemd DISPLAY WAYLAND_DISPLAY SWAYSOCK XDG_CURRENT_DESKTOP
-              # enable systemd-integration
-              exec "systemctl --user import-environment {,WAYLAND_}DISPLAY SWAYSOCK; systemctl --user start sway-session.target"
-              exec swaymsg -t subscribe '["shutdown"]' && systemctl --user stop sway-session.target
-            '';
-          }
-          // lib.optionalAttrs (cfg.package != null) {
-            "sway/config".source = lib.mkOptionDefault "${cfg.package}/etc/sway/config";
-          };
-        };
-
-        systemd.user.targets.sway-session = {
-          description = "sway compositor session";
-          documentation = [ "man:systemd.special(7)" ];
-          bindsTo = [ "graphical-session.target" ];
-          wants = [ "graphical-session-pre.target" ];
-          after = [ "graphical-session-pre.target" ];
-        };
-
-        # To make a Sway session available if a display manager like SDDM is enabled:
-        services.displayManager.sessionPackages = lib.optional (cfg.package != null) cfg.package;
-
-        # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1050913
-        # https://github.com/emersion/xdg-desktop-portal-wlr/blob/master/contrib/wlroots-portals.conf
-        # https://github.com/emersion/xdg-desktop-portal-wlr/pull/315
-        xdg.portal.config.sway = {
-          # Use xdg-desktop-portal-gtk for every portal interface...
-          default = [ "gtk" ];
-          # ... except for the ScreenCast, Screenshot and Secret
-          "org.freedesktop.impl.portal.ScreenCast" = "wlr";
-          "org.freedesktop.impl.portal.Screenshot" = "wlr";
-          # ignore inhibit bc gtk portal always returns as success,
-          # despite sway/the wlr portal not having an implementation,
-          # stopping firefox from using wayland idle-inhibit
-          "org.freedesktop.impl.portal.Inhibit" = "none";
-        };
-      }
-
-      (import ./wayland-session.nix {
-        inherit lib pkgs;
-        enableXWayland = cfg.xwayland.enable;
-      })
-    ]
-  );
-
-  meta.maintainers = with lib.maintainers; [ ];
-}
diff --git a/nixos/modules/programs/wayland/wayfire.nix b/nixos/modules/programs/wayland/wayfire.nix
deleted file mode 100644
index 1c3950bff47d..000000000000
--- a/nixos/modules/programs/wayland/wayfire.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-let
-  cfg = config.programs.wayfire;
-in
-{
-  meta.maintainers = with lib.maintainers; [ rewine ];
-
-  options.programs.wayfire = {
-    enable = lib.mkEnableOption "Wayfire, a wayland compositor based on wlroots";
-
-    package = lib.mkPackageOption pkgs "wayfire" { };
-
-    plugins = lib.mkOption {
-      type = lib.types.listOf lib.types.package;
-      default = with pkgs.wayfirePlugins; [
-        wcm
-        wf-shell
-      ];
-      defaultText = lib.literalExpression "with pkgs.wayfirePlugins; [ wcm wf-shell ]";
-      example = lib.literalExpression ''
-        with pkgs.wayfirePlugins; [
-          wcm
-          wf-shell
-          wayfire-plugins-extra
-        ];
-      '';
-      description = ''
-        Additional plugins to use with the wayfire window manager.
-      '';
-    };
-    xwayland.enable = lib.mkEnableOption "XWayland" // {
-      default = true;
-    };
-  };
-
-  config =
-    let
-      finalPackage = pkgs.wayfire-with-plugins.override {
-        wayfire = cfg.package;
-        plugins = cfg.plugins;
-      };
-    in
-    lib.mkIf cfg.enable (
-      lib.mkMerge [
-        {
-          environment.systemPackages = [ finalPackage ];
-
-          services.displayManager.sessionPackages = [ finalPackage ];
-
-          xdg.portal = {
-            enable = lib.mkDefault true;
-            wlr.enable = lib.mkDefault true;
-            # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1050914
-            config.wayfire.default = lib.mkDefault [
-              "wlr"
-              "gtk"
-            ];
-          };
-        }
-        (import ./wayland-session.nix {
-          inherit lib pkgs;
-          enableXWayland = cfg.xwayland.enable;
-        })
-      ]
-    );
-}
diff --git a/nixos/modules/programs/wayland/wayland-session.nix b/nixos/modules/programs/wayland/wayland-session.nix
deleted file mode 100644
index 591759ce6268..000000000000
--- a/nixos/modules/programs/wayland/wayland-session.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  pkgs,
-  enableXWayland ? true,
-  enableWlrPortal ? true,
-  enableGtkPortal ? true,
-}:
-
-{
-  security = {
-    polkit.enable = true;
-    pam.services.swaylock = { };
-  };
-
-  programs = {
-    dconf.enable = lib.mkDefault true;
-    xwayland.enable = lib.mkIf enableXWayland (lib.mkDefault true);
-    obs-studio.plugins = lib.mkAfter (with pkgs.obs-studio-plugins; [ wlrobs ]);
-  };
-
-  services.graphical-desktop.enable = true;
-
-  xdg.portal.wlr.enable = lib.mkIf enableWlrPortal true;
-  xdg.portal.extraPortals = lib.mkIf enableGtkPortal [
-    pkgs.xdg-desktop-portal-gtk
-  ];
-
-  # Window manager only sessions (unlike DEs) don't handle XDG
-  # autostart files, so force them to run the service
-  services.xserver.desktopManager.runXdgAutostartIfNone = lib.mkDefault true;
-}
