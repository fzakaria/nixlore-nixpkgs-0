From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/river: init
Date: Sat, 08 Aug 2026 05:52:17 +0000
Message-ID: <550395.patch.f584f3e323f6@nixpkgs.nixlore.dev>
In-Reply-To: <550395@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395/commits/f584f3e323f6accc4b45ff88c04e5da86822279b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  4 +
 nixos/modules/module-list.nix                 |  1 +
 .../programs/wayland/river-classic.nix        | 87 +++++++++++++++++++
 nixos/modules/programs/wayland/river.nix      | 84 +++++++++++-------
 4 files changed, 144 insertions(+), 32 deletions(-)
 create mode 100644 nixos/modules/programs/wayland/river-classic.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index ea2fd743ac31..aaef0bfbcb53 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -189,6 +189,8 @@
 
 - [bulwark](https://github.com/bulwarkmail/webmail), a modern, self-hosted webmail client for Stalwart Mail Server. Available as [services.bulwark](#opt-services.bulwark.enable).
 
+- [river](https://isaacfreund.com/software/river/), a non-monolithic Wayland compositor.  Unlike other Wayland compositors, river does not combine the compositor and window manager into one program.  Instead, users can choose any window manager implementing the [river-window-management-v1](https://isaacfreund.com/docs/wayland/river-window-management-v1) protocol.  Available as [programs.river](#opt-programs.river.enable).
+
 - [Entropy](https://github.com/ergohaven/entropy), a configurator for programmable keyboards and input devices running Vial-QMK/RMK firmware. Available as [programs.entropy](#opt-programs.entropy.enable).
 
 - [Kvrocks](https://kvrocks.apache.org/), a distributed key value NoSQL database compatible with the Redis protocol. Available as [services.kvrocks](#opt-services.kvrocks.enable).
@@ -232,6 +234,8 @@
 - `immich-public-proxy` has been updated to 4.x, which requires Immich 3.0.0 or newer and no longer reads some old config keys.
   Check [`services.immich-public-proxy.settings`](#opt-services.immich-public-proxy.settings) against the [upstream upgrade notes](https://docs.ipp.nz/upgrading#upgrading-to-4-0).
 
+- `programs.river` no longer refers to river-classic, which was renamed to [`programs.river-classic`](#opt-programs.river-classic.enable) in NixOS 25.11.  It now configures river 0.4 and later, which needs a separate window manager such as kwm, and the default of [`programs.river.extraPackages`](#opt-programs.river.extraPackages) is now empty.  If you still use `programs.river` for river 0.3, switch to `programs.river-classic`.
+
 - `services.music-assistant` no longer ships the service API credentials that upstream bundles
   only in its official release builds. Providers that rely on them (`spotify`, `qobuz`,
   `apple_music`, `theaudiodb`, `fanarttv`) no longer work out of the box. Register your own
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e2edab7ec4b3..4cacde393e11 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -378,6 +378,7 @@
   ./programs/wayland/niri.nix
   ./programs/wayland/noctalia.nix
   ./programs/wayland/pinnacle.nix
+  ./programs/wayland/river-classic.nix
   ./programs/wayland/river.nix
   ./programs/wayland/sway.nix
   ./programs/wayland/umbriel.nix
diff --git a/nixos/modules/programs/wayland/river-classic.nix b/nixos/modules/programs/wayland/river-classic.nix
new file mode 100644
index 000000000000..f636a5218e76
--- /dev/null
+++ b/nixos/modules/programs/wayland/river-classic.nix
@@ -0,0 +1,87 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.river-classic;
+
+  wayland-lib = import ./lib.nix { inherit lib; };
+in
+{
+  options.programs.river-classic = {
+    enable = lib.mkEnableOption "river-classic, a dynamic tiling Wayland compositor";
+
+    package =
+      lib.mkPackageOption pkgs "river-classic" {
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
+        with pkgs; [ alacritty rofi light ]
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
+      (import ./wayland-session.nix {
+        inherit lib pkgs;
+        enableXWayland = cfg.xwayland.enable;
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [ GaetanLepage ];
+}
diff --git a/nixos/modules/programs/wayland/river.nix b/nixos/modules/programs/wayland/river.nix
index 6e8a811e549c..559cafd81908 100644
--- a/nixos/modules/programs/wayland/river.nix
+++ b/nixos/modules/programs/wayland/river.nix
@@ -6,16 +6,27 @@
 }:
 
 let
-  cfg = config.programs.river-classic;
+  cfg = config.programs.river;
 
   wayland-lib = import ./lib.nix { inherit lib; };
+
+  # River does not export WAYLAND_DISPLAY to the systemd activation
+  # environment, so UWSM would never see the session become ready.  Run
+  # `uwsm finalize` before river's usual init executable.
+  uwsmInit = pkgs.writeShellScript "river-uwsm-init" ''
+    ${lib.getExe config.programs.uwsm.package} finalize
+    init="''${XDG_CONFIG_HOME:-$HOME/.config}/river/init"
+    if [ -x "$init" ]; then
+      exec "$init"
+    fi
+  '';
 in
 {
-  options.programs.river-classic = {
-    enable = lib.mkEnableOption "river-classic, a dynamic tiling Wayland compositor";
+  options.programs.river = {
+    enable = lib.mkEnableOption "river, a non-monolithic Wayland compositor";
 
     package =
-      lib.mkPackageOption pkgs "river-classic" {
+      lib.mkPackageOption pkgs "river" {
         nullable = true;
         extraDescription = ''
           If the package is not overridable with `xwaylandSupport`, then the module option
@@ -40,46 +51,33 @@ in
       default = true;
     };
 
+    withUWSM = lib.mkEnableOption "UWSM (Unified Wayland Session Manager) to run river without a display manager while still activating `graphical-session.target` for the portal and XDG autostart services";
+
     extraPackages = lib.mkOption {
       type = with lib.types; listOf package;
-      default = with pkgs; [
-        swaylock
-        foot
-        dmenu
-      ];
-      defaultText = lib.literalExpression ''
-        with pkgs; [ swaylock foot dmenu ];
-      '';
+      default = [ ];
       example = lib.literalExpression ''
         with pkgs; [ alacritty rofi light ]
       '';
       description = ''
-        Extra packages to be installed system wide. See
-        [Common X11 apps used on i3 with Wayland alternatives](https://github.com/swaywm/sway/wiki/i3-Migration-Guide#common-x11-apps-used-on-i3-with-wayland-alternatives)
-        for a list of useful software.
+        Extra packages to be installed system wide.  River needs a window
+        manager implementing the river-window-management-v1 protocol, such as
+        kwm.  See [useful software suggested by
+        river](https://codeberg.org/river/wiki/src/branch/main/pages/useful-software.md).
       '';
     };
   };
 
-  imports = [
-    (lib.mkRenamedOptionModule [ "programs" "river" "enable" ] [ "programs" "river-classic" "enable" ])
-    (lib.mkRenamedOptionModule
-      [ "programs" "river" "package" ]
-      [ "programs" "river-classic" "package" ]
-    )
-    (lib.mkRenamedOptionModule
-      [ "programs" "river" "xwayland" "enable" ]
-      [ "programs" "river-classic" "xwayland" "enable" ]
-    )
-    (lib.mkRenamedOptionModule
-      [ "programs" "river" "extraPackages" ]
-      [ "programs" "river-classic" "extraPackages" ]
-    )
-  ];
-
   config = lib.mkIf cfg.enable (
     lib.mkMerge [
       {
+        assertions = [
+          {
+            assertion = !config.programs.river-classic.enable;
+            message = "programs.river and programs.river-classic both install a `river` binary and session; enable only one of them.";
+          }
+        ];
+
         environment.systemPackages = lib.optional (cfg.package != null) cfg.package ++ cfg.extraPackages;
 
         # To make a river session available if a display manager like SDDM is enabled:
@@ -96,8 +94,30 @@ in
         inherit lib pkgs;
         enableXWayland = cfg.xwayland.enable;
       })
+
+      (lib.mkIf cfg.withUWSM {
+        assertions = [
+          {
+            assertion = cfg.package != null;
+            message = "programs.river.withUWSM needs programs.river.package to be set, since the UWSM entry runs river by store path.";
+          }
+        ];
+
+        programs.uwsm = {
+          enable = true;
+          waylandCompositors.river = lib.mkIf (cfg.package != null) {
+            prettyName = lib.mkDefault "River";
+            comment = lib.mkDefault "River compositor managed by UWSM";
+            binPath = lib.mkDefault (lib.getExe cfg.package);
+            extraArgs = lib.mkDefault [
+              "-c"
+              "${uwsmInit}"
+            ];
+          };
+        };
+      })
     ]
   );
 
-  meta.maintainers = with lib.maintainers; [ GaetanLepage ];
+  meta.maintainers = with lib.maintainers; [ yiyu ];
 }
