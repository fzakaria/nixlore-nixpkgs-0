From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ironbar: add module
Date: Sun, 25 Oct 2026 16:45:21 +0000
Message-ID: <578887.patch.aac46f29fb21@nixpkgs.nixlore.dev>
In-Reply-To: <578887@nixpkgs.nixlore.dev>
References: <578887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578887/commits/aac46f29fb21f25c4ce913293891df46a73c6dc7
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |  1 +
 nixos/modules/programs/wayland/ironbar.nix | 35 ++++++++++++++++++++++
 2 files changed, 36 insertions(+)
 create mode 100644 nixos/modules/programs/wayland/ironbar.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b1210c44ce34..a3d700f9eb1f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -370,6 +370,7 @@
   ./programs/wayland/gtklock.nix
   ./programs/wayland/hyprland.nix
   ./programs/wayland/hyprlock.nix
+  ./programs/wayland/ironbar.nix
   ./programs/wayland/kanshi.nix
   ./programs/wayland/labwc.nix
   ./programs/wayland/mango.nix
diff --git a/nixos/modules/programs/wayland/ironbar.nix b/nixos/modules/programs/wayland/ironbar.nix
new file mode 100644
index 000000000000..a0e01b51af27
--- /dev/null
+++ b/nixos/modules/programs/wayland/ironbar.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  cfg = config.programs.ironbar;
+in
+{
+  options.programs.ironbar = {
+    enable = lib.mkEnableOption "ironbar, a customizable gtk-layer-shell wlroots/sway bar written in Rust";
+
+    package = lib.mkPackageOption pkgs "ironbar" { };
+
+    systemd.target = lib.mkOption {
+      type = lib.types.str;
+      description = ''
+        The systemd target that will automatically start the Ironbar service.
+      '';
+      default = "graphical-session.target";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd = {
+      packages = [ cfg.package ];
+      user.services.ironbar.wantedBy = [ cfg.systemd.target ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ lonerOrz ];
+}
