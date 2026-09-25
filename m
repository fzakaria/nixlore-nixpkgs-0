From: "sinavir" <sinavir@sinavir.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/grist-core: init
Date: Fri, 25 Sep 2026 07:53:33 +0000
Message-ID: <566754.patch.7f5817830171@nixpkgs.nixlore.dev>
In-Reply-To: <566754@nixpkgs.nixlore.dev>
References: <566754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566754/commits/7f5817830171efb045dc979de37a0559ce89f621
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/grist.nix     | 247 ++++++++++++++++++
 3 files changed, 250 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/grist.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b4f95457eef0..910b6c3032b1 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -58,6 +58,8 @@
 
 - [snowflake-prometheus-exporter](https://github.com/grafana/snowflake-prometheus-exporter), a Prometheus exporter for Snowflake metrics. Available as [services.prometheus.exporters.snowflake](#opt-services.prometheus.exporters.snowflake.enable).
 
+- [Grist](https://www.getgrist.com/), a powerful spreadsheet alternative. Available as [services.grist](#opt-services.grist.enable).
+
 - [Pumpkin](https://pumpkinmc.org/), a Minecraft server implementation written entirely in Rust, focused on performance and configurability. Available as [services.pumpkin](#opt-services.pumpkin.enable).
 
 - [feishin](https://github.com/jeffvli/feishin), a modern self-hosted music player. Available as [services.feishin](#opt-services.feishin.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ad91b265901..ad42c9606bc6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1731,6 +1731,7 @@
   ./services/web-apps/goupile.nix
   ./services/web-apps/grav.nix
   ./services/web-apps/greenlight.nix
+  ./services/web-apps/grist.nix
   ./services/web-apps/grocy.nix
   ./services/web-apps/guacamole-client.nix
   ./services/web-apps/guacamole-server.nix
diff --git a/nixos/modules/services/web-apps/grist.nix b/nixos/modules/services/web-apps/grist.nix
new file mode 100644
index 000000000000..fcc4e904edd0
--- /dev/null
+++ b/nixos/modules/services/web-apps/grist.nix
@@ -0,0 +1,247 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    concatMapStringsSep
+    concatStringsSep
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    optional
+    types
+    ;
+
+  cfg = config.services.grist;
+in
+{
+  options.services.grist = {
+    enable = mkEnableOption "Grist";
+
+    package = mkPackageOption pkgs "grist-core" { };
+
+    enableEnterprise = mkEnableOption "Grist enterprise code";
+
+    enableRedis = mkEnableOption "Grist redis data store";
+
+    environment = mkOption {
+      type = types.submodule {
+        freeformType = types.attrsOf (types.nullOr types.str);
+
+        options = {
+          GRIST_DATA_DIR = mkOption {
+            type = types.path;
+            default = "/var/lib/grist-core/docs";
+            description = ''
+              Directory in which to store documents.
+            '';
+          };
+
+          GRIST_INST_DIR = mkOption {
+            type = types.path;
+            default = "/var/lib/grist-core";
+            description = ''
+              Path to Grist instance configuration files, for Grist server.
+            '';
+          };
+
+          GRIST_USER_ROOT = mkOption {
+            type = types.path;
+            default = "/var/lib/grist-core";
+            description = ''
+              An extra path to look for plugins in - Grist will scan for plugins in $GRIST_USER_ROOT/plugins.
+            '';
+          };
+
+          GRIST_HOST = mkOption {
+            type = types.str;
+            default = "127.0.0.1";
+            description = ''
+              Address to listen on
+            '';
+          };
+
+          GVISOR_FLAGS = mkOption {
+            type = types.listOf types.str;
+            default = [
+              "-rootless"
+            ];
+            apply = concatStringsSep " ";
+            description = ''
+              The flags that are passed on to gVisor when creating a sandbox.
+            '';
+          };
+
+          GRIST_SANDBOX_FLAVOR = mkOption {
+            type = types.nullOr types.str;
+            default = "gvisor";
+            description = ''
+              Sandbox to use for grist documents. Only "gvisor" is supported.
+            '';
+          };
+
+          GVISOR_AVAILABLE = mkOption {
+            type = types.str;
+            default = "1";
+            readOnly = true;
+            description = ''
+              Whether gvisor is available for Grist.
+            '';
+          };
+
+          TYPEORM_DATABASE = mkOption {
+            type = types.str;
+            default = "/var/lib/grist-core/db.sqlite";
+            description = ''
+              Database filename for sqlite or database name for other db types.
+            '';
+          };
+
+          TYPEORM_TYPE = mkOption {
+            type = types.enum [
+              "sqlite"
+              "postgres"
+            ];
+            default = "sqlite";
+            description = ''
+              Which database type to use for storage.
+            '';
+          };
+          GRIST_BOOT_KEY = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            description = ''
+              Grist password for first time configuration of your instance. You must remove it when your instance is configured.
+
+              If null, this will be unset.
+            '';
+          };
+          GRIST_DEFAULT_EMAIL = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            description = ''
+              The user who logs in with the email defined by
+              GRIST_DEFAULT_EMAIL is the administrator of this Grist
+              installation. When Grist runs for the first time, it will create
+              an account set to the value of GRIST_DEFAULT_EMAIL.
+
+              If null, this will be unset.
+            '';
+          };
+        };
+      };
+      default = { };
+      example = {
+        GRIST_DEFAULT_EMAIL = "example@example.com";
+      };
+      description = ''
+        Environment variables used for Grist.
+
+        See [](https://github.com/gristlabs/grist-core/#environment-variables)
+        for available environment variables.
+      '';
+    };
+
+    environmentFiles = mkOption {
+      type = types.listOf types.path;
+      default = [ ];
+      description = ''
+        Environment files for secrets.
+
+        You must at least set GRIST_SESSION_KEY there.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.environment.GRIST_SANDBOX_FLAVOR == "gvisor";
+        message = "The current Grist module only supports gVisor sandboxing";
+      }
+    ];
+
+    warnings =
+      optional (cfg.environment.GRIST_BOOT_KEY != null)
+        "GRIST_BOOT_KEY is world-readable in the Nix Store, you should remove it when your instance is configured or set it in the environment file as a secret.";
+
+    services.grist = {
+      package = mkDefault (pkgs.grist-core.override { enterpriseEdition = cfg.enableEnterprise; });
+      environment = {
+        REDIS_URL = mkIf cfg.enableRedis "redis://localhost:${builtins.toString config.services.redis.servers.grist.port}";
+        NODE_PATH = concatMapStringsSep ":" (v: "${cfg.package}/grist-core/${v}") [
+          "_build"
+          "_build/ext"
+          "_build/stubs"
+          "ext/node_modules"
+        ];
+      };
+    };
+
+    systemd.services.grist-core = {
+      description = "Grist Core";
+
+      after = [
+        "network.target"
+      ]
+      ++ optional (cfg.environment.TYPEORM_TYPE == "postgres") "postgresql.service";
+
+      wants = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      path = [
+        pkgs.nodejs
+        cfg.package.pythonEnv
+        pkgs.gvisor
+        pkgs.procps
+        pkgs.glibc.bin
+      ];
+
+      inherit (cfg) environment;
+
+      serviceConfig = {
+        ExecStart = "${pkgs.nodejs}/bin/node ${cfg.package}/grist-core/_build/stubs/app/server/server.js";
+
+        DynamicUser = true;
+        Restart = "always";
+
+        StateDirectory = "grist-core";
+        WorkingDirectory = "/var/lib/grist-core";
+
+        Delegate = "yes";
+
+        ProtectHome = true;
+        ProtectSystem = "strict";
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        LockPersonality = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        NoNewPrivileges = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        PrivateMounts = true;
+
+        EnvironmentFile = cfg.environmentFiles;
+      };
+    };
+    services.redis.servers = mkIf cfg.enableRedis {
+      "grist" = {
+        enable = true;
+        port = 6380;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ sinavir ];
+}
