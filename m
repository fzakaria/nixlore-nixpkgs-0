From: "GustavoWidman (laptop-mac)" <admin@r3dlust.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/ctrld: init module
Date: Tue, 05 Aug 2025 15:48:29 +0000
Message-ID: <431210.patch.397bd279c251@nixpkgs.nixlore.dev>
In-Reply-To: <431210@nixpkgs.nixlore.dev>
References: <431210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431210/commits/397bd279c251cbb0dacdc8270f75575f320e989a
X-GitHub-Login: GustavoWidman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |   1 +
 nixos/modules/services/networking/ctrld.nix | 139 ++++++++++++++++++++
 2 files changed, 140 insertions(+)
 create mode 100644 nixos/modules/services/networking/ctrld.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 38881059011b..4a8f2c0b5a42 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1112,6 +1112,7 @@
   ./services/networking/crab-hole.nix
   ./services/networking/create_ap.nix
   ./services/networking/croc.nix
+  ./services/networking/ctrld.nix
   ./services/networking/dae.nix
   ./services/networking/dante.nix
   ./services/networking/ddclient.nix
diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
new file mode 100644
index 000000000000..74ac9d014d47
--- /dev/null
+++ b/nixos/modules/services/networking/ctrld.nix
@@ -0,0 +1,139 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.ctrld;
+  toml = pkgs.formats.toml { };
+  configFile =
+    if lib.isString cfg.settings then
+      cfg.settings
+    else if lib.isPath cfg.settings then
+      builtins.toString cfg.settings
+    else
+      toml.generate "ctrld.toml" cfg.settings;
+in
+{
+  options.services.ctrld = {
+    enable = lib.mkEnableOption "Enable ctrld DNS proxy";
+    package = lib.mkPackageOption pkgs "ctrld" { };
+
+    # https://github.com/Control-D-Inc/ctrld/blob/main/README.md#default-config
+    settings = lib.mkOption {
+      type =
+        with lib.types;
+        lib.types.oneOf [
+          path
+          str
+          toml.type
+        ];
+
+      default = {
+        listener."listener.0" = {
+          ip = "";
+          port = 0;
+          restricted = false;
+        };
+
+        network."network.0" = {
+          cidrs = [ "0.0.0.0/0" ];
+          name = "Network 0";
+        };
+
+        service = {
+          log_level = "info";
+          log_path = "";
+        };
+
+        upstream = {
+          "upstream.0" = {
+            bootstrap_ip = "76.76.2.11";
+            endpoint = "https://freedns.controld.com/p1";
+            name = "Control D - Anti-Malware";
+            timeout = 5000;
+            type = "doh";
+          };
+
+          "upstream.1" = {
+            bootstrap_ip = "76.76.2.11";
+            endpoint = "p2.freedns.controld.com";
+            name = "Control D - No Ads";
+            timeout = 3000;
+            type = "doq";
+          };
+        };
+      };
+
+      description = ''
+        Configuration for ctrld. Accepts path to a TOML file, see
+        <https://github.com/Control-D-Inc/ctrld/blob/main/docs/config.md>
+      '';
+    };
+
+    setNameservers = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        If true, sets the nameservers of this machine to 127.0.0.1 (our local ctrld instance)
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.nameservers = lib.mkIf cfg.setNameservers [ "127.0.0.1" ];
+
+    systemd.services.ctrld = {
+      description = "Control-D DNS Proxy";
+      after = [
+        "network.target"
+      ];
+      before = [ "nss-lookup.target" ];
+      wantedBy = [ "multi-user.target" ];
+      restartTriggers = [ cfg.package ];
+
+      serviceConfig = {
+        Type = "exec";
+        Restart = "always";
+        RestartSec = 5;
+
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ReadWritePaths = [ "/var/run" ];
+
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged @resources"
+        ];
+
+        MemoryDenyWriteExecute = true;
+        ProtectControlGroups = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectClock = true;
+
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        PrivateDevices = true;
+        LockPersonality = true;
+
+        NoNewPrivileges = true;
+        RestrictSUIDSGID = true;
+
+        ExecStart = "${pkgs.lib.getExe cfg.package} run --config=${configFile}";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ GustavoWidman ];
+}
