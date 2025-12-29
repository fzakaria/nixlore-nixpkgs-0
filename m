From: "GOUKOURURI007" <yjc.goukou@foxmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bspwm: add updateSessionEnvironment option
Date: Mon, 29 Dec 2025 07:08:17 +0000
Message-ID: <474982.patch.e536437379dd@nixpkgs.nixlore.dev>
In-Reply-To: <474982@nixpkgs.nixlore.dev>
References: <474982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474982/commits/e536437379dd8aa0f4e37629cc4a6a2fe1bdd9ea
X-GitHub-Login: GOKORURI007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an option to synchronize the graphical session environment with the
systemd and DBus user instances upon bspwm startup.

This implementation follows the pattern used in the i3 module, ensuring
that essential variables such as PATH, DISPLAY, XAUTHORITY, and various
XDG_* directories are correctly propagated.

This fixes issues where systemd user services (e.g., notification daemons,
clipboard syncers, or status bars) fail to start or function correctly
due to missing environment context.

The option is enabled by default to ensure a consistent out-of-the-box
experience across NixOS window managers.
---
 .../modules/services/x11/window-managers/bspwm.nix  | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/services/x11/window-managers/bspwm.nix b/nixos/modules/services/x11/window-managers/bspwm.nix
index 364b4335dbfa..30462227c1ae 100644
--- a/nixos/modules/services/x11/window-managers/bspwm.nix
+++ b/nixos/modules/services/x11/window-managers/bspwm.nix
@@ -9,6 +9,10 @@ with lib;
 
 let
   cfg = config.services.xserver.windowManager.bspwm;
+  updateSessionEnvironmentScript = ''
+    systemctl --user import-environment PATH DISPLAY XAUTHORITY DESKTOP_SESSION XDG_CONFIG_DIRS XDG_DATA_DIRS XDG_RUNTIME_DIR XDG_SESSION_ID DBUS_SESSION_BUS_ADDRESS || true
+    dbus-update-activation-environment --systemd --all || true
+  '';
 in
 
 {
@@ -26,6 +30,14 @@ in
           If null, $HOME/.config/bspwm/bspwmrc will be used.
         '';
       };
+      updateSessionEnvironment = mkOption {
+        default = true;
+        type = types.bool;
+        description = ''
+          Whether to run dbus-update-activation-environment and systemctl import-environment before session start.
+          Required for xdg portals to function properly.
+        '';
+      };
 
       sxhkd = {
         package = mkPackageOption pkgs "sxhkd" { };
@@ -47,6 +59,7 @@ in
       name = "bspwm";
       start = ''
         export _JAVA_AWT_WM_NONREPARENTING=1
+        ${lib.optionalString cfg.updateSessionEnvironment updateSessionEnvironmentScript}
         SXHKD_SHELL=/bin/sh ${cfg.sxhkd.package}/bin/sxhkd ${
           optionalString (cfg.sxhkd.configFile != null) "-c ${escapeShellArg cfg.sxhkd.configFile}"
         } &
