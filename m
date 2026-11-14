From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/sharkey: drop
Date: Sat, 14 Nov 2026 12:21:27 +0000
Message-ID: <588119.patch.66bc97e06301@nixpkgs.nixlore.dev>
In-Reply-To: <588119@nixpkgs.nixlore.dev>
References: <588119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588119/commits/66bc97e0630113093f61bfae5108f1c86bf4971c
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop the NixOS module as we're dropping the package.
---
 .../manual/release-notes/rl-2511.section.md   |   2 +-
 nixos/modules/module-list.nix                 |   1 -
 nixos/modules/rename.nix                      |   3 +
 nixos/modules/services/web-apps/sharkey.nix   | 302 ------------------
 nixos/tests/all-tests.nix                     |   1 -
 nixos/tests/web-apps/sharkey.nix              |  55 ----
 6 files changed, 4 insertions(+), 360 deletions(-)
 delete mode 100644 nixos/modules/services/web-apps/sharkey.nix
 delete mode 100644 nixos/tests/web-apps/sharkey.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 205d025cc4c0..de3513a070c7 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -159,7 +159,7 @@
 
 - [rsync](https://rsync.samba.org/), an open source utility that provides fast incremental file transfer. Available as [services.rsync](options.html#opt-services.rsync).
 
-- [Sharkey](https://joinsharkey.org), a Sharkish microblogging platform. Available as [services.sharkey](#opt-services.sharkey.enable).
+- [Sharkey](https://joinsharkey.org), a Sharkish microblogging platform. Available as `services.sharkey`.
 
 - [SillyTavern](https://sillytavern.app/), an LLM Frontend for Power Users. Available as [services.sillytavern](#opt-services.sillytavern.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7256df13dcbf..b45f70620098 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1869,7 +1869,6 @@
   ./services/web-apps/screego.nix
   ./services/web-apps/selfoss.nix
   ./services/web-apps/sftpgo.nix
-  ./services/web-apps/sharkey.nix
   ./services/web-apps/shiori.nix
   ./services/web-apps/sillytavern.nix
   ./services/web-apps/silverbullet.nix
diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
index f1ee51a44339..9bdbdfd3374a 100644
--- a/nixos/modules/rename.nix
+++ b/nixos/modules/rename.nix
@@ -612,6 +612,9 @@ in
     (mkRemovedOptionModule [ "services" "nixops-dns" ] ''
       services.nixops-dns has been removed together with pkgs.nixops-dns.
     '')
+    (mkRemovedOptionModule [ "services" "sharkey" ] ''
+      services.sharkey has been removed together with pkgs.sharkey.
+    '')
     # Do NOT add any option renames here, see top of the file
   ];
 }
diff --git a/nixos/modules/services/web-apps/sharkey.nix b/nixos/modules/services/web-apps/sharkey.nix
deleted file mode 100644
index 61dc97d56dc8..000000000000
--- a/nixos/modules/services/web-apps/sharkey.nix
+++ /dev/null
@@ -1,302 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.services.sharkey;
-
-  settingsFormat = pkgs.formats.yaml { };
-  configFile = settingsFormat.generate "config.yml" cfg.settings;
-in
-{
-  options.services.sharkey =
-    let
-      inherit (lib)
-        mkEnableOption
-        mkOption
-        mkPackageOption
-        types
-        ;
-    in
-    {
-      enable = mkEnableOption "Sharkey, a Sharkish microblogging platform";
-      package = mkPackageOption pkgs "sharkey" { };
-
-      environmentFiles = mkOption {
-        type = types.listOf types.path;
-        default = [ ];
-        example = [ "/run/secrets/sharkey-env" ];
-        description = ''
-          List of paths to files containing environment variables for Sharkey to use at runtime.
-
-          This is useful for keeping secrets out of the Nix store. See
-          <https://docs.joinsharkey.org/docs/install/configuration/> for how to configure Sharkey using environment
-          variables.
-        '';
-      };
-
-      openFirewall = mkOption {
-        type = types.bool;
-        default = false;
-        example = true;
-        description = ''
-          Whether to open ports in the NixOS firewall for Sharkey.
-        '';
-      };
-
-      setupMeilisearch = mkOption {
-        type = types.bool;
-        default = false;
-        example = true;
-        description = ''
-          Whether to automatically set up a local Meilisearch instance and configure Sharkey to use it.
-
-          You need to ensure `services.meilisearch.masterKeyFile` is correctly configured for a working
-          Meilisearch setup. You also need to configure Sharkey to use an API key obtained from Meilisearch with the
-          `MK_CONFIG_MEILISEARCH_APIKEY` environment variable, and set `services.sharkey.settings.meilisearch.index` to
-          the created index. See <https://docs.joinsharkey.org/docs/customisation/search/meilisearch/> for how to create
-          an API key and index.
-        '';
-      };
-
-      setupPostgresql = mkOption {
-        type = types.bool;
-        default = true;
-        example = false;
-        description = ''
-          Whether to automatically set up a local PostgreSQL database and configure Sharkey to use it.
-        '';
-      };
-
-      setupRedis = mkOption {
-        type = types.bool;
-        default = true;
-        example = false;
-        description = ''
-          Whether to automatically set up a local Redis cache and configure Sharkey to use it.
-        '';
-      };
-
-      settings = mkOption {
-        type = types.submodule {
-          freeformType = settingsFormat.type;
-          options = {
-            url = mkOption {
-              type = types.str;
-              example = "https://blahaj.social/";
-              description = ''
-                The full URL that the Sharkey instance will be publically accessible on.
-
-                Do NOT change this after initial setup!
-              '';
-            };
-
-            port = mkOption {
-              type = types.port;
-              default = 3000;
-              description = ''
-                The port that Sharkey will listen on.
-              '';
-            };
-
-            address = mkOption {
-              type = types.str;
-              default = "0.0.0.0";
-              example = "127.0.0.1";
-              description = ''
-                The address that Sharkey binds to.
-              '';
-            };
-
-            socket = mkOption {
-              type = types.nullOr types.path;
-              default = null;
-              example = "/run/sharkey/sharkey.sock";
-              description = ''
-                If specified, creates a UNIX socket at the given path that Sharkey listens on.
-              '';
-            };
-
-            mediaDirectory = mkOption {
-              type = types.path;
-              default = "/var/lib/sharkey";
-              description = ''
-                Path to the folder where Sharkey stores uploaded media such as images and attachments.
-              '';
-            };
-
-            fulltextSearch.provider = mkOption {
-              type = types.enum [
-                "sqlLike"
-                "sqlPgroonga"
-                "sqlTsvector"
-                "meilisearch"
-              ];
-              default = "sqlLike";
-              example = "sqlPgroonga";
-              description = ''
-                Which provider to use for full text search.
-
-                All options other than `sqlLike` require extra setup - see the comments in
-                <https://activitypub.software/TransFem-org/Sharkey/-/blob/develop/.config/example.yml> for details.
-
-                If `sqlPgroonga` is set, and `services.sharkey.setupPostgres` is `true`, the pgroonga extension will
-                automatically be setup. You still need to create an index manually.
-
-                If using Meilisearch, consider setting `services.sharkey.setupMeilisearch` instead, which will
-                configure Meilisearch for you.
-              '';
-            };
-
-            id = mkOption {
-              type = types.enum [
-                "aid"
-                "aidx"
-                "meid"
-                "ulid"
-                "objectid"
-              ];
-              default = "aidx";
-              description = ''
-                The ID generation method for Sharkey to use.
-
-                Do NOT change this after initial setup!
-              '';
-            };
-          };
-        };
-        default = { };
-        description = ''
-          Configuration options for Sharkey.
-
-          See <https://activitypub.software/TransFem-org/Sharkey/-/blob/develop/.config/example.yml> for a list of all
-          available configuration options.
-        '';
-      };
-    };
-
-  config =
-    let
-      inherit (lib) mkDefault mkIf mkMerge;
-    in
-    mkIf cfg.enable (mkMerge [
-      {
-        systemd.services.sharkey = {
-          description = "Sharkey";
-          documentation = [ "https://docs.joinsharkey.org/" ];
-          wantedBy = [ "multi-user.target" ];
-          startLimitBurst = 5;
-          startLimitIntervalSec = 60;
-          environment.MISSKEY_CONFIG_DIR = "/etc/sharkey";
-
-          serviceConfig = {
-            Type = "simple";
-            ExecStart = "${lib.getExe cfg.package} migrateandstart";
-            EnvironmentFile = cfg.environmentFiles;
-            DynamicUser = true;
-            TimeoutSec = 60;
-            Restart = "always";
-            SyslogIdentifier = "sharkey";
-            ConfigurationDirectory = "sharkey";
-            RuntimeDirectory = "sharkey";
-            StateDirectory = "sharkey";
-            CapabilityBoundingSet = "";
-            LockPersonality = true;
-            NoNewPrivileges = true;
-            PrivateDevices = true;
-            PrivateUsers = true;
-            PrivateTmp = true;
-            ProcSubset = "pid";
-            ProtectClock = true;
-            ProtectControlGroups = true;
-            ProtectHome = true;
-            ProtectHostname = true;
-            ProtectKernelLogs = true;
-            ProtectKernelModules = true;
-            ProtectKernelTunables = true;
-            ProtectProc = "invisible";
-            ProtectSystem = "strict";
-            ReadWritePaths = [ cfg.settings.mediaDirectory ];
-            RestrictAddressFamilies = "AF_INET AF_INET6 AF_UNIX AF_NETLINK";
-            RestrictNamespaces = true;
-            RestrictRealtime = true;
-            SystemCallArchitectures = "native";
-            SystemCallFilter = [
-              "~@cpu-emulation @debug @mount @obsolete @privileged @resources"
-              "@chown"
-            ];
-            UMask = "0077";
-          };
-        };
-
-        environment.etc."sharkey/default.yml".source = configFile;
-      }
-      (mkIf cfg.openFirewall {
-        networking.firewall.allowedTCPPorts = [ cfg.settings.port ];
-      })
-      (mkIf cfg.setupMeilisearch {
-        services.meilisearch = {
-          enable = mkDefault true;
-          settings.env = mkDefault "production";
-        };
-
-        services.sharkey.settings = {
-          fulltextSearch.provider = "meilisearch";
-          meilisearch = {
-            host = config.services.meilisearch.listenAddress;
-            port = config.services.meilisearch.listenPort;
-          };
-        };
-
-        systemd.services.sharkey = {
-          after = [ "meilisearch.service" ];
-          wants = [ "meilisearch.service" ];
-        };
-      })
-      (mkIf cfg.setupPostgresql {
-        services.postgresql = {
-          enable = mkDefault true;
-          ensureDatabases = [ "sharkey" ];
-          ensureUsers = [
-            {
-              name = "sharkey";
-              ensureDBOwnership = true;
-            }
-          ];
-
-          extensions = mkIf (cfg.settings.fulltextSearch.provider == "sqlPgroonga") (ps: [ ps.pgroonga ]);
-        };
-
-        services.sharkey.settings.db = {
-          host = "/run/postgresql";
-          db = "sharkey";
-        };
-
-        systemd.services.sharkey = {
-          after = [ "postgresql.target" ];
-          bindsTo = [ "postgresql.target" ];
-        };
-      })
-      (mkIf cfg.setupRedis {
-        services.redis.servers.sharkey.enable = mkDefault true;
-
-        services.sharkey.settings.redis.path = config.services.redis.servers.sharkey.unixSocket;
-
-        systemd.services.sharkey = {
-          after = [ "redis-sharkey.service" ];
-          bindsTo = [ "redis-sharkey.service" ];
-
-          serviceConfig.SupplementaryGroups = [
-            config.services.redis.servers.sharkey.group
-          ];
-        };
-      })
-    ]);
-
-  meta.maintainers = with lib.maintainers; [
-    tmarkus
-  ];
-}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ef287a336832..c6769b8b9cec 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1688,7 +1688,6 @@ in
   shadow = import ./shadow { inherit runTest; };
   shadowsocks = handleTest ./shadowsocks { };
   shadps4 = runTest ./shadps4.nix;
-  sharkey = runTest ./web-apps/sharkey.nix;
   shattered-pixel-dungeon = runTest ./shattered-pixel-dungeon.nix;
   shelfmark = runTest ./shelfmark.nix;
   shiori = runTest ./shiori.nix;
diff --git a/nixos/tests/web-apps/sharkey.nix b/nixos/tests/web-apps/sharkey.nix
deleted file mode 100644
index 4811cd06ab97..000000000000
--- a/nixos/tests/web-apps/sharkey.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ lib, ... }:
-
-let
-  meilisearchKey = "TESTKEY-naXRkVX7nhvLaGOmGGuicDKxZAj0khEaoOZPeEZafv8w9j8V6aKb0NVdXRChL5kR";
-in
-{
-  name = "sharkey";
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.sharkey = {
-        enable = true;
-        setupMeilisearch = true;
-        environmentFiles = [ "/run/secrets/sharkey-env" ];
-        settings = {
-          url = "http://exampleurl.invalid";
-          meilisearch.index = "exampleurl_invalid";
-        };
-      };
-
-      services.meilisearch.masterKeyFile = pkgs.writeText "meilisearch-key" meilisearchKey;
-    };
-
-  testScript =
-    let
-      createIndexPayload = builtins.toJSON {
-        description = "Sharkey API key";
-        actions = [ "*" ];
-        indexes = [ "exampleurl_invalid---notes" ];
-        expiresAt = null;
-      };
-    in
-    ''
-      import json
-
-      with subtest("Setting up Meilisearch API key and index"):
-          machine.wait_for_unit("meilisearch.service")
-          machine.wait_for_open_port(7700)
-
-          json_body = '${createIndexPayload}'
-          create_index_result = json.loads(machine.succeed(f"curl -s -X POST 'http://localhost:7700/keys' -H 'Content-Type: application/json' -H 'Authorization: Bearer ${meilisearchKey}' --data-binary '{json_body}'"))
-          machine.succeed(f"mkdir /run/secrets; echo 'MK_CONFIG_MEILISEARCH_APIKEY={create_index_result["key"]}' > /run/secrets/sharkey-env")
-
-      with subtest("Testing Sharkey is running and listening to HTTP requests"):
-          machine.systemctl("restart sharkey")
-          machine.wait_for_open_port(3000)
-
-          machine.succeed("curl --fail http://localhost:3000")
-    '';
-
-  meta.maintainers = with lib.maintainers; [
-    tmarkus
-  ];
-}
