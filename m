From: "FrdrCkII" <FrdrCkII@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emptty: add module
Date: Wed, 03 Jun 2026 08:24:49 +0000
Message-ID: <527476.patch.6be6c5433174@nixpkgs.nixlore.dev>
In-Reply-To: <527476@nixpkgs.nixlore.dev>
References: <527476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527476/commits/6be6c5433174dad062ee78fc378decf4ece66643
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/display-managers/emptty.nix      | 111 ++++++++++++++++++
 2 files changed, 112 insertions(+)
 create mode 100644 nixos/modules/services/display-managers/emptty.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3ba8703f8555..30800f42e663 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -620,6 +620,7 @@
   ./services/display-managers/cosmic-greeter.nix
   ./services/display-managers/default.nix
   ./services/display-managers/dms-greeter.nix
+  ./services/display-managers/emptty.nix
   ./services/display-managers/gdm.nix
   ./services/display-managers/generic.nix
   ./services/display-managers/greetd.nix
diff --git a/nixos/modules/services/display-managers/emptty.nix b/nixos/modules/services/display-managers/emptty.nix
new file mode 100644
index 000000000000..58b45b37f69d
--- /dev/null
+++ b/nixos/modules/services/display-managers/emptty.nix
@@ -0,0 +1,111 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.displayManager.emptty;
+  desktops = config.services.displayManager.sessionData.desktops;
+
+  settingsFormat =
+    name: settings:
+    pkgs.writeText name ''
+      ${lib.concatMapAttrsStringSep "\n" (
+        n: v:
+        if lib.isString v || lib.isPath v then
+          "${n}=${v}"
+        else if lib.isInt v then
+          "${n}=${toString v}"
+        else if lib.isBool v then
+          "${n}=${if v then "true" else "false"}"
+        else
+          ""
+      ) settings}
+    '';
+in
+{
+  options = {
+    services.displayManager.emptty = {
+      enable = lib.mkEnableOption "emptty as the display manager";
+
+      package = lib.mkPackageOption pkgs [ "emptty" ] { };
+
+      settings = lib.mkOption {
+        type =
+          with lib.types;
+          attrsOf (
+            nullOr (oneOf [
+              str
+              int
+              bool
+              path
+            ])
+          );
+        default = { };
+        description = ''
+          Configuration for emptty, provided as a Nix attribute set and automatically
+          serialized to simple key-value pair.
+          See [emptty configuration documentation](https://github.com/tvrzna/emptty/blob/master/README.md) for available options.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    security.pam.services = {
+      emptty = {
+        unixAuth = true;
+        startSession = true;
+        enableGnomeKeyring = lib.mkDefault config.services.gnome.gnome-keyring.enable;
+      };
+    };
+
+    environment.systemPackages = [ cfg.package ];
+
+    services = {
+      dbus.packages = [ cfg.package ];
+      xserver = {
+        display = null;
+      };
+      displayManager = {
+        enable = true;
+        generic = {
+          enable = true;
+          execCmd = "exec ${lib.getExe cfg.package} --daemon --config ${settingsFormat "config" cfg.settings}";
+        };
+        emptty = {
+          settings = {
+            TTY_NUMBER = 1;
+            SWITCH_TTY = lib.mkDefault true;
+            XORG_ARGS = toString config.services.xserver.displayManager.xserverArgs;
+            XORG_SESSIONS_PATH = "${desktops}/share/xsessions";
+            WAYLAND_SESSIONS_PATH = "${desktops}/share/wayland-sessions";
+          };
+        };
+      };
+    };
+
+    systemd.services.display-manager = {
+      unitConfig = {
+        Wants = [ "systemd-user-sessions.service" ];
+        After = [
+          "systemd-user-sessions.service"
+          "plymouth-quit-wait.service"
+        ];
+      };
+      serviceConfig = {
+        Type = "idle";
+        StandardInput = "tty";
+        TTYPath = "/dev/tty${toString cfg.settings.TTY_NUMBER or 1}";
+        TTYReset = "yes";
+        TTYVHangup = "yes";
+        TTYVTDisallocate = true;
+        KillMode = "process";
+        IgnoreSIGPIPE = "no";
+        SendSIGHUP = "yes";
+      };
+      restartIfChanged = false;
+    };
+  };
+}
