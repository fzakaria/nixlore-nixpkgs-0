From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/temporal-ui: init module
Date: Sat, 04 Jul 2026 10:29:16 +0000
Message-ID: <538339.patch.385f5195a9ac@nixpkgs.nixlore.dev>
In-Reply-To: <538339@nixpkgs.nixlore.dev>
References: <538339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538339/commits/385f5195a9aca861e56d1a816d15425a42fe4493
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/cluster/temporal-ui/default.nix  | 132 ++++++++++++++++++
 2 files changed, 133 insertions(+)
 create mode 100644 nixos/modules/services/cluster/temporal-ui/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5c360229753f..cfbb9de9ff69 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -500,6 +500,7 @@
   ./services/cluster/patroni/default.nix
   ./services/cluster/rancher/default.nix
   ./services/cluster/spark/default.nix
+  ./services/cluster/temporal-ui/default.nix
   ./services/cluster/temporal/default.nix
   ./services/computing/boinc/client.nix
   ./services/computing/foldingathome/client.nix
diff --git a/nixos/modules/services/cluster/temporal-ui/default.nix b/nixos/modules/services/cluster/temporal-ui/default.nix
new file mode 100644
index 000000000000..54c4c497d261
--- /dev/null
+++ b/nixos/modules/services/cluster/temporal-ui/default.nix
@@ -0,0 +1,132 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.temporal-ui;
+
+  settingsFormat = pkgs.formats.yaml { };
+
+  usingDefaultUserAndGroup = cfg.user == "temporal-ui" && cfg.group == "temporal-ui";
+in
+{
+  meta.maintainers = [ lib.maintainers.jpds ];
+
+  options.services.temporal-ui = {
+    enable = lib.mkEnableOption "Temporal Web UI";
+
+    package = lib.mkPackageOption pkgs "temporal-ui-server" { };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+      };
+
+      default = { };
+
+      example = {
+        temporalGrpcAddress = "127.0.0.1:7233";
+        port = 8080;
+      };
+
+      description = ''
+        Temporal Web UI server configuration. `temporalGrpcAddress` must be
+        set to the address of the Temporal frontend service, see
+        [](#opt-services.temporal.settings).
+
+        See <https://github.com/temporalio/ui-server/blob/main/config/base.yaml>
+        for the full set of available options.
+      '';
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "temporal-ui";
+      description = ''
+        The user Temporal Web UI runs as. Should be left at default unless
+        you have very specific needs.
+      '';
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "temporal-ui";
+      description = ''
+        The group Temporal Web UI runs as. Should be left at default unless
+        you have very specific needs.
+      '';
+    };
+
+    restartIfChanged = lib.mkOption {
+      type = lib.types.bool;
+      description = ''
+        Automatically restart the service on config change.
+        This can be set to false to defer restarts on a server or cluster.
+        Please consider the security implications of inadvertently running an older version,
+        and the possibility of unexpected behavior caused by inconsistent versions across a cluster when disabling this option.
+      '';
+      default = true;
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.settings ? temporalGrpcAddress && cfg.settings.temporalGrpcAddress != "";
+        message = "services.temporal-ui.settings.temporalGrpcAddress must be set to the Temporal frontend gRPC address.";
+      }
+    ];
+
+    environment.etc."temporal-ui/config/base.yaml".source =
+      settingsFormat.generate "temporal-ui-base.yaml" cfg.settings;
+
+    systemd.services.temporal-ui-server = {
+      description = "Temporal Web UI server";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      inherit (cfg) restartIfChanged;
+      restartTriggers = [ config.environment.etc."temporal-ui/config/base.yaml".source ];
+      serviceConfig = {
+        ExecStart = ''
+          ${lib.getExe cfg.package} --root /etc/temporal-ui start
+        '';
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "on-failure";
+        DynamicUser = usingDefaultUserAndGroup;
+        CapabilityBoundingSet = [ "" ];
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectControlGroups = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_NETLINK"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service @resources"
+          "~@privileged"
+        ];
+      };
+    };
+  };
+}
