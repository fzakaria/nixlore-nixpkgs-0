From: "Vagahbond" <vagahbond@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/affine-server: init
Date: Sun, 11 Oct 2026 23:39:13 +0000
Message-ID: <573013.patch.2cf841c48990@nixpkgs.nixlore.dev>
In-Reply-To: <573013@nixpkgs.nixlore.dev>
References: <573013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573013/commits/2cf841c4899030957002724dceaa89c8614ef288
X-GitHub-Login: Vagahbond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/affine-server: init at 0.27.4

fix: redundant declaration

docs: fix build

options: add desc

nixos/affine-server: init at 0.27.4

nixos/affine-server: init at 0.27.4

fix: redundant declaration

docs: fix build

options: add desc

nixos/affine-server: init

nixos/affine-server: init at 0.27.4

fix: redundant declaration

docs: fix build

options: add desc

nixos/affine-server: init at 0.27.4

nixos/affine-server: init at 0.27.4

fix: redundant declaration

docs: fix build

options: add desc

module: passwordFile pattern for DB password
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/affine-server.nix       | 439 ++++++++++++++++++
 nixos/tests/affine-server.nix                 |  60 +++
 nixos/tests/all-tests.nix                     |   1 +
 5 files changed, 503 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/affine-server.nix
 create mode 100644 nixos/tests/affine-server.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 8a006ed90670..f25aec6c6b46 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -82,6 +82,8 @@
 
 - [Elk](https://github.com/elk-zone/elk), a nimble Mastodon web client. Available as [services.elk](#opt-services.elk.enable).
 
+- [AFFiNE](https://github.com/toeverything/AFFiNE), a privacy-focused, local-first, open-source, and ready-to-use alternative for Notion & Miro. Available as [services.affine-server](#opt-services.affine-server.enable).
+
 - [CLIProxyAPI](https://github.com/router-for-me/CLIProxyAPI), a proxy that provides OpenAI/Gemini/Claude/Codex/Grok compatible API interfaces from OAuth-based AI CLI subscriptions. Available as [services.cliproxyapi](#opt-services.cliproxyapi.enable).
 
 - [Lix TOML remote builders](https://docs.lix.systems/manual/lix/stable/advanced-topics/distributed-builds.html#using-a-toml-configuration), remote builder configuration using lix's TOML format. Available as [lix.buildMachines](#opt-lix.buildMachines). Note: incompatible with `nix.buildMachines`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index eb1fc19cecec..ca596fae8378 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1668,6 +1668,7 @@
   ./services/wayland/cage.nix
   ./services/wayland/hypridle.nix
   ./services/web-apps/actual.nix
+  ./services/web-apps/affine-server.nix
   ./services/web-apps/agorakit.nix
   ./services/web-apps/akkoma.nix
   ./services/web-apps/alps.nix
diff --git a/nixos/modules/services/web-apps/affine-server.nix b/nixos/modules/services/web-apps/affine-server.nix
new file mode 100644
index 000000000000..51e6632e9b3e
--- /dev/null
+++ b/nixos/modules/services/web-apps/affine-server.nix
@@ -0,0 +1,439 @@
+{
+  lib,
+  pkgs,
+  utils,
+  config,
+  ...
+}:
+let
+  cfg = config.services.affine-server;
+
+  redisServerName = "affine";
+
+  stateDir = "/var/lib/affine";
+in
+{
+  options.services.affine-server =
+    let
+      secret = lib.types.submodule {
+        options = {
+          _secret = lib.mkOption {
+            type = lib.types.externalPath;
+            description = "Path to the secret file";
+          };
+        };
+      };
+
+      jsonFormat = pkgs.formats.json { };
+
+    in
+    {
+      enable = lib.mkEnableOption "AFFiNE self-hosted server";
+
+      package = lib.mkOption {
+        type = lib.types.package;
+        description = "The affine-server package to run.";
+        default = pkgs.affine-server;
+        defaultText = lib.literalExpression "pkgs.affine-server";
+      };
+
+      nginx = {
+
+        enable = lib.mkEnableOption "an nginx virtual host for affine-server";
+
+        enableACME = lib.mkOption {
+          type = lib.types.bool;
+          default = cfg.nginx.enable;
+          defaultText = lib.literalExpression "config.services.affine-server.nginx.enable";
+          description = "Whether to request an ACME certificate for the virtual host.";
+        };
+      };
+
+      redis = {
+        createLocally = lib.mkEnableOption "a local Redis instance via NixOS' redis module";
+        host = lib.mkOption {
+          type = lib.types.str;
+          default = "127.0.0.1";
+          description = "Redis host affine-server connects to.";
+        };
+
+        port = lib.mkOption {
+          type = lib.types.port;
+          default = 6379;
+          description = "Redis port.";
+        };
+      };
+
+      database = {
+        createLocally = lib.mkEnableOption "a local PostgreSQL instance via NixOS' postgresql module";
+
+        name = lib.mkOption {
+          type = lib.types.str;
+          default = "affine";
+          description = "Database name.";
+        };
+
+        user = lib.mkOption {
+          type = lib.types.str;
+          default = cfg.database.name;
+          defaultText = lib.literalExpression "config.services.affine-server.database.name";
+          description = "Database user.";
+        };
+
+        passwordFile = lib.mkOption {
+          type = lib.types.nullOr lib.types.externalPath;
+          default = null;
+          example = "/run/keys/affine-dbpassword";
+          description = ''
+            A file containing the database password.
+            This file is loaded using systemd LoadCredentials.
+          '';
+        };
+
+        host = lib.mkOption {
+          type = lib.types.str;
+          default = "127.0.0.1";
+          description = "Database host.";
+        };
+
+        port = lib.mkOption {
+          type = lib.types.port;
+          default = 5432;
+          description = "Database port.";
+        };
+      };
+
+      user = lib.mkOption {
+        type = lib.types.str;
+        default = "affine";
+        description = "User account under which affine-server runs.";
+      };
+
+      group = lib.mkOption {
+        type = lib.types.str;
+        default = "affine";
+        description = "Group under which affine-server runs.";
+      };
+
+      environmentFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.externalPath;
+        default = null;
+        description = "Path to the environment file (refer to https://docs.affine.pro/self-host-affine/references/environment-variables)";
+      };
+
+      settings = lib.mkOption {
+        description = ''
+          AFFiNE server settings, written to {file}`config.json`.
+          See <https://github.com/toeverything/affine/releases/latest/download/config.schema.json> for the available options.
+          Specify secret values via `{ _secret = "/path/to/file"; }` instead of setting it directly.
+        '';
+
+        type = lib.types.submodule {
+          freeformType = jsonFormat.type;
+
+          options = {
+            metrics = {
+              enabled = lib.mkEnableOption "metrics and tracing collection";
+            };
+
+            crypto = lib.mkOption {
+              description = "Cryptography settings";
+              type = lib.types.submodule {
+                freeformType = jsonFormat.type;
+                options = {
+                  privateKey = lib.mkOption {
+                    type = lib.types.nullOr secret;
+                    default = null;
+                    description = ''
+                      Private key used to sign tokens and encrypt data.
+                      If `null`, a key is generated on first start and stored in
+                      {file}`/var/lib/affine/.affine/config/private.key`.
+                    '';
+                    example = {
+                      _secret = "/var/lib/affine/private.key";
+                    };
+                  };
+                };
+              };
+            };
+
+            storages = lib.mkOption {
+              description = "Configuration for storages module";
+              type = lib.types.submodule {
+                freeformType = jsonFormat.type;
+                options = {
+                  avatar = lib.mkOption {
+                    description = "Configuration for user avatars storage";
+                    type = lib.types.submodule {
+                      freeformType = jsonFormat.type;
+                      options = {
+                        storage = lib.mkOption {
+                          description = "Avatar storage settings";
+                          type = lib.types.submodule {
+                            freeformType = jsonFormat.type;
+                            options = {
+                              provider = lib.mkOption {
+                                type = lib.types.str;
+                                description = "Storage provider";
+                                default = "fs";
+                              };
+
+                              bucket = lib.mkOption {
+                                type = lib.types.str;
+                                description = "Storage bucket";
+                                default = "avatars";
+                              };
+
+                              config = lib.mkOption {
+                                description = "Avatar storage configuration";
+                                type = lib.types.submodule {
+                                  freeformType = jsonFormat.type;
+                                  options = {
+                                    path = lib.mkOption {
+                                      type = lib.types.nullOr lib.types.str;
+                                      description = "Path to the storage";
+                                      default =
+                                        if (cfg.settings.storages.avatar.storage.provider == "fs") then "${stateDir}/storage" else null;
+                                      defaultText = lib.literalExpression ''
+                                        if config.services.affine-server.settings.storages.avatar.storage.provider == "fs" then
+                                          "/var/lib/affine/storage"
+                                        else
+                                          null
+                                      '';
+                                    };
+                                  };
+                                };
+                              };
+                            };
+                          };
+                        };
+                      };
+                    };
+                  };
+
+                  blob = lib.mkOption {
+                    description = "Configuration for blob storage";
+                    type = lib.types.submodule {
+                      freeformType = jsonFormat.type;
+                      options = {
+                        storage = lib.mkOption {
+                          description = "Blob storage settings";
+                          type = lib.types.submodule {
+                            freeformType = jsonFormat.type;
+                            options = {
+                              provider = lib.mkOption {
+                                type = lib.types.str;
+                                description = "Blobs storage provider";
+                                default = "fs";
+                              };
+                              bucket = lib.mkOption {
+                                type = lib.types.str;
+                                description = "Blobs storage bucket";
+                                default = "blobs";
+                              };
+                              config = lib.mkOption {
+                                description = "Blobs storage configuration";
+                                type = lib.types.submodule {
+                                  freeformType = jsonFormat.type;
+                                  options = {
+                                    path = lib.mkOption {
+                                      type = lib.types.nullOr lib.types.str;
+                                      description = "Path to the storage";
+                                      default =
+                                        if (cfg.settings.storages.blob.storage.provider == "fs") then "${stateDir}/storage" else null;
+                                      defaultText = lib.literalExpression ''
+                                        if config.services.affine-server.settings.storages.blob.storage.provider == "fs" then
+                                          "/var/lib/affine/storage"
+                                        else
+                                          null
+                                      '';
+                                    };
+                                  };
+                                };
+                              };
+                            };
+                          };
+                        };
+                      };
+                    };
+                  };
+                };
+              };
+            };
+            server = lib.mkOption {
+              description = "Configuration for server module";
+              type = lib.types.submodule {
+                freeformType = jsonFormat.type;
+                options = {
+                  https = lib.mkOption {
+                    type = lib.types.bool;
+                    description = "Whether the server is served over HTTPS";
+                    default = cfg.nginx.enable && cfg.nginx.enableACME;
+                    defaultText = lib.literalExpression "config.services.affine-server.nginx.enable && config.services.affine-server.nginx.enableACME";
+                  };
+                  host = lib.mkOption {
+                    type = lib.types.str;
+                    description = "Host of the server";
+                    example = "affine.example.com";
+                  };
+                  port = lib.mkOption {
+                    type = lib.types.port;
+                    description = "Port of the server";
+                    default = 3210;
+                  };
+                  listenAddr = lib.mkOption {
+                    type = lib.types.str;
+                    description = "Listen address of the server";
+                    default = "127.0.0.1";
+                  };
+                };
+              };
+            };
+          };
+        };
+      };
+    };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.settings.server.host != "";
+        message = "AFFiNE server host must be set to a FQDN.";
+      }
+      {
+        assertion =
+          cfg.database.createLocally
+          -> (cfg.user == cfg.database.user && cfg.database.user == cfg.database.name);
+        message = "When database.createLocally is enabled, services.affine-server.user, database.user and database.name must be equal (PostgreSQL peer authentication).";
+      }
+      {
+        assertion = cfg.database.createLocally -> cfg.database.passwordFile == null;
+        message = "When database.createLocally is enabled, services.affine-server.database.passwordFile must be null.";
+      }
+    ];
+
+    users = {
+      users.${cfg.user} = {
+        isSystemUser = true;
+        inherit (cfg) group;
+        home = stateDir;
+      };
+
+      groups.${cfg.group} = { };
+    };
+
+    services = {
+      postgresql = lib.mkIf cfg.database.createLocally {
+        enable = true;
+        ensureDatabases = [ cfg.database.name ];
+        ensureUsers = [
+          {
+            name = cfg.database.user;
+            ensureDBOwnership = true;
+          }
+        ];
+      };
+
+      nginx = lib.mkIf cfg.nginx.enable {
+        enable = true;
+        virtualHosts.${cfg.settings.server.host} = {
+          enableACME = cfg.nginx.enableACME;
+          forceSSL = cfg.nginx.enableACME;
+
+          locations."/" = {
+            proxyPass = "http://${cfg.settings.server.listenAddr}:${toString cfg.settings.server.port}";
+            proxyWebsockets = true;
+          };
+        };
+      };
+
+      redis.servers.${redisServerName} = lib.mkIf cfg.redis.createLocally {
+        enable = true;
+        port = cfg.redis.port;
+        bind = cfg.redis.host;
+      };
+    };
+
+    systemd = {
+      services.affine-server =
+        let
+          systemdCfg = config.systemd.services;
+
+          dbHost = if cfg.database.createLocally then "localhost" else cfg.database.host;
+          dbPass = lib.optionalString (cfg.database.passwordFile != null) ''
+            :$(${lib.getExe pkgs.jq} -sRr 'rtrimstr("\n") | @uri' "$CREDENTIALS_DIRECTORY/dbpasswordfile")
+          '';
+          dbPort =
+            if cfg.database.createLocally then
+              (toString config.services.postgresql.settings.port)
+            else
+              (toString cfg.database.port);
+
+          databaseEnvironment = ''
+            export DATABASE_URL="postgresql://${cfg.database.user}${
+              lib.optionalString (dbPass != null) ":${dbPass}"
+            }@${dbHost}:${dbPort}/${cfg.database.name}?${lib.optionalString cfg.database.createLocally "host=/run/postgresql&"}connection_limit=5&pool_timeout=10"
+          '';
+        in
+        {
+          description = "AFFiNE self-hosted server";
+          wantedBy = [ "multi-user.target" ];
+          after = [
+            "network.target"
+          ]
+          ++ lib.optional cfg.database.createLocally "postgresql.service"
+          ++ lib.optional cfg.redis.createLocally systemdCfg."redis-${redisServerName}".name;
+
+          requires =
+            lib.optional cfg.database.createLocally "postgresql.service"
+            ++ lib.optional cfg.redis.createLocally systemdCfg."redis-${redisServerName}".name;
+
+          environment = {
+            REDIS_SERVER_HOST = cfg.redis.host;
+            REDIS_SERVER_PORT = toString cfg.redis.port;
+          };
+
+          preStart = ''
+            # https://github.com/toeverything/AFFiNE/blob/d897bb3d84099e54a6b3c0bd5f4265f8aa87d190/packages/backend/server/src/base/config/register.ts#L284
+            ${utils.genJqSecretsReplacementSnippet cfg.settings "${stateDir}/.affine/config/config.json"}
+            ${databaseEnvironment}
+
+            ${cfg.package}/bin/affine-server-predeploy
+          '';
+
+          script = ''
+            ${databaseEnvironment}
+            exec ${lib.getExe cfg.package};
+          '';
+
+          serviceConfig = {
+            LoadCredential = lib.optional (
+              cfg.database.passwordFile != null
+            ) "dbpasswordfile:${cfg.database.passwordFile}";
+
+            EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+            User = cfg.user;
+            Group = cfg.group;
+            WorkingDirectory = stateDir;
+            Restart = "on-failure";
+            RestartSec = "5s";
+            StateDirectory = [
+              "affine"
+              "affine/.affine"
+              "affine/.affine/config"
+              "affine/storage"
+            ];
+
+            ProtectSystem = "strict";
+            ProtectHome = true;
+            PrivateTmp = true;
+            NoNewPrivileges = true;
+          };
+        };
+    };
+  };
+
+  meta = {
+    inherit (pkgs.affine-server.meta) maintainers;
+  };
+}
diff --git a/nixos/tests/affine-server.nix b/nixos/tests/affine-server.nix
new file mode 100644
index 000000000000..6e22e75cea9f
--- /dev/null
+++ b/nixos/tests/affine-server.nix
@@ -0,0 +1,60 @@
+{ lib, ... }:
+
+let
+  certs = import ./common/acme/server/snakeoil-certs.nix;
+  inherit (certs) domain;
+in
+
+{
+  name = "affine-server";
+
+  meta.maintainers = with lib.maintainers; [
+    vagahbond
+  ];
+
+  nodes.machine = {
+    virtualisation.memorySize = 2048;
+
+    networking.hosts."127.0.0.1" = [ domain ];
+    security.pki.certificateFiles = [ certs.ca.cert ];
+
+    services.nginx.virtualHosts."${domain}" = {
+      forceSSL = lib.mkForce true;
+      sslCertificate = certs.${domain}.cert;
+      sslCertificateKey = certs.${domain}.key;
+
+    };
+
+    services.affine-server = {
+      enable = true;
+
+      nginx = {
+        enable = true;
+        enableACME = false;
+      };
+      database.createLocally = true;
+
+      redis.createLocally = true;
+
+      settings = {
+        server.host = domain;
+        server.https = true;
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("affine-server.service")
+    machine.wait_for_open_port(3210)
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_open_port(443)
+
+    with subtest("HTTPS endpoint responds"):
+        machine.wait_until_succeeds(
+            "curl --fail --silent --show-error --location --max-time 10 "
+            "https://${domain}/ --output /dev/null",
+            timeout=120,
+        )
+  '';
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9c71a8590124..19b6a9b269bf 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -254,6 +254,7 @@ in
   actual = runTest ./actual.nix;
   adguardhome = runTest ./adguardhome.nix;
   aesmd = runTestOn [ "x86_64-linux" ] ./aesmd.nix;
+  affine-server = runTest ./affine-server.nix;
   agate = runTest ./web-servers/agate.nix;
   agda = import ./agda {
     inherit runTest;
