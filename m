From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/geph: init module
Date: Fri, 20 Mar 2026 02:52:37 +0000
Message-ID: <501505.patch.ae4384c28b2c@nixpkgs.nixlore.dev>
In-Reply-To: <501505@nixpkgs.nixlore.dev>
References: <501505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501505/commits/ae4384c28b2cd2b37f71552aa9667904537b2ee5
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/networking/geph.nix | 101 +++++++++++++++++++++
 2 files changed, 102 insertions(+)
 create mode 100644 nixos/modules/services/networking/geph.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9201540632cb..1bf86f62d947 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1202,6 +1202,7 @@
   ./services/networking/frr.nix
   ./services/networking/g3proxy.nix
   ./services/networking/gdomap.nix
+  ./services/networking/geph.nix
   ./services/networking/ghostunnel.nix
   ./services/networking/git-daemon.nix
   ./services/networking/globalprotect-vpn.nix
diff --git a/nixos/modules/services/networking/geph.nix b/nixos/modules/services/networking/geph.nix
new file mode 100644
index 000000000000..731b1e1f2c4d
--- /dev/null
+++ b/nixos/modules/services/networking/geph.nix
@@ -0,0 +1,101 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.geph;
+in
+{
+  options.services.geph = {
+    enable = lib.mkEnableOption "geph client daemon";
+
+    package = lib.mkPackageOption pkgs "geph" { };
+
+    configFile = lib.mkOption {
+      type = lib.types.pathWith {
+        inStore = false;
+        absolute = true;
+      };
+      description = ''
+        Path to the geph config file.
+
+        This file contain sensitive credentials, so it must not live in the Nix store.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    boot.kernelModules = [ "tun" ];
+    networking.firewall.checkReversePath = "loose";
+
+    systemd.services.geph = {
+      description = "geph client daemon";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      startLimitBurst = 5;
+      startLimitIntervalSec = 20;
+      serviceConfig = {
+        DynamicUser = true;
+        LoadCredential = "geph-config:${cfg.configFile}";
+        ExecStart = "${lib.getExe cfg.package} --config %d/geph-config";
+
+        Restart = "on-failure";
+        RestartSec = 2;
+        LimitNOFILE = 65535;
+
+        StateDirectory = "geph";
+        StateDirectoryMode = "0700";
+        WorkingDirectory = "/var/lib/geph";
+
+        AmbientCapabilities = [
+          "CAP_NET_ADMIN"
+          "CAP_NET_BIND_SERVICE"
+        ];
+        CapabilityBoundingSet = [
+          "CAP_NET_ADMIN"
+          "CAP_NET_BIND_SERVICE"
+        ];
+        DeviceAllow = "/dev/net/tun rw";
+        DevicePolicy = "closed";
+        PrivateUsers = false;
+        PrivateDevices = false;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = "@system-service";
+        UMask = "0077";
+      };
+    };
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      MCSeekeri
+    ];
+  };
+}
