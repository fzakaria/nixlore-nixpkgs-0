From: "alper-han" <89567766+alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/crossmacro: add module
Date: Sun, 18 Jan 2026 03:32:08 +0000
Message-ID: <481216.patch.d5b6a136a624@nixpkgs.nixlore.dev>
In-Reply-To: <481216@nixpkgs.nixlore.dev>
References: <481216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481216/commits/d5b6a136a624df674fd3f8af33a2319c86970ab6
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/desktops/crossmacro.nix  | 119 ++++++++++++++++++
 2 files changed, 120 insertions(+)
 create mode 100644 nixos/modules/services/desktops/crossmacro.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index dc8c2560c94a..028bac16985e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -556,6 +556,7 @@
   ./services/desktops/blueman.nix
   ./services/desktops/bonsaid.nix
   ./services/desktops/cpupower-gui.nix
+  ./services/desktops/crossmacro.nix
   ./services/desktops/dleyna.nix
   ./services/desktops/espanso.nix
   ./services/desktops/flatpak.nix
diff --git a/nixos/modules/services/desktops/crossmacro.nix b/nixos/modules/services/desktops/crossmacro.nix
new file mode 100644
index 000000000000..e00a06b5bc6b
--- /dev/null
+++ b/nixos/modules/services/desktops/crossmacro.nix
@@ -0,0 +1,119 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.crossmacro;
+in
+{
+  options.services.crossmacro = {
+    enable = lib.mkEnableOption "CrossMacro, a cross-platform mouse and keyboard macro application";
+
+    package = lib.mkPackageOption pkgs "crossmacro" { };
+
+    daemonPackage = lib.mkPackageOption pkgs "crossmacro-daemon" { };
+
+    users = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "alice"
+        "bob"
+      ];
+      description = "List of users granted permission to use CrossMacro.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.users != [ ];
+        message = "CrossMacro: You must specify at least one user. Set `services.crossmacro.users`.";
+      }
+    ];
+
+    environment.systemPackages = [ cfg.package ];
+
+    hardware.uinput.enable = true;
+
+    services.udev.extraRules = ''
+      KERNEL=="uinput", GROUP="input", MODE="0660", OPTIONS+="static_node=uinput"
+      ACTION=="add|change", KERNEL=="event*", ATTRS{name}=="CrossMacro Virtual Input Device", ENV{LIBINPUT_ATTR_POINTER_ACCEL}="0"
+    '';
+
+    environment.etc."polkit-1/actions/org.crossmacro.policy".source =
+      "${cfg.daemonPackage}/share/polkit-1/actions/org.crossmacro.policy";
+
+    environment.etc."polkit-1/rules.d/50-crossmacro.rules".source =
+      "${cfg.daemonPackage}/share/polkit-1/rules.d/50-crossmacro.rules";
+
+    users.groups.crossmacro = { };
+
+    users.users =
+      lib.listToAttrs (
+        map (user: {
+          name = user;
+          value = {
+            extraGroups = [ "crossmacro" ];
+          };
+        }) cfg.users
+      )
+      // {
+        crossmacro = {
+          isSystemUser = true;
+          group = "input";
+          extraGroups = [
+            "crossmacro"
+            "uinput"
+          ];
+          description = "CrossMacro Input Daemon User";
+        };
+      };
+
+    systemd.services.crossmacro = {
+      description = "CrossMacro Input Daemon Service";
+      documentation = [ "https://github.com/alper-han/CrossMacro" ];
+
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network.target"
+        "dbus.service"
+        "polkit.service"
+      ];
+      wants = [
+        "dbus.service"
+        "polkit.service"
+      ];
+
+      path = [ pkgs.polkit ];
+
+      serviceConfig = {
+        Type = "notify";
+        User = "crossmacro";
+        Group = "input";
+        ExecStart = lib.getExe cfg.daemonPackage;
+        Restart = "always";
+        RestartSec = 5;
+        RuntimeDirectory = "crossmacro";
+        RuntimeDirectoryMode = "0755";
+        CapabilityBoundingSet = [
+          "CAP_SYS_ADMIN"
+          "CAP_SETUID"
+          "CAP_SETGID"
+          "CAP_CHOWN"
+          "CAP_DAC_READ_SEARCH"
+        ];
+        AmbientCapabilities = [
+          "CAP_SYS_ADMIN"
+          "CAP_CHOWN"
+          "CAP_DAC_READ_SEARCH"
+        ];
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ alper-han ];
+}
