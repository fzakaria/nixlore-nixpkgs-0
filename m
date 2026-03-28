From: "Andreas" <andreymockba@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/telemt: init module
Date: Sat, 28 Mar 2026 01:18:04 +0000
Message-ID: <504272.patch.ea29459aebdd@nixpkgs.nixlore.dev>
In-Reply-To: <504272@nixpkgs.nixlore.dev>
References: <504272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504272/commits/ea29459aebdd1dd7dc03ca2cdf5871166285d46a
X-GitHub-Login: C0BECTb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |   1 +
 nixos/modules/services/networking/telemt.nix | 178 +++++++++++++++++++
 2 files changed, 179 insertions(+)
 create mode 100644 nixos/modules/services/networking/telemt.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df81fa95aca2..d00cb7799405 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1411,6 +1411,7 @@
   ./services/networking/tcpcrypt.nix
   ./services/networking/teamspeak3.nix
   ./services/networking/technitium-dns-server.nix
+  ./services/networking/telemt.nix
   ./services/networking/teleport.nix
   ./services/networking/tetrd.nix
   ./services/networking/tftpd.nix
diff --git a/nixos/modules/services/networking/telemt.nix b/nixos/modules/services/networking/telemt.nix
new file mode 100644
index 000000000000..e77fffd8db02
--- /dev/null
+++ b/nixos/modules/services/networking/telemt.nix
@@ -0,0 +1,178 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.telemt;
+
+  # TOML format generator for type-safe serialization of Nix attribute sets.
+  configFormat = pkgs.formats.toml { };
+
+  # Resolves the mutually exclusive 'settings' and 'configFile' options
+  # into a single path to be used by the service.
+  effectiveConfigFile =
+    if cfg.configFile != null then
+      cfg.configFile
+    else
+      configFormat.generate "telemt-config.toml" cfg.settings;
+in
+
+{
+  options = {
+    services.telemt = {
+      enable = lib.mkEnableOption "Telemt - MTProxy for Telegram on Rust + Tokio";
+
+      package = lib.mkPackageOption pkgs "telemt" { };
+
+      settings = lib.mkOption {
+        type = lib.types.submodule {
+          freeformType = configFormat.type;
+        };
+        default = { };
+        example = {
+          general = {
+            use_middle_proxy = false;
+            log_level = "normal";
+          };
+          general.modes = {
+            classic = false;
+            secure = false;
+            tls = true;
+          };
+          general.links = {
+            show = "*";
+          };
+          server = {
+            port = 443;
+            listen_addr_ipv4 = "0.0.0.0";
+            listen_addr_ipv6 = "::";
+            proxy_protocol = false;
+          };
+          server.api = {
+            enabled = true;
+            listen = "0.0.0.0:9091";
+          };
+          censorship = {
+            tls_domain = "petrovich.ru";
+            mask = true;
+          };
+          access = {
+            users = {
+              hello = "00000000000000000000000000000000";
+            };
+          };
+        };
+        description = ''
+          Telemt configuration as a Nix attribute set.
+
+          **Warning:** Secrets are stored world-readable in the Nix store.
+
+          Mutually exclusive with `services.telemt.configFile`.
+          See the [upstream documentation](https://github.com/telemt/telemt/blob/main/docs/CONFIG_PARAMS.en.md) for available parameters.
+        '';
+      };
+
+      configFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        example = "/etc/secrets/telemt/config.toml";
+        description = ''
+          Path to an existing Telemt configuration file in TOML format.
+
+          Use this for secrets management outside the Nix store.
+
+          Mutually exclusive with `services.telemt.settings`.
+          See the [upstream example](https://github.com/telemt/telemt/blob/main/config.toml).
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    assertions = [
+      {
+        assertion = (cfg.settings != { }) != (cfg.configFile != null);
+        message = ''
+          Provide configuration via exactly one of these methods:
+            - Set `services.telemt.settings` with Nix attribute set, or
+            - Set `services.telemt.configFile` with path to external TOML file.
+        '';
+      }
+    ];
+
+    systemd.services.telemt = {
+      description = "Telemt MTProxy Server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        Restart = "on-failure";
+        RestartSec = "5s";
+
+        DynamicUser = true;
+
+        LoadCredential = "config.toml:${effectiveConfigFile}";
+
+        RuntimeDirectory = "telemt";
+        RuntimeDirectoryMode = "0700";
+
+        WorkingDirectory = "/run/telemt";
+
+        # Resource limits.
+        LimitNOFILE = 1048576;
+        LimitNPROC = 512;
+        LimitCORE = 0;
+
+        ExecStart = "${lib.getExe cfg.package} /run/credentials/telemt.service/config.toml";
+
+        # Security hardening.
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+
+        AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        RestrictSUIDSGID = true;
+        RestrictRealtime = true;
+        RestrictNamespaces = true;
+        RemoveIPC = true;
+        UMask = "0077";
+
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+
+        SystemCallFilter = [
+          "@system-service"
+        ];
+
+        SystemCallArchitectures = "native";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    c0bectb
+    r4v3n6101
+  ];
+}
