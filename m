From: "Nikita Tikhonov" <nekit@nekit.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] happd: add service module
Date: Fri, 22 May 2026 15:08:04 +0000
Message-ID: <523059.patch.026591339d6c@nixpkgs.nixlore.dev>
In-Reply-To: <523059@nixpkgs.nixlore.dev>
References: <523059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523059/commits/026591339d6c95cb331bdd523e04901457611716
X-GitHub-Login: nekitdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/happd.nix | 38 +++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 nixos/modules/services/networking/happd.nix

diff --git a/nixos/modules/services/networking/happd.nix b/nixos/modules/services/networking/happd.nix
new file mode 100644
index 000000000000..b099954872b6
--- /dev/null
+++ b/nixos/modules/services/networking/happd.nix
@@ -0,0 +1,38 @@
+{
+  config,
+  lib,
+  pkgs,
+}:
+let
+  cfg = config.services.happd;
+in
+{
+  options.services.happd = {
+    enable = lib.mkEnableOption "happd, Happ Process Control Daemon";
+    package = lib.mkPackageOption pkgs "happ" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.happd = {
+      description = "Happ Control Process Daemon";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "simple";
+        User = "root";
+        Group = "root";
+        ExecStart = "${cfg.package}/bin/happd";
+        Restart = "on-failure";
+        RestartSec = 5;
+        NoNewPrivileges = false;
+        TimeoutStopSec = 10;
+        KillMode = "mixed";
+        KillSignal = "SIGTERM";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ nekitdev ];
+}
