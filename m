From: "Toomoch" <vallsfustearnau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/kanshi: init module
Date: Sat, 07 Mar 2026 12:18:32 +0000
Message-ID: <497540.patch.0e715993468a@nixpkgs.nixlore.dev>
In-Reply-To: <497540@nixpkgs.nixlore.dev>
References: <497540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497540/commits/0e715993468a55d6e5ac636c06e994a4e76a9354
X-GitHub-Login: macaquinyho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/programs/wayland/kanshi.nix | 46 +++++++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/kanshi.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 532ce6340f05..6473b66a3b1f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -346,6 +346,7 @@
   ./programs/wayland/gtklock.nix
   ./programs/wayland/hyprland.nix
   ./programs/wayland/hyprlock.nix
+  ./programs/wayland/kanshi.nix
   ./programs/wayland/labwc.nix
   ./programs/wayland/mangowc.nix
   ./programs/wayland/miracle-wm.nix
diff --git a/nixos/modules/programs/wayland/kanshi.nix b/nixos/modules/programs/wayland/kanshi.nix
new file mode 100644
index 000000000000..3ad20dfcb7f6
--- /dev/null
+++ b/nixos/modules/programs/wayland/kanshi.nix
@@ -0,0 +1,46 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.kanshi;
+in
+{
+  options.services.kanshi = {
+    enable = lib.mkEnableOption "kanshi, a Wayland daemon that automatically configures outputs";
+    package = lib.mkPackageOption pkgs "kanshi" { };
+    systemd.target = lib.mkOption {
+      type = lib.types.str;
+      description = ''
+        The systemd target that will automatically start the Kanshi service.
+      '';
+      default = "graphical-session.target";
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.kanshi ];
+
+    systemd.user.services.kanshi = {
+      unitConfig = {
+        Description = "Dynamic output configuration";
+        Documentation = "man:kanshi(1)";
+        ConditionEnvironment = "WAYLAND_DISPLAY";
+        PartOf = cfg.systemd.target;
+        Requires = cfg.systemd.target;
+        After = cfg.systemd.target;
+      };
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${lib.getExe cfg.package}";
+        Restart = "always";
+      };
+
+      wantedBy = [ cfg.systemd.target ];
+    };
+  };
+  meta.maintainers = [ lib.maintainers.macaquinyho ];
+}
