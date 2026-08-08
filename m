From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/kwm: init
Date: Sat, 08 Aug 2026 05:52:20 +0000
Message-ID: <550395.patch.a1b0991d4dad@nixpkgs.nixlore.dev>
In-Reply-To: <550395@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395/commits/a1b0991d4dadb8474b1ba9caeb7ce90fc2491004
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/wayland/kwm.nix        | 104 ++++++++++++++++++
 3 files changed, 107 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/kwm.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index aaef0bfbcb53..117fb063e5bd 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -191,6 +191,8 @@
 
 - [river](https://isaacfreund.com/software/river/), a non-monolithic Wayland compositor.  Unlike other Wayland compositors, river does not combine the compositor and window manager into one program.  Instead, users can choose any window manager implementing the [river-window-management-v1](https://isaacfreund.com/docs/wayland/river-window-management-v1) protocol.  Available as [programs.river](#opt-programs.river.enable).
 
+- [kwm](https://github.com/kewuaa/kwm), a DWM-like dynamic tiling window manager implementing the river-window-management-v1 protocol.  Available as [programs.kwm](#opt-programs.kwm.enable).
+
 - [Entropy](https://github.com/ergohaven/entropy), a configurator for programmable keyboards and input devices running Vial-QMK/RMK firmware. Available as [programs.entropy](#opt-programs.entropy.enable).
 
 - [Kvrocks](https://kvrocks.apache.org/), a distributed key value NoSQL database compatible with the Redis protocol. Available as [services.kvrocks](#opt-services.kvrocks.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4cacde393e11..8cec84d02076 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -372,6 +372,7 @@
   ./programs/wayland/hyprlock.nix
   ./programs/wayland/ironbar.nix
   ./programs/wayland/kanshi.nix
+  ./programs/wayland/kwm.nix
   ./programs/wayland/labwc.nix
   ./programs/wayland/mango.nix
   ./programs/wayland/miracle-wm.nix
diff --git a/nixos/modules/programs/wayland/kwm.nix b/nixos/modules/programs/wayland/kwm.nix
new file mode 100644
index 000000000000..81f33bcbdad6
--- /dev/null
+++ b/nixos/modules/programs/wayland/kwm.nix
@@ -0,0 +1,104 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.kwm;
+  river = config.programs.river.package;
+
+  # River does not export WAYLAND_DISPLAY to the systemd activation
+  # environment, so signal readiness to UWSM before starting kwm.
+  uwsmInit = pkgs.writeShellScript "kwm-uwsm-init" ''
+    ${lib.getExe config.programs.uwsm.package} finalize
+    exec ${lib.getExe cfg.package}
+  '';
+in
+{
+  options.programs.kwm = {
+    enable = lib.mkEnableOption "kwm";
+    package = lib.mkPackageOption pkgs "kwm" {
+      example = ''
+        pkgs.kwm.override {
+          conf = ./config.zon;
+        }
+      '';
+    };
+    withUWSM = lib.mkEnableOption "starting kwm on river through uwsm (Unified Wayland Session Manager), which works without a display manager and activates `graphical-session.target` for the portal and XDG autostart services";
+    extraPackages = lib.mkOption {
+      type = with lib.types; listOf package;
+      default = with pkgs; [
+        foot
+        wmenu
+      ];
+
+      defaultText = lib.literalExpression ''
+        with pkgs; [ foot wmenu ];
+      '';
+
+      example = lib.literalExpression ''
+        with pkgs; [ alacritty fuzzel kanshi ]
+      '';
+
+      description = ''
+        Extra packages to be installed system wide.  The defaults are the
+        terminal and launcher that kwm's default configuration starts.  See
+        [useful software suggested by
+        river](https://codeberg.org/river/wiki/src/branch/main/pages/useful-software.md).
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        # kwm starts kwim by store path; kwim is also on PATH for `kwim list`
+        # and `kwim apply`, which kwm(1) points users to, and for its manuals
+        environment.systemPackages = [
+          cfg.package
+          pkgs.kwim
+        ];
+
+        # Session that runs `river -c kwm`, listed before the bare river session
+        services.displayManager.sessionPackages = lib.mkBefore [ cfg.package ];
+
+        # Session file sets XDG_CURRENT_DESKTOP to kwm:wlroots
+        xdg.portal.config.kwm.default = lib.mkDefault [
+          "wlr"
+          "gtk"
+        ];
+
+        programs.river = {
+          enable = true;
+          inherit (cfg) extraPackages;
+        };
+      }
+
+      (lib.mkIf cfg.withUWSM {
+        assertions = [
+          {
+            assertion = river != null;
+            message = "programs.kwm.withUWSM needs programs.river.package to be set, since the UWSM entry runs river by store path.";
+          }
+        ];
+
+        programs.uwsm = {
+          enable = true;
+          waylandCompositors.kwm = lib.mkIf (river != null) {
+            prettyName = lib.mkDefault "kwm";
+            comment = lib.mkDefault "kwm on the River compositor managed by UWSM";
+            binPath = lib.mkDefault (lib.getExe river);
+            extraArgs = lib.mkDefault [
+              "-c"
+              "${uwsmInit}"
+            ];
+          };
+        };
+      })
+    ]
+  );
+
+  meta.maintainers = with lib.maintainers; [ yiyu ];
+}
