From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fail2ban-ui: Add nixos module
Date: Fri, 27 Mar 2026 17:14:30 +0000
Message-ID: <504161.patch.5ea149cb40c7@nixpkgs.nixlore.dev>
In-Reply-To: <504161@nixpkgs.nixlore.dev>
References: <504161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504161/commits/5ea149cb40c7e7ad42b83438f94b563d1721b9a6
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/security/fail2ban-ui.nix | 133 ++++++++++++++++++
 2 files changed, 134 insertions(+)
 create mode 100644 nixos/modules/services/security/fail2ban-ui.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index bf8283bd0b02..b93d6eea744a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1533,6 +1533,7 @@
   ./services/security/endlessh-go.nix
   ./services/security/endlessh.nix
   ./services/security/esdm.nix
+  ./services/security/fail2ban-ui.nix
   ./services/security/fail2ban.nix
   ./services/security/fprintd.nix
   ./services/security/haveged.nix
diff --git a/nixos/modules/services/security/fail2ban-ui.nix b/nixos/modules/services/security/fail2ban-ui.nix
new file mode 100644
index 000000000000..1a15e64adfa0
--- /dev/null
+++ b/nixos/modules/services/security/fail2ban-ui.nix
@@ -0,0 +1,133 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.fail2ban-ui;
+in
+{
+  options.services.fail2ban-ui = {
+    enable = lib.mkEnableOption "fail2ban-ui";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.fail2ban-ui;
+      defaultText = lib.literalExpression "pkgs.fail2ban-ui";
+      description = ''
+        The package that runs fail2ban-ui.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      default = false;
+      type = lib.types.bool;
+      description = ''
+        Open ports in the firewall for the fail2ban-ui web interface.
+      '';
+    };
+
+    host = lib.mkOption {
+      default = "0.0.0.0";
+      type = lib.types.str;
+      description = ''
+        Host address to bind the fail2ban-ui web interface to
+      '';
+    };
+
+    port = lib.mkOption {
+      default = 3000;
+      type = lib.types.port;
+      description = ''
+        Port to bind the fail2ban-ui web interface to
+      '';
+    };
+
+    user = lib.mkOption {
+      default = "fail2ban-ui";
+      type = lib.types.str;
+    };
+
+    group = lib.mkOption {
+      default = "fail2ban-ui";
+      type = lib.types.str;
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.fail2ban-ui = {
+      description = "fail2ban-ui";
+      after = [
+        "network.target"
+        "fail2ban.service"
+      ];
+      wantedBy = [ "multi-user.target" ];
+      partOf = lib.optional config.networking.firewall.enable "firewall.service";
+
+      environment = {
+        HOME = "/var/lib/fail2ban-ui";
+        PORT = toString cfg.port;
+        BIND_ADDRESS = cfg.host;
+        UPDATE_CHECK = toString false;
+      };
+
+      unitConfig = {
+        StartLimitIntervalSec = 5;
+        StartLimitBurst = 10;
+      };
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+
+        DynamicUser = "yes";
+
+        ExecStart = "${lib.getExe cfg.package}";
+
+        Restart = "always";
+        RestartSec = 10;
+
+        RuntimeDirectory = "fail2ban-ui";
+        RuntimeDirectoryMode = "0700";
+        RuntimeDirectoryPreserve = true;
+        ReadWritePaths = [ "/var/lib/fail2ban-ui" ];
+        WorkingDirectory = "/var/lib/fail2ban-ui";
+        StateDirectory = "fail2ban-ui";
+        StateDirectoryMode = "0750";
+
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        SystemCallFilter = [
+          "@system-service"
+        ];
+        SystemCallArchitectures = "native";
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_NETLINK"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+  };
+}
