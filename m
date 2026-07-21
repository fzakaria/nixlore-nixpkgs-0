From: "vitto4" <128498605+vitto4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/scholarsome: init
Date: Tue, 21 Jul 2026 09:29:39 +0000
Message-ID: <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
In-Reply-To: <544112@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112/commits/c77e8c5dd768f97f2feae7959f8b45c05b40b2b6
X-GitHub-Login: vitto4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-apps/scholarsome.nix | 271 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/scholarsome.nix          |  32 +++
 pkgs/by-name/sc/scholarsome/package.nix       |   5 +
 6 files changed, 312 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/scholarsome.nix
 create mode 100644 nixos/tests/web-apps/scholarsome.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3c14c6745a47..e6d1dc7e5c23 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -176,6 +176,8 @@
 
 - [Greenlight](https://github.com/bigbluebutton/greenlight), an end-user web interface for the virtual classroom software BigBlueButton. Available as [services.greenlight](#opt-services.greenlight.enable).
 
+- [Scholarsome](https://github.com/hwgilbert16/scholarsome/), a web-based interactive flashcard learning software. Available as [services.scholarsome](#opt-services.scholarsome.enable).
+
 - [Jellystat](https://github.com/CyferShepard/Jellystat), a free and open source Statistics App for Jellyfin [services.jellystat](#opt-services.jellystat.enable).
 
 - [Matrix Authentication Service](https://github.com/element-hq/matrix-authentication-service) is an OAuth2.0 and OpenID Connect provider for Matrix homeservers (such as Synapse). It replaces standard password authentication with modern OpenID Connect flows, and can delegate authentication to upstream OIDC providers. Available as [services.matrix-authentication-service](#opt-services.matrix-authentication-service.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e6054cb5673f..0e5d16005091 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1864,6 +1864,7 @@
   ./services/web-apps/rundeck.nix
   ./services/web-apps/rustical.nix
   ./services/web-apps/rutorrent.nix
+  ./services/web-apps/scholarsome.nix
   ./services/web-apps/screego.nix
   ./services/web-apps/selfoss.nix
   ./services/web-apps/sftpgo.nix
diff --git a/nixos/modules/services/web-apps/scholarsome.nix b/nixos/modules/services/web-apps/scholarsome.nix
new file mode 100644
index 000000000000..df0923290d1b
--- /dev/null
+++ b/nixos/modules/services/web-apps/scholarsome.nix
@@ -0,0 +1,271 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkPackageOption
+    mkOption
+    types
+    mkIf
+    optional
+    optionalAttrs
+    ;
+
+  cfg = config.services.scholarsome;
+in
+{
+  options.services.scholarsome = {
+    enable = mkEnableOption "Scholarsome, a web-based interactive flashcard learning software";
+
+    package = mkPackageOption pkgs "scholarsome" { };
+
+    host = mkOption {
+      type = types.str;
+      default = "localhost";
+      example = "scholarsome.example.org";
+      description = "FQDN of the Scholarsome instance. Do not include `http(s)://`.";
+    };
+
+    port = mkOption {
+      type = types.port;
+      default = 9090;
+      description = "Port number Scholarsome will be listening on.";
+    };
+
+    openFirewall = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Open the Scholarsome port in the firewall.";
+    };
+
+    storageType = mkOption {
+      type = types.enum [
+        "local"
+        "s3"
+      ];
+      default = "local";
+      description = ''
+        Type of storage used by Scholarsome to store media files (i.e. flashcard attachments).
+        If `"local"`, media files will be stored under `/var/lib/scholarsome`.
+      '';
+    };
+
+    database = {
+      createLocally = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to automatically create a local MariaDB instance.
+
+          When bringing your own, don't forget to set `DATABASE_URL` in your [](#opt-services.scholarsome.environmentFile).
+          The format is as follows: `mysql://(username):(password)@(host):(port)/(database)`.
+        '';
+      };
+    };
+
+    redis = {
+      createLocally = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Whether to automatically create a local Redis instance.
+          Comes with authentication disabled by default, see [](#opt-services.scholarsome.redis.passwordFile).
+
+          You can also bring your own instance using the extra `REDIS_*` variables in [](#opt-services.scholarsome.environmentFile).
+        '';
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 6380;
+        description = "Port Scholarsome uses to connect to Redis.";
+      };
+
+      passwordFile = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        example = "/run/keys/scholarsome-redis-password";
+        description = ''
+          Path to the file containing the Redis password for Scholarsome to use.
+
+          If `createLocally` is true, it will also be set as the local instance's password; leave it unset to use none.
+        '';
+      };
+    };
+
+    environmentFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      example = "/run/secrets/scholarsome.env";
+      description = ''
+        Path to an environment file loaded by Scholarsome.
+        May be used for secrets that should not be included in the Nix store (e.g. `JWT_SECRET`, `SMTP_PASSWORD`, ...).
+      '';
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = types.attrsOf types.str;
+      };
+      default = { };
+      example = {
+        SMTP_HOST = "localhost";
+        SMTP_PORT = "25";
+      };
+      description = ''
+        Additional environment variables passed to Scholarsome.
+
+        See the [documentation](https://web.archive.org/web/20260531111936if_/https://scholarsome.com/handbook/installation/installing/#:~:text=Docker%20Environment%20Variables) for the full list of supported variables.
+        Prefer [](#opt-services.scholarsome.environmentFile) for secrets, to avoid storing them in the Nix store.
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.environmentFile != null || cfg.settings != { };
+        message = ''
+          Scholarsome requires `JWT_SECRET` to be set.
+
+          You may use either of:
+            - `services.scholarsome.environmentFile`
+              (prefer this one to avoid writing secrets to the Nix store)
+            - `services.scholarsome.settings`
+        '';
+      }
+    ];
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+    services.mysql = mkIf cfg.database.createLocally {
+      enable = true;
+      package = pkgs.mariadb;
+      ensureDatabases = [ "scholarsome" ];
+      ensureUsers = [
+        {
+          name = "scholarsome";
+          ensurePermissions = {
+            "scholarsome.*" = "ALL PRIVILEGES";
+          };
+        }
+      ];
+    };
+
+    services.redis.servers.scholarsome = mkIf cfg.redis.createLocally {
+      enable = true;
+      bind = "127.0.0.1";
+      port = cfg.redis.port;
+      save = [
+        [
+          900
+          1
+        ]
+      ];
+      appendOnly = true;
+      settings.appendfilename = "appendonly.aof";
+      requirePassFile = cfg.redis.passwordFile;
+    };
+
+    # This redis instance is only used by Scholarsome.
+    # So we can safely propagate stop and restart actions from the Scholarsome service to redis.
+    systemd.services.redis-scholarsome = mkIf cfg.redis.createLocally {
+      partOf = [ "scholarsome.service" ];
+    };
+
+    systemd.services.scholarsome = {
+      description = "Scholarsome";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "network.target"
+      ]
+      ++ optional cfg.database.createLocally "mysql.service"
+      ++ optional cfg.redis.createLocally "redis-scholarsome.service";
+      requires =
+        optional cfg.database.createLocally "mysql.service"
+        ++ optional cfg.redis.createLocally "redis-scholarsome.service";
+
+      environment = {
+        HOST = cfg.host;
+        HTTP_PORT = toString cfg.port;
+        STORAGE_TYPE = cfg.storageType;
+        NODE_ENV = "production";
+        REDIS_PORT = toString cfg.redis.port;
+      }
+      // optionalAttrs cfg.database.createLocally {
+        DATABASE_URL = "mysql://scholarsome@localhost/scholarsome?socket=/run/mysqld/mysqld.sock";
+      }
+      // optionalAttrs cfg.redis.createLocally {
+        REDIS_HOST = config.services.redis.servers.scholarsome.bind;
+      }
+      // optionalAttrs (cfg.storageType == "local") {
+        STORAGE_LOCAL_DIR = "/var/lib/scholarsome";
+      }
+      # Note : placed at the end, it enables the user to override all of the above, so things may break.
+      // cfg.settings;
+
+      preStart = ''
+        echo "Applying Prisma migrations..."
+        ${lib.getExe' cfg.package "scholarsome-migrate"}
+      '';
+
+      script = ''
+        ${lib.optionalString (cfg.redis.passwordFile != null) ''
+          export REDIS_PASSWORD="$(cat $CREDENTIALS_DIRECTORY/redis-password)"
+        ''}
+        ${lib.getExe cfg.package}
+      '';
+
+      serviceConfig = {
+        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        LoadCredential = optional (
+          cfg.redis.passwordFile != null
+        ) "redis-password:${cfg.redis.passwordFile}";
+        DynamicUser = true;
+        StateDirectory = "scholarsome";
+        Restart = "on-failure";
+        RestartSec = "30s";
+        # Default Node.js response to SIGTERM
+        SuccessExitStatus = [ 143 ];
+        # --- Hardening ---
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        PrivateTmp = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        DevicePolicy = "closed";
+        ProtectClock = true;
+        ProtectHostname = true;
+        ProtectProc = "invisible";
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        LockPersonality = true;
+        PrivateMounts = true;
+        ProtectKernelLogs = true;
+        RemoveIPC = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        # Node needs this for JIT
+        MemoryDenyWriteExecute = false;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ vitto4 ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5f9d855cc42f..ba04828c31c9 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1669,6 +1669,7 @@ in
   saunafs = runTest ./saunafs.nix;
   scanservjs = runTest ./scanservjs.nix;
   schleuder = runTest ./schleuder.nix;
+  scholarsome = runTest ./web-apps/scholarsome.nix;
   scion-freestanding-deployment = runTest ./scion/freestanding-deployment;
   scrutiny = runTest ./scrutiny.nix;
   scx-loader = runTest ./scx-loader.nix;
diff --git a/nixos/tests/web-apps/scholarsome.nix b/nixos/tests/web-apps/scholarsome.nix
new file mode 100644
index 000000000000..8cf3f4a8be07
--- /dev/null
+++ b/nixos/tests/web-apps/scholarsome.nix
@@ -0,0 +1,32 @@
+{ lib, pkgs, ... }:
+{
+  name = "scholarsome";
+
+  meta = {
+    maintainers = with lib.maintainers; [ vitto4 ];
+  };
+
+  nodes.machine = {
+    services.scholarsome = {
+      enable = true;
+      port = 8080;
+      settings.JWT_SECRET = "super_secret_token_123";
+    };
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("scholarsome.service")
+    machine.wait_for_open_port(8080, timeout=240)
+
+    with subtest("Login page loads"):
+        machine.succeed(
+            "curl -sSfL http://127.0.0.1:8080/ | grep -i 'scholarsome'"
+        )
+
+    with subtest("Handbook page loads"):
+        machine.succeed(
+            "curl -sSfL http://127.0.0.1:8080/handbook/ | grep -i 'handbook'"
+        )
+  '';
+}
diff --git a/pkgs/by-name/sc/scholarsome/package.nix b/pkgs/by-name/sc/scholarsome/package.nix
index 36f04ec59b82..ff255963ad25 100644
--- a/pkgs/by-name/sc/scholarsome/package.nix
+++ b/pkgs/by-name/sc/scholarsome/package.nix
@@ -9,6 +9,7 @@
   makeBinaryWrapper,
   vips,
   faketty,
+  nixosTests,
   openssl,
   bash,
 }:
@@ -124,6 +125,10 @@ buildNpmPackage (finalAttrs: {
       --set PRISMA_QUERY_ENGINE_LIBRARY "${lib.getLib prisma-engines_4}/lib/libquery_engine.node"
   '';
 
+  passthru.tests = {
+    scholarsome = nixosTests.scholarsome;
+  };
+
   meta = {
     description = "Web-based interactive flashcard learning software";
     homepage = "https://github.com/hwgilbert16/scholarsome";
