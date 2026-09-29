From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nekobox: add module
Date: Tue, 29 Sep 2026 14:17:19 +0000
Message-ID: <568280.patch.45b3f7146202@nixpkgs.nixlore.dev>
In-Reply-To: <568280@nixpkgs.nixlore.dev>
References: <568280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568280/commits/45b3f71462023aa99f21900d51e017fc2a617589
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/nekobox.nix | 85 ++++++++++++++++++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 nixos/modules/programs/nekobox.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 141722e2e2d7..6beea7ed3fb0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -283,6 +283,7 @@
   ./programs/nano.nix
   ./programs/nautilus-open-any-terminal.nix
   ./programs/nbd.nix
+  ./programs/nekobox.nix
   ./programs/neovim.nix
   ./programs/nethoscope.nix
   ./programs/nexttrace.nix
diff --git a/nixos/modules/programs/nekobox.nix b/nixos/modules/programs/nekobox.nix
new file mode 100644
index 000000000000..560f72975d1d
--- /dev/null
+++ b/nixos/modules/programs/nekobox.nix
@@ -0,0 +1,85 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.nekobox;
+in
+{
+  options.programs.nekobox = {
+    enable = lib.mkEnableOption "NekoBox proxy client";
+
+    package = lib.mkPackageOption pkgs "nekobox" { };
+
+    tunMode = {
+      enable = lib.mkEnableOption "TUN mode support for NekoBox";
+
+      setuid = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = ''
+          Whether to set the SUID bit on the nekobox-core wrapper instead of capabilities.
+          Useful if capability elevation fails on custom kernels.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    # Elevated wrappers for TUN interface creation and routing manipulation
+    security.wrappers = lib.mkIf cfg.tunMode.enable {
+      nekobox-core = {
+        source = "${cfg.package.core or cfg.package}/bin/nekobox_core";
+        owner = "root";
+        group = "root";
+        setuid = cfg.tunMode.setuid;
+        capabilities = lib.mkIf (
+          !cfg.tunMode.setuid
+        ) "cap_net_admin,cap_net_raw,cap_net_bind_service,cap_sys_ptrace,cap_dac_read_search+ep";
+      };
+
+      nekobox_core = {
+        source = "${cfg.package.core or cfg.package}/bin/nekobox_core";
+        owner = "root";
+        group = "root";
+        setuid = cfg.tunMode.setuid;
+        capabilities = lib.mkIf (
+          !cfg.tunMode.setuid
+        ) "cap_net_admin,cap_net_raw,cap_net_bind_service,cap_sys_ptrace,cap_dac_read_search+ep";
+      };
+    };
+
+    # Avoid multiple authentication prompts when interacting with systemd-resolved
+    security.polkit.extraConfig =
+      lib.mkIf (cfg.tunMode.enable && !cfg.tunMode.setuid && config.services.resolved.enable)
+        ''
+          polkit.addRule(function(action, subject) {
+            var allowedActionIds = [
+              "org.freedesktop.resolve1.set-domains",
+              "org.freedesktop.resolve1.set-default-route",
+              "org.freedesktop.resolve1.set-dns-servers"
+            ];
+
+            if (allowedActionIds.indexOf(action.id) !== -1) {
+              try {
+                var parentPid = polkit.spawn(["${lib.getExe' pkgs.procps "ps"}", "-o", "ppid=", subject.pid]).trim();
+                var parentCap = polkit.spawn(["${lib.getExe' pkgs.libcap "getpcaps"}", parentPid]).trim();
+                if (parentCap.includes("cap_net_admin") && parentCap.includes("cap_net_raw")) {
+                  return polkit.Result.YES;
+                }
+              } catch (e) {
+                return polkit.Result.NOT_HANDLED;
+              }
+            }
+            return polkit.Result.NOT_HANDLED;
+          });
+        '';
+  };
+
+  meta.maintainers = with lib.maintainers; [ aliheidary1381 ];
+}
