From: "kemal" <97kemalozturk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/framework-control: init module
Date: Sun, 15 Mar 2026 04:29:16 +0000
Message-ID: <499988.patch.0b8f171fe416@nixpkgs.nixlore.dev>
In-Reply-To: <499988@nixpkgs.nixlore.dev>
References: <499988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499988/commits/0b8f171fe416ccb9e0e0224b96b7a05b72688bf3
X-GitHub-Login: ozturkkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/hardware/framework-control.nix   | 48 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 nixos/modules/services/hardware/framework-control.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index fb2e7e186093..bbbc031fef3c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -665,6 +665,7 @@
   ./services/hardware/dell-bios-fan-control.nix
   ./services/hardware/display.nix
   ./services/hardware/fancontrol.nix
+  ./services/hardware/framework-control.nix
   ./services/hardware/freefall.nix
   ./services/hardware/fwupd.nix
   ./services/hardware/g810-led.nix
diff --git a/nixos/modules/services/hardware/framework-control.nix b/nixos/modules/services/hardware/framework-control.nix
new file mode 100644
index 000000000000..13a30d8ad565
--- /dev/null
+++ b/nixos/modules/services/hardware/framework-control.nix
@@ -0,0 +1,48 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.framework-control;
+in
+{
+  meta.maintainers = [ lib.maintainers.ozturkkl ];
+
+  options.services.framework-control = {
+    enable = lib.mkEnableOption "Framework Control device hardware service";
+    package = lib.mkPackageOption pkgs "framework-control" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.framework-control = {
+      description = "Framework Control Service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      # framework-control shells out to framework_tool at runtime for hardware access
+      path = [ pkgs.framework-tool ];
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = lib.getExe cfg.package;
+        Restart = "on-failure";
+        RestartSec = "5s";
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        LockPersonality = true;
+        RestrictRealtime = true;
+        RestrictNamespaces = true;
+        SystemCallArchitectures = "native";
+      };
+    };
+  };
+}
