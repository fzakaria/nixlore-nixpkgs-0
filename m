From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] db-rest: drop, nixos/db-rest: drop
Date: Sat, 28 Nov 2026 21:13:43 +0000
Message-ID: <594720.patch.3c9ec94ce9d0@nixpkgs.nixlore.dev>
In-Reply-To: <594720@nixpkgs.nixlore.dev>
References: <594720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594720/commits/3c9ec94ce9d030d2c1341c9e254e0097b0385e29
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream development has stalled because the proprietary service this
package depended on has been discontinued.
---
 .../manual/release-notes/rl-2405.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   4 +
 nixos/modules/services/misc/db-rest.nix       | 205 ------------------
 nixos/tests/all-tests.nix                     |   1 -
 nixos/tests/db-rest.nix                       | 123 -----------
 pkgs/by-name/db/db-rest/package.nix           |  43 ----
 pkgs/top-level/aliases.nix                    |   1 +
 8 files changed, 6 insertions(+), 374 deletions(-)
 delete mode 100644 nixos/modules/services/misc/db-rest.nix
 delete mode 100644 nixos/tests/db-rest.nix
 delete mode 100644 pkgs/by-name/db/db-rest/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 91431762a473..9b02fc6fcd9b 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -86,7 +86,7 @@ The pre-existing `services.ankisyncd` has been marked deprecated and will be dro
 
 - [davis](https://github.com/tchapi/davis), a simple CardDav and CalDav server inspired by Baïkal. Available as [services.davis](#opt-services.davis.enable).
 
-- [db-rest](https://github.com/derhuerst/db-rest), a wrapper around Deutsche Bahn's internal API for public transport data. Available as [services.db-rest](#opt-services.db-rest.enable).
+- [db-rest](https://github.com/derhuerst/db-rest), a wrapper around Deutsche Bahn's internal API for public transport data. Available as `services.db-rest`.
 
 - [dnsproxy](https://github.com/AdguardTeam/dnsproxy), a simple DNS proxy with DoH, DoT, DoQ and DNSCrypt support. Available as [services.dnsproxy](#opt-services.dnsproxy.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 2ab191f2b0d6..38d69ab89e85 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -896,7 +896,6 @@
   ./services/misc/confd.nix
   ./services/misc/conman.nix
   ./services/misc/cpuminer-cryptonight.nix
-  ./services/misc/db-rest.nix
   ./services/misc/devmon.nix
   ./services/misc/devpi-server.nix
   ./services/misc/dictd.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index ad8505bf351f..4674a42dcc04 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -203,6 +203,10 @@ in
     (mkRemovedOptionModule [ "services" "crowd" ]
       "Atlassian software has been removed, as support for the Atlassian Server products ended in February 2024 and there was insufficient interest in maintaining the Atlassian Data Center replacements"
     )
+    (mkRemovedOptionModule [
+      "services"
+      "db-rest"
+    ] "The corresponding package was removed from nixpkgs.") # Added 2026-11-28
     (mkRemovedOptionModule [
       "services"
       "dd-agent"
diff --git a/nixos/modules/services/misc/db-rest.nix b/nixos/modules/services/misc/db-rest.nix
deleted file mode 100644
index d1cedfd2b838..000000000000
--- a/nixos/modules/services/misc/db-rest.nix
+++ /dev/null
@@ -1,205 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-let
-  inherit (lib)
-    mkOption
-    types
-    mkIf
-    mkMerge
-    mkDefault
-    mkEnableOption
-    mkPackageOption
-    maintainers
-    ;
-  cfg = config.services.db-rest;
-in
-{
-  options = {
-    services.db-rest = {
-      enable = mkEnableOption "db-rest service";
-
-      user = mkOption {
-        type = types.str;
-        default = "db-rest";
-        description = "User account under which db-rest runs.";
-      };
-
-      group = mkOption {
-        type = types.str;
-        default = "db-rest";
-        description = "Group under which db-rest runs.";
-      };
-
-      host = mkOption {
-        type = types.str;
-        default = "127.0.0.1";
-        description = "The host address the db-rest server should listen on.";
-      };
-
-      port = mkOption {
-        type = types.port;
-        default = 3000;
-        description = "The port the db-rest server should listen on.";
-      };
-
-      redis = {
-        enable = mkOption {
-          type = types.bool;
-          default = false;
-          description = "Enable caching with redis for db-rest.";
-        };
-
-        createLocally = mkOption {
-          type = types.bool;
-          default = true;
-          description = "Configure a local redis server for db-rest.";
-        };
-
-        host = mkOption {
-          type = with types; nullOr str;
-          default = null;
-          description = "Redis host.";
-        };
-
-        port = mkOption {
-          type = with types; nullOr port;
-          default = null;
-          description = "Redis port.";
-        };
-
-        user = mkOption {
-          type = with types; nullOr str;
-          default = null;
-          description = "Optional username used for authentication with redis.";
-        };
-
-        passwordFile = mkOption {
-          type = with types; nullOr path;
-          default = null;
-          example = "/run/keys/db-rest/pasword-redis-db";
-          description = "Path to a file containing the redis password.";
-        };
-
-        useSSL = mkOption {
-          type = types.bool;
-          default = true;
-          description = "Use SSL if using a redis network connection.";
-        };
-      };
-
-      package = mkPackageOption pkgs "db-rest" { };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    assertions = [
-      {
-        assertion =
-          (cfg.redis.enable && !cfg.redis.createLocally)
-          -> (cfg.redis.host != null && cfg.redis.port != null);
-        message = ''
-          {option}`services.db-rest.redis.createLocally` and redis network connection ({option}`services.db-rest.redis.host` or {option}`services.db-rest.redis.port`) enabled. Disable either of them.
-        '';
-      }
-      {
-        assertion = (cfg.redis.enable && !cfg.redis.createLocally) -> (cfg.redis.passwordFile != null);
-        message = ''
-          {option}`services.db-rest.redis.createLocally` is disabled, but {option}`services.db-rest.redis.passwordFile` is not set.
-        '';
-      }
-    ];
-
-    systemd.services.db-rest = mkMerge [
-      {
-        description = "db-rest service";
-        after = [ "network.target" ] ++ lib.optional cfg.redis.createLocally "redis-db-rest.service";
-        requires = lib.optional cfg.redis.createLocally "redis-db-rest.service";
-        wantedBy = [ "multi-user.target" ];
-        serviceConfig = {
-          Type = "simple";
-          Restart = "always";
-          RestartSec = 5;
-          WorkingDirectory = cfg.package;
-          User = cfg.user;
-          Group = cfg.group;
-          RestrictAddressFamilies = [
-            "AF_UNIX"
-            "AF_INET"
-            "AF_INET6"
-          ];
-          MemoryDenyWriteExecute = false;
-          LoadCredential = lib.optional (
-            cfg.redis.enable && cfg.redis.passwordFile != null
-          ) "REDIS_PASSWORD:${cfg.redis.passwordFile}";
-          ExecStart = mkDefault "${cfg.package}/bin/db-rest";
-
-          RemoveIPC = true;
-          NoNewPrivileges = true;
-          PrivateDevices = true;
-          ProtectClock = true;
-          ProtectKernelLogs = true;
-          ProtectControlGroups = true;
-          ProtectKernelModules = true;
-          PrivateMounts = true;
-          SystemCallArchitectures = "native";
-          ProtectHostname = true;
-          LockPersonality = true;
-          ProtectKernelTunables = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          RestrictNamespaces = true;
-          ProtectSystem = "strict";
-          ProtectProc = "invisible";
-          ProcSubset = "pid";
-          ProtectHome = true;
-          PrivateUsers = true;
-          PrivateTmp = true;
-          CapabilityBoundingSet = "";
-        };
-        environment = {
-          NODE_ENV = "production";
-          NODE_EXTRA_CA_CERTS = config.security.pki.caBundle;
-          HOSTNAME = cfg.host;
-          PORT = toString cfg.port;
-        };
-      }
-      (mkIf cfg.redis.enable (
-        if cfg.redis.createLocally then
-          { environment.REDIS_URL = config.services.redis.servers.db-rest.unixSocket; }
-        else
-          {
-            script =
-              let
-                username = lib.optionalString (cfg.redis.user != null) (cfg.redis.user);
-                host = cfg.redis.host;
-                port = toString cfg.redis.port;
-                protocol = if cfg.redis.useSSL then "rediss" else "redis";
-              in
-              ''
-                export REDIS_URL="${protocol}://${username}:$(${config.systemd.package}/bin/systemd-creds cat REDIS_PASSWORD)@${host}:${port}"
-                exec ${cfg.package}/bin/db-rest
-              '';
-          }
-      ))
-    ];
-
-    users.users = lib.mkMerge [
-      (lib.mkIf (cfg.user == "db-rest") {
-        db-rest = {
-          isSystemUser = true;
-          group = cfg.group;
-        };
-      })
-      (lib.mkIf cfg.redis.createLocally { ${cfg.user}.extraGroups = [ "redis-db-rest" ]; })
-    ];
-
-    users.groups = lib.mkIf (cfg.group == "db-rest") { db-rest = { }; };
-
-    services.redis.servers.db-rest.enable = cfg.redis.enable && cfg.redis.createLocally;
-  };
-  meta.maintainers = with maintainers; [ marie ];
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 76c5ae0e6fc3..abbb89f5d01c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -544,7 +544,6 @@ in
   dashy = runTest ./web-apps/dashy.nix;
   davis = runTest ./davis.nix;
   dawarich = runTest ./web-apps/dawarich.nix;
-  db-rest = runTest ./db-rest.nix;
   dconf = runTest ./dconf.nix;
   ddns-updater = runTest ./ddns-updater.nix;
   deconz = runTest ./deconz.nix;
diff --git a/nixos/tests/db-rest.nix b/nixos/tests/db-rest.nix
deleted file mode 100644
index 9d6cb251a45b..000000000000
--- a/nixos/tests/db-rest.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-{ pkgs, ... }:
-{
-  name = "db-rest";
-  meta.maintainers = with pkgs.lib.maintainers; [ marie ];
-
-  nodes = {
-    database = {
-      networking = {
-        interfaces.eth1 = {
-          ipv4.addresses = [
-            {
-              address = "192.168.2.10";
-              prefixLength = 24;
-            }
-          ];
-        };
-        firewall.allowedTCPPorts = [ 31638 ];
-      };
-
-      services.redis.servers.db-rest = {
-        enable = true;
-        bind = "0.0.0.0";
-        requirePass = "choochoo";
-        port = 31638;
-      };
-    };
-
-    serverWithTcp =
-      { pkgs, ... }:
-      {
-        environment = {
-          etc = {
-            "db-rest/password-redis-db".text = ''
-              choochoo
-            '';
-          };
-        };
-
-        networking = {
-          interfaces.eth1 = {
-            ipv4.addresses = [
-              {
-                address = "192.168.2.11";
-                prefixLength = 24;
-              }
-            ];
-          };
-          firewall.allowedTCPPorts = [ 3000 ];
-        };
-
-        services.db-rest = {
-          enable = true;
-          host = "0.0.0.0";
-          redis = {
-            enable = true;
-            createLocally = false;
-            host = "192.168.2.10";
-            port = 31638;
-            passwordFile = "/etc/db-rest/password-redis-db";
-            useSSL = false;
-          };
-        };
-      };
-
-    serverWithUnixSocket =
-      { pkgs, ... }:
-      {
-        networking = {
-          interfaces.eth1 = {
-            ipv4.addresses = [
-              {
-                address = "192.168.2.12";
-                prefixLength = 24;
-              }
-            ];
-          };
-          firewall.allowedTCPPorts = [ 3000 ];
-        };
-
-        services.db-rest = {
-          enable = true;
-          host = "0.0.0.0";
-          redis = {
-            enable = true;
-            createLocally = true;
-          };
-        };
-      };
-
-    client = {
-      environment.systemPackages = [ pkgs.jq ];
-      networking = {
-        interfaces.eth1 = {
-          ipv4.addresses = [
-            {
-              address = "192.168.2.13";
-              prefixLength = 24;
-            }
-          ];
-        };
-      };
-    };
-  };
-
-  testScript = ''
-    start_all()
-
-    with subtest("db-rest redis with TCP socket"):
-      database.wait_for_unit("redis-db-rest.service")
-      database.wait_for_open_port(31638)
-
-      serverWithTcp.wait_for_unit("db-rest.service")
-      serverWithTcp.wait_for_open_port(3000)
-
-      client.succeed("curl --fail --get http://192.168.2.11:3000/stations --data-urlencode 'query=Köln Hbf' | jq -r '.\"8000207\".name' | grep 'Köln Hbf'")
-
-    with subtest("db-rest redis with Unix socket"):
-      serverWithUnixSocket.wait_for_unit("db-rest.service")
-      serverWithUnixSocket.wait_for_open_port(3000)
-
-      client.succeed("curl --fail --get http://192.168.2.12:3000/stations --data-urlencode 'query=Köln Hbf' | jq -r '.\"8000207\".name' | grep 'Köln Hbf'")
-  '';
-}
diff --git a/pkgs/by-name/db/db-rest/package.nix b/pkgs/by-name/db/db-rest/package.nix
deleted file mode 100644
index 1b93a958bca3..000000000000
--- a/pkgs/by-name/db/db-rest/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-  nodejs,
-  nix-update-script,
-  nixosTests,
-  stdenv, # for meta.broken
-}:
-buildNpmPackage rec {
-  pname = "db-rest";
-  version = "6.1.0";
-
-  inherit nodejs;
-
-  src = fetchFromGitHub {
-    owner = "derhuerst";
-    repo = "db-rest";
-    rev = version;
-    hash = "sha256-1iJ26l6C6GevNkoDVMztPHiH3YsutJa3xWAsfYvgR9U=";
-  };
-
-  npmDepsHash = "sha256-ELVVsysNjkXuX4i6i5P3irn6twVDu6YiPYqy2hbIlIs=";
-
-  preConfigure = ''
-    patchShebangs ./build/index.js
-  '';
-
-  passthru.updateScript = nix-update-script { };
-  passthru.tests = {
-    inherit (nixosTests) db-rest;
-  };
-
-  meta = {
-    # last successful hydra build on darwin was in 2025
-    broken = stdenv.hostPlatform.isDarwin;
-    description = "Clean REST API wrapping around the Deutsche Bahn API";
-    homepage = "https://v6.db.transport.rest/";
-    license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ marie ];
-    mainProgram = "db-rest";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8ef78b5a7f09..18dfda10e4be 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -724,6 +724,7 @@ mapAliases {
   daq = throw "'daq' has been removed as it is unmaintained and broken. Snort2 has also been removed, which depended on this"; # Added 2025-05-21
   darkly-qt5 = throw "'darkly-qt' has been removed due to outdated KF5 dependencies"; # Added 2026-05-01
   daytona-bin = throw "'daytona-bin' has been removed, as it was unmaintained in nixpkgs"; # Added 2025-07-21
+  db-rest = throw "'db-rest' has been removed, as upstream development has stalled"; # Added 2026-11-28
   dbench = throw "'dbench' has been removed as it is unmaintained for 14 years and broken"; # Added 2025-05-17
   dbus-sharp-1_0 = throw "'dbus-sharp-1_0' has been removed as it was unmaintained and had no dependents"; # Added 2025-08-25
   dbus-sharp-2_0 = throw "'dbus-sharp-2_0' has been removed as it was unmaintained and had no dependents"; # Added 2025-08-25
