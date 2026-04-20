From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lakefs: add NixOS service module
Date: Mon, 20 Apr 2026 14:51:42 +0000
Message-ID: <511760.patch.a3263a5d88fc@nixpkgs.nixlore.dev>
In-Reply-To: <511760@nixpkgs.nixlore.dev>
References: <511760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511760/commits/a3263a5d88fc2e3bdb94ace54e9d787f47f5f107
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add services.lakefs with configurable state, service settings, and generated secrets; register the module and add a release note. Keep the default secret-file examples literal so option documentation renders without interpolation.

Assisted-by: Codex (gpt-6-luna)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-servers/lakefs.nix | 297 ++++++++++++++++++
 3 files changed, 300 insertions(+)
 create mode 100644 nixos/modules/services/web-servers/lakefs.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 284de5d3e13c..4ade8169ca8b 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -48,6 +48,8 @@
 
 - [RomM](https://romm.app/), a self-hosted ROM manager and player. Available as [services.romm](#opt-services.romm.enable).
 
+- [lakeFS](https://lakefs.io/), a data version control system for object storage. Available as [services.lakefs](#opt-services.lakefs.enable).
+
 - [scx_loader](https://github.com/sched-ext/scx-loader), a system daemon and DBus-based loader for sched_ext schedulers. `scxctl` is the command-line client for interacting with the loader, allowing users to switch schedulers, modes, and arguments dynamically. Available as [services.scx-loader](#opt-services.scx-loader.enable)
 
 - [Renderdoc](https://renderdoc.org/), a graphics debugger for Vulkan, D3D11, D3D12, OpenGL, and OpenGL ES. Available as [programs.renderdoc](#opt-programs.renderdoc.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index df184e2caec5..9dc4e00c5f0d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1905,6 +1905,7 @@
   ./services/web-servers/hitch/default.nix
   ./services/web-servers/jboss/default.nix
   ./services/web-servers/keter
+  ./services/web-servers/lakefs.nix
   ./services/web-servers/lighttpd/cgit.nix
   ./services/web-servers/lighttpd/collectd.nix
   ./services/web-servers/lighttpd/default.nix
diff --git a/nixos/modules/services/web-servers/lakefs.nix b/nixos/modules/services/web-servers/lakefs.nix
new file mode 100644
index 000000000000..0f275db0335c
--- /dev/null
+++ b/nixos/modules/services/web-servers/lakefs.nix
@@ -0,0 +1,297 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    optional
+    optionalString
+    recursiveUpdate
+    types
+    ;
+
+  cfg = config.services.lakefs;
+  yaml = pkgs.formats.yaml { };
+
+  defaultUser = "lakefs";
+  authEncryptSecretKeyPath =
+    if cfg.secrets.authEncryptSecretKeyFile != null then
+      cfg.secrets.authEncryptSecretKeyFile
+    else
+      "${cfg.stateDir}/auth_encrypt_secret_key";
+  blockstoreSigningSecretKeyPath =
+    if cfg.secrets.blockstoreSigningSecretKeyFile != null then
+      cfg.secrets.blockstoreSigningSecretKeyFile
+    else
+      "${cfg.stateDir}/blockstore_signing_secret_key";
+
+  effectiveSettings = recursiveUpdate {
+    listen_address = "${cfg.host}:${toString cfg.port}";
+
+    logging = {
+      format = "text";
+      level = "INFO";
+      output = "-";
+    };
+
+    database = {
+      type = "local";
+      local.path = "${cfg.stateDir}/metadata";
+    };
+
+    blockstore = {
+      type = "local";
+      local.path = "${cfg.stateDir}/blockstore";
+    };
+
+    stats.enabled = false;
+    usage_report.enabled = false;
+  } cfg.settings;
+
+  configFile = yaml.generate "lakefs.yaml" effectiveSettings;
+
+  managedDirs =
+    let
+      collect = path: optional (path != "") path;
+    in
+    lib.unique (
+      [ cfg.stateDir ]
+      ++ collect (effectiveSettings.database.local.path or "")
+      ++ collect (effectiveSettings.blockstore.local.path or "")
+    );
+in
+{
+  meta.maintainers = with lib.maintainers; [ philocalyst ];
+
+  options.services.lakefs = {
+    enable = mkEnableOption "lakeFS server";
+
+    package = mkPackageOption pkgs "lakefs" { };
+
+    user = mkOption {
+      type = types.str;
+      default = defaultUser;
+      description = "User account under which lakeFS runs.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = defaultUser;
+      description = "Group under which lakeFS runs.";
+    };
+
+    stateDir = mkOption {
+      type = types.path;
+      default = "/var/lib/lakefs";
+      example = "/srv/lakefs";
+      description = "State directory for lakeFS local data and generated secrets.";
+    };
+
+    host = mkOption {
+      type = types.str;
+      default = "0.0.0.0";
+      example = "127.0.0.1";
+      description = "Host address for lakeFS to listen on by default.";
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 8000;
+      description = "Port for lakeFS to listen on by default.";
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for the configured lakeFS HTTP port.
+      '';
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = yaml.type;
+      };
+      default = { };
+      description = ''
+        lakeFS server configuration written to `config.yaml`. See the upstream
+        configuration reference at
+        <https://docs.lakefs.io/latest/reference/configuration/>.
+
+        By default this module configures lakeFS to use local storage under
+        {option}`services.lakefs.stateDir`. Secret values should preferably be
+        supplied through {option}`services.lakefs.environmentFile` or
+        {option}`services.lakefs.secrets` instead of being written directly
+        into this option.
+      '';
+      example = lib.literalExpression ''
+        {
+          database = {
+            type = "postgres";
+            postgres.connection_string = "postgres://lakefs@localhost/lakefs?host=/run/postgresql";
+          };
+
+          blockstore = {
+            type = "s3";
+            s3 = {
+              region = "us-east-1";
+              endpoint = "http://127.0.0.1:9000";
+              force_path_style = true;
+              discover_bucket_region = false;
+            };
+          };
+        }
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/lakefs";
+      description = ''
+        Environment file passed to the lakeFS systemd service. Useful for
+        secret configuration values that should not be stored in the Nix store,
+        such as `LAKEFS_DATABASE_POSTGRES_CONNECTION_STRING`.
+      '';
+    };
+
+    extraEnvironment = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      description = "Extra environment variables passed to the lakeFS service.";
+    };
+
+    secrets = mkOption {
+      type = types.submodule {
+        options = {
+          authEncryptSecretKeyFile = mkOption {
+            type = types.nullOr types.path;
+            default = null;
+            example = "/run/secrets/lakefs-auth-encrypt-secret-key";
+            description = ''
+              File containing the value for `auth.encrypt.secret_key`.
+
+              When left as `null`, a random key is generated on first startup at
+              `/var/lib/lakefs/auth_encrypt_secret_key` by default.
+            '';
+          };
+
+          blockstoreSigningSecretKeyFile = mkOption {
+            type = types.nullOr types.path;
+            default = null;
+            example = "/run/secrets/lakefs-blockstore-signing-secret-key";
+            description = ''
+              File containing the value for `blockstore.signing.secret_key`.
+
+              When left as `null`, a random key is generated on first startup at
+              `/var/lib/lakefs/blockstore_signing_secret_key` by default.
+            '';
+          };
+        };
+      };
+      default = { };
+      description = "Secret file configuration for required lakeFS keys.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = optional cfg.openFirewall cfg.port;
+
+    systemd.tmpfiles.rules = map (dir: "d '${dir}' 0750 ${cfg.user} ${cfg.group} - -") managedDirs;
+
+    systemd.services.lakefs = {
+      description = "lakeFS server";
+      documentation = [ "https://docs.lakefs.io/latest/" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      restartTriggers = [ configFile ] ++ optional (cfg.environmentFile != null) cfg.environmentFile;
+      environment = cfg.extraEnvironment;
+      path = [ pkgs.openssl ];
+      preStart = ''
+        umask 0077
+        ${optionalString (cfg.secrets.authEncryptSecretKeyFile == null) ''
+          if [ ! -f ${lib.escapeShellArg authEncryptSecretKeyPath} ]; then
+            openssl rand -hex 32 > ${lib.escapeShellArg authEncryptSecretKeyPath}
+          fi
+        ''}
+        ${optionalString (cfg.secrets.blockstoreSigningSecretKeyFile == null) ''
+          if [ ! -f ${lib.escapeShellArg blockstoreSigningSecretKeyPath} ]; then
+            openssl rand -hex 32 > ${lib.escapeShellArg blockstoreSigningSecretKeyPath}
+          fi
+        ''}
+      '';
+
+      serviceConfig = {
+        ExecStart = pkgs.writeShellScript "lakefs-start" ''
+          set -eu
+          if [ -z "''${LAKEFS_AUTH_ENCRYPT_SECRET_KEY:-}" ]; then
+            export LAKEFS_AUTH_ENCRYPT_SECRET_KEY="$(cat ${lib.escapeShellArg authEncryptSecretKeyPath})"
+          fi
+          if [ -z "''${LAKEFS_BLOCKSTORE_SIGNING_SECRET_KEY:-}" ]; then
+            export LAKEFS_BLOCKSTORE_SIGNING_SECRET_KEY="$(cat ${lib.escapeShellArg blockstoreSigningSecretKeyPath})"
+          fi
+          exec ${getExe cfg.package} run --config ${lib.escapeShellArg configFile}
+        '';
+        EnvironmentFile = optional (cfg.environmentFile != null) cfg.environmentFile;
+        WorkingDirectory = cfg.stateDir;
+        Restart = "on-failure";
+        User = cfg.user;
+        Group = cfg.group;
+        UMask = "0077";
+        LimitNOFILE = 65536;
+        CapabilityBoundingSet = "";
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+      }
+      // lib.optionalAttrs (cfg.stateDir == "/var/lib/lakefs") {
+        StateDirectory = "lakefs";
+      };
+    };
+
+    users.users = mkIf (cfg.user == defaultUser) {
+      lakefs = {
+        group = cfg.group;
+        home = cfg.stateDir;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == defaultUser) {
+      lakefs = { };
+    };
+  };
+}
