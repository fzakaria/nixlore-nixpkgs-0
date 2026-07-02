From: "FrdrCkII" <FrdrCkII@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/emptty: init module
Date: Thu, 02 Jul 2026 14:18:11 +0000
Message-ID: <537820.patch.6ad223a332e1@nixpkgs.nixlore.dev>
In-Reply-To: <537820@nixpkgs.nixlore.dev>
References: <537820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537820/commits/6ad223a332e1610d261bc542f2c767bf81f28caf
X-GitHub-Login: FrdrCkII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/display-managers/emptty.nix      | 132 ++++++++++++++++++
 nixos/modules/services/x11/xserver.nix        |   1 +
 3 files changed, 134 insertions(+)
 create mode 100644 nixos/modules/services/display-managers/emptty.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 692b4462c928..c2aac7882555 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -622,6 +622,7 @@
   ./services/display-managers/cosmic-greeter.nix
   ./services/display-managers/default.nix
   ./services/display-managers/dms-greeter.nix
+  ./services/display-managers/emptty.nix
   ./services/display-managers/gdm.nix
   ./services/display-managers/generic.nix
   ./services/display-managers/greetd.nix
diff --git a/nixos/modules/services/display-managers/emptty.nix b/nixos/modules/services/display-managers/emptty.nix
new file mode 100644
index 000000000000..92179911b32b
--- /dev/null
+++ b/nixos/modules/services/display-managers/emptty.nix
@@ -0,0 +1,132 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  dmcfg = config.services.displayManager;
+  cfg = config.services.displayManager.emptty;
+  desktops = config.services.displayManager.sessionData.desktops;
+
+  emptty = cfg.package.override { x11Support = cfg.x11Support; };
+
+  settingsFormat = pkgs.formats.keyValue { };
+in
+{
+  options = {
+    services.displayManager.emptty = {
+      enable = lib.mkEnableOption "emptty as the display manager";
+      x11Support = lib.mkOption {
+        description = "Whether to enable support for X11";
+        type = lib.types.bool;
+        default = config.services.xserver.enable;
+        defaultText = "services.xserver.enable";
+      };
+
+      package = lib.mkPackageOption pkgs "emptty" { };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = settingsFormat.type;
+        };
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
+    assertions = [
+      {
+        assertion = dmcfg.autoLogin.enable -> dmcfg.sessionData.autologinSession != null;
+        message = ''
+          emptty auto-login requires that services.displayManager.defaultSession is set.
+        '';
+      }
+    ];
+
+    security.pam.services = {
+      emptty = {
+        unixAuth = true;
+        startSession = true;
+        enableGnomeKeyring = lib.mkDefault config.services.gnome.gnome-keyring.enable;
+        rules.auth.autologin = {
+          enable = dmcfg.autoLogin.enable;
+          order = config.security.pam.services.emptty.rules.auth.unix.order - 10;
+          control = "sufficient";
+          modulePath = "${config.security.pam.package}/lib/security/pam_succeed_if.so";
+          settings.quiet = true;
+          args = [
+            "user"
+            "="
+            dmcfg.autoLogin.user
+          ];
+        };
+      };
+    };
+
+    environment.systemPackages = [ emptty ];
+
+    services = {
+      dbus.packages = [ emptty ];
+      xserver = {
+        display = null;
+      };
+      displayManager = {
+        enable = true;
+        generic = {
+          enable = true;
+          execCmd = "exec ${lib.getExe emptty} --daemon --config ${settingsFormat.generate "config" cfg.settings}";
+        };
+        emptty = {
+          settings = {
+            TTY_NUMBER = 1;
+            SWITCH_TTY = lib.mkDefault true;
+            AUTO_SELECTION = lib.mkDefault true;
+            XORG_ARGS = toString config.services.xserver.displayManager.xserverArgs;
+            XORG_SESSIONS_PATH = "${desktops}/share/xsessions";
+            WAYLAND_SESSIONS_PATH = "${desktops}/share/wayland-sessions";
+          }
+          // lib.optionalAttrs (dmcfg.defaultSession != null) {
+            DEFAULT_SESSION = dmcfg.defaultSession;
+          }
+          // lib.optionalAttrs dmcfg.autoLogin.enable {
+            AUTOLOGIN = true;
+            DEFAULT_USER = dmcfg.autoLogin.user;
+            AUTOLOGIN_SESSION = dmcfg.sessionData.autologinSession;
+          };
+        };
+      };
+    };
+
+    systemd.services.display-manager = {
+      path = [ "/run/current-system/sw" ];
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
+        LogDirectory = "emptty";
+        CacheDirectory = "emptty";
+      };
+      restartIfChanged = false;
+    };
+  };
+}
diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index e939931f8139..1c64a95129a6 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -840,6 +840,7 @@ in
             || dmConf.sx.enable
             || dmConf.startx.enable
             || config.services.greetd.enable
+            || config.services.displayManager.emptty.enable
             || config.services.displayManager.ly.enable
             || config.services.displayManager.lemurs.enable
             || config.services.displayManager.plasma-login-manager.enable
