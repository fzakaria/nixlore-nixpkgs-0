From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos/twenty: init module
Date: Mon, 30 Nov 2026 20:10:42 +0000
Message-ID: <595770.patch.7c079eda4bde@nixpkgs.nixlore.dev>
In-Reply-To: <595770@nixpkgs.nixlore.dev>
References: <595770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595770/commits/7c079eda4bde9804d17952a4c659b0e6704bbce6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b458d22ff63f4fe4217124a0e859d2608ff68130)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/twenty.nix    | 236 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/twenty.nix               |  33 +++
 pkgs/by-name/tw/twenty/package.nix            |  11 +-
 6 files changed, 281 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/twenty.nix
 create mode 100644 nixos/tests/web-apps/twenty.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 38d756c20f7d..cb915304c0fa 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -103,6 +103,8 @@
 
 - [udp514-journal](https://github.com/eworm-de/udp514-journal), a service to forward remote syslog messages to systemd-journal. Available as [services.udp514-journal](#opt-services.udp514-journal.enable).
 
+- [Twenty](https://twenty.com), the open alternative to Salesforce, designed for AI. Available as [services.twenty](#opt-services.twenty.enable).
+
 - [RomM](https://romm.app/), a self-hosted ROM manager and player. Available as [services.romm](#opt-services.romm.enable).
 
 - [scx_loader](https://github.com/sched-ext/scx-loader), a system daemon and DBus-based loader for sched_ext schedulers. `scxctl` is the command-line client for interacting with the loader, allowing users to switch schedulers, modes, and arguments dynamically. Available as [services.scx-loader](#opt-services.scx-loader.enable)
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b87750c762d9..59d767d3cd0e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1899,6 +1899,7 @@
   ./services/web-apps/trilium.nix
   ./services/web-apps/tt-rss.nix
   ./services/web-apps/tuliprox.nix
+  ./services/web-apps/twenty.nix
   ./services/web-apps/umami.nix
   ./services/web-apps/vikunja.nix
   ./services/web-apps/wakapi.nix
diff --git a/nixos/modules/services/web-apps/twenty.nix b/nixos/modules/services/web-apps/twenty.nix
new file mode 100644
index 000000000000..4c3f4a0d1a0c
--- /dev/null
+++ b/nixos/modules/services/web-apps/twenty.nix
@@ -0,0 +1,236 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.twenty;
+  inherit (lib)
+    types
+    mkIf
+    mkOption
+    mkEnableOption
+    ;
+  localDbName = "twenty";
+in
+{
+  options.services.twenty = {
+    enable = mkEnableOption "Twenty";
+    package = lib.mkPackageOption pkgs "twenty" { };
+
+    port = mkOption {
+      type = types.port;
+      default = 3000;
+      description = "The port that Twenty will listen on.";
+    };
+
+    serverUrl = mkOption {
+      type = types.str;
+      example = "http://localhost:3000";
+      description = "Base URL for the server.";
+    };
+
+    openFirewall = lib.mkEnableOption "open the Twenty TCP port in the firewall";
+
+    storage.local.enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to enable local storage.
+
+        If you disable this, you will need to manually configure some other type of storage,
+        such as [S3 Storage](https://docs.twenty.com/developers/self-host/capabilities/setup#s3-storage).
+      '';
+    };
+
+    encryptionKeyFile = mkOption {
+      type = lib.types.externalPath;
+      description = ''
+        Primary key used to encrypt secrets at rest.
+
+        Generate by running `openssl rand -base64 32`.
+
+        <https://docs.twenty.com/developers/self-host/capabilities/setup#encryption-keys>
+      '';
+    };
+
+    environmentVariables = mkOption {
+      type = types.attrsOf types.str;
+      description = ''
+        Additional environment variables to provide to Twenty. See [Twenty setup].
+
+        If you are providing secrets please consider the options under {option}`services.twenty.secretsFile`.
+
+        [Twenty setup]: https://docs.twenty.com/developers/self-host/capabilities/setup
+      '';
+      default = { };
+    };
+
+    secretsFile = mkOption {
+      type = types.nullOr types.externalPath;
+      default = null;
+      example = "/run/secrets/twenty";
+      description = ''
+        Path of a file with extra environment variables to be loaded from disk.
+        This file is not added to the nix store, so it can be used to pass secrets
+        to Twenty. Refer to the [documentation][Twenty setup]
+        for options.
+
+        To set a database password set this to a file containing a [PostgreSQL connection uri]:
+        ```
+        PG_DATABASE_URL=postgres://...
+        ```
+
+        To configure redis, include a [Redis Connection URL].
+        Note that it must be compatible with both `node-redis` and `ioredis`!
+        See <https://github.com/twentyhq/twenty/issues/28660> for more detail.
+        ```
+        REDIS_URL=redis://...
+        ```
+
+        [Twenty setup]: https://docs.twenty.com/developers/self-host/capabilities/setup
+        [PostgreSQL connection uri]: https://www.postgresql.org/docs/current/libpq-connect.html#LIBPQ-CONNSTRING-URIS
+        [Redis Connection URL]: https://redis.io/docs/latest/develop/clients/connection-urls/
+      '';
+
+    };
+
+    database.createLocally = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to enable and set up PostgreSQL locally.
+
+        If instead you want to connect to a remote database,
+        set `PG_DATABASE_URL` in {option}`services.twenty.secretsFile`.
+      '';
+    };
+
+    redis = {
+      createLocally = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to enable and set up a Redis database locally.
+
+          If instead you want to connect to a remote redis,
+          set `REDIS_URL` in {option}`services.twenty.secretsFile`.
+        '';
+      };
+      port = mkOption {
+        type = types.port;
+        default = 18243;
+        description = ''
+          Port for Redis to listen on.
+
+          Ideally we would disable TCP entirely and connect to Redis over a Unix socket,
+          but Twenty doesn't support connecting to Redis over a socket:
+          <https://github.com/twentyhq/twenty/issues/28660>
+
+          If Twenty gains support for connecting via a Unix socket,
+          this option will be removed!
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable (
+    let
+      sharedEnv = {
+        NODE_PORT = toString cfg.port;
+        SERVER_URL = cfg.serverUrl;
+        PG_DATABASE_URL = mkIf cfg.database.createLocally "postgresql:///${localDbName}?host=/run/postgresql&user=twenty";
+        REDIS_URL = mkIf cfg.redis.createLocally "redis://127.0.0.1:${toString cfg.redis.port}?db=0";
+
+        STORAGE_TYPE = mkIf cfg.storage.local.enable "local";
+        STORAGE_LOCAL_PATH = mkIf cfg.storage.local.enable "%S/twenty/storage";
+      }
+      // cfg.environmentVariables;
+    in
+    {
+      services.postgresql = lib.mkIf cfg.database.createLocally {
+        enable = true;
+        ensureDatabases = [ localDbName ];
+        ensureUsers = [
+          {
+            name = "twenty";
+            ensureDBOwnership = true;
+          }
+        ];
+
+        # Allow both `twenty-server` and `twenty-worker` to log in as the `twenty` role/user.
+        identMap = ''
+          twenty-map twenty-server twenty
+          twenty-map twenty-worker twenty
+        '';
+        authentication = ''
+          local ${localDbName} twenty peer map=twenty-map
+        '';
+      };
+
+      services.redis.servers.twenty = {
+        enable = cfg.redis.createLocally;
+        port = cfg.redis.port;
+      };
+
+      systemd.services.twenty-server = {
+        requires = lib.mkIf cfg.database.createLocally [ "postgresql.target" ];
+        after = [ "network.target" ] ++ lib.optionals cfg.database.createLocally [ "postgresql.target" ];
+        wantedBy = [ "multi-user.target" ];
+        environment = sharedEnv;
+
+        script = ''
+          export ENCRYPTION_KEY=$(<"$CREDENTIALS_DIRECTORY/encryption-key")
+
+          exec ${lib.getExe' cfg.package "twenty-server"}
+        '';
+
+        serviceConfig = {
+          LoadCredential = [ "encryption-key:${cfg.encryptionKeyFile}" ];
+          EnvironmentFile = mkIf (cfg.secretsFile != null) cfg.secretsFile;
+          DynamicUser = true;
+          Type = "simple";
+          Restart = "on-failure";
+          RestartSec = 3;
+          StateDirectory = "twenty";
+        };
+      };
+
+      systemd.services.twenty-worker = {
+        requires = lib.mkIf cfg.database.createLocally [ "postgresql.target" ];
+        after = [
+          "network.target"
+          "twenty-server.service"
+        ]
+        ++ lib.optionals cfg.database.createLocally [ "postgresql.target" ];
+        wantedBy = [ "multi-user.target" ];
+        environment = sharedEnv // {
+          # The server is responsible for these tasks.
+          # https://github.com/twentyhq/twenty/blob/twenty/v2.45.0/packages/twenty-docker/docker-compose.yml#L75-L76
+          DISABLE_DB_MIGRATIONS = "true";
+          DISABLE_CRON_JOBS_REGISTRATION = "true";
+        };
+
+        script = ''
+          export ENCRYPTION_KEY=$(<"$CREDENTIALS_DIRECTORY/encryption-key")
+
+          exec ${lib.getExe' cfg.package "twenty-worker"}
+        '';
+
+        serviceConfig = {
+          LoadCredential = [ "encryption-key:${cfg.encryptionKeyFile}" ];
+          EnvironmentFile = mkIf (cfg.secretsFile != null) cfg.secretsFile;
+          DynamicUser = true;
+          Type = "simple";
+          Restart = "on-failure";
+          RestartSec = 3;
+          StateDirectory = "twenty";
+        };
+      };
+      networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+    }
+  );
+
+  meta.maintainers = with lib.maintainers; [ jfly ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0d1929e25c92..2e12aca625c4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1947,6 +1947,7 @@ in
   turn-rs = runTest ./turn-rs.nix;
   tusd = runTest ./tusd/default.nix;
   tuxguitar = runTest ./tuxguitar.nix;
+  twenty = runTest ./web-apps/twenty.nix;
   twingate = runTest ./twingate.nix;
   txredisapi = runTest ./txredisapi.nix;
   typesense = runTest ./typesense.nix;
diff --git a/nixos/tests/web-apps/twenty.nix b/nixos/tests/web-apps/twenty.nix
new file mode 100644
index 000000000000..4f5bbb884050
--- /dev/null
+++ b/nixos/tests/web-apps/twenty.nix
@@ -0,0 +1,33 @@
+{ lib, ... }:
+{
+  name = "twenty";
+
+  meta.maintainers = with lib.maintainers; [ jfly ];
+
+  containers.server = { config, ... }: {
+    systemd.tmpfiles.rules = [
+      "d /run/secrets/ 0755 root root -"
+      "f /run/secrets/twenty-encryption-key 0600 root root - tUpbsJfDRCmRjVWl0f2VY3wRRHRAJcDiDaqH0ylFmsY="
+    ];
+
+    services.twenty = {
+      enable = true;
+      port = 3042;
+      serverUrl = "http://server:${toString config.services.twenty.port}";
+      encryptionKeyFile = "/run/secrets/twenty-encryption-key";
+      openFirewall = true;
+    };
+  };
+
+  containers.client = { };
+
+  testScript = { containers, ... }: /* python */ ''
+    port = ${toString containers.server.services.twenty.port}
+    server_url = "${containers.server.services.twenty.serverUrl}"
+
+    server.wait_for_unit("twenty-server.service")
+    server.wait_for_open_port(port)
+
+    client.succeed(f"curl --fail {server_url}/healthz")
+  '';
+}
diff --git a/pkgs/by-name/tw/twenty/package.nix b/pkgs/by-name/tw/twenty/package.nix
index ca7c1161ba10..13a7824e8cc6 100644
--- a/pkgs/by-name/tw/twenty/package.nix
+++ b/pkgs/by-name/tw/twenty/package.nix
@@ -5,6 +5,7 @@
   makeWrapper,
   nix-update-script,
   nodejs,
+  nixosTests,
   postgresql,
   stdenv,
   yarn-berry_4,
@@ -46,10 +47,14 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = lib.cli.toCommandLineGNU { } {
-      use-github-releases = true;
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = lib.cli.toCommandLineGNU { } {
+        use-github-releases = true;
+      };
     };
+
+    tests = { inherit (nixosTests) twenty; };
   };
 
   # To generate this file:
