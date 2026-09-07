From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joaosreis@outlook.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/busybar-manager: init module
Date: Mon, 07 Sep 2026 13:59:23 +0000
Message-ID: <560897.patch.d11856aaf6a1@nixpkgs.nixlore.dev>
In-Reply-To: <560897@nixpkgs.nixlore.dev>
References: <560897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560897/commits/d11856aaf6a1565b0fbca1cd3d0ad4906a945a27
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/web-apps/busybar-manager.nix     | 38 +++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/busybar-manager.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 6ac0a1b5d255..948847c8f2f0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1670,6 +1670,7 @@
   ./services/web-apps/bookorbit.nix
   ./services/web-apps/bookstack.nix
   ./services/web-apps/bulwark.nix
+  ./services/web-apps/busybar-manager.nix
   ./services/web-apps/c2fmzq-server.nix
   ./services/web-apps/calibre-web.nix
   ./services/web-apps/castopod.nix
diff --git a/nixos/modules/services/web-apps/busybar-manager.nix b/nixos/modules/services/web-apps/busybar-manager.nix
new file mode 100644
index 000000000000..c4b771639b48
--- /dev/null
+++ b/nixos/modules/services/web-apps/busybar-manager.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+with lib;
+let
+  # Shorter name to access final settings a
+  # user of hello.nix module HAS ACTUALLY SET.
+  # cfg is a typical convention.
+  cfg = config.services.busybar-manager;
+in
+{
+  # Declare what settings a user of this "busybar-manager.nix" module CAN SET.
+  options.services.busybar-manager = {
+    enable = mkEnableOption "busybar-manager service";
+  };
+
+  # Define what other settings, services and resources should be active IF
+  # a user of this "busybar-manager.nix" module ENABLED this module
+  # by setting "services.busybar-manager.enable = true;".
+  config = mkIf cfg.enable {
+    systemd.services.busybar-manager = {
+      wantedBy = [ "multi-user.target" ];
+      environment = {
+        BUSYBAR_MANAGER_ROOT = "/var/lib/busybar-manager";
+        BUSYBAR_MANAGER_CONFIG = "/var/lib/busybar-manager/config.json";
+        BUSYBAR_MANAGER_APPS_DIR = "/var/lib/busybar-manager/apps";
+      };
+      serviceConfig = {
+        StateDirectory = "busybar-manager";
+        WorkingDirectory = "/var/lib/busybar-manager";
+        ExecStart = "${pkgs.busybar-manager}/bin/busybar-manager";
+      };
+    };
+  };
+}
