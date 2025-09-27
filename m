From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/modules/matrix/{maubot,synapse}: nixfmt
Date: Sat, 27 Sep 2025 16:23:15 +0000
Message-ID: <446700.patch.963b86f05665@nixpkgs.nixlore.dev>
In-Reply-To: <446700@nixpkgs.nixlore.dev>
References: <446700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446700/commits/963b86f05665eea1975ad3a82504d92947230482
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/matrix/maubot.nix  | 459 ++++++------
 nixos/modules/services/matrix/synapse.nix | 817 +++++++++++-----------
 2 files changed, 645 insertions(+), 631 deletions(-)

diff --git a/nixos/modules/services/matrix/maubot.nix b/nixos/modules/services/matrix/maubot.nix
index 0b8ee3af80ee..d3b3d6de777a 100644
--- a/nixos/modules/services/matrix/maubot.nix
+++ b/nixos/modules/services/matrix/maubot.nix
@@ -128,273 +128,272 @@ in
 
         Secrets should be passed in by using `extraConfigFile`.
       '';
-      type =
-        types.submodule {
-          options = {
-            database = lib.mkOption {
-              type = types.str;
-              default = "sqlite:maubot.db";
-              example = "postgresql://username:password@hostname/dbname";
-              description = ''
-                The full URI to the database. SQLite and Postgres are fully supported.
-                Other DBMSes supported by SQLAlchemy may or may not work.
-              '';
-            };
+      type = types.submodule {
+        options = {
+          database = lib.mkOption {
+            type = types.str;
+            default = "sqlite:maubot.db";
+            example = "postgresql://username:password@hostname/dbname";
+            description = ''
+              The full URI to the database. SQLite and Postgres are fully supported.
+              Other DBMSes supported by SQLAlchemy may or may not work.
+            '';
+          };
 
-            crypto_database = lib.mkOption {
-              type = types.str;
-              default = "default";
-              example = "postgresql://username:password@hostname/dbname";
-              description = ''
-                Separate database URL for the crypto database. By default, the regular database is also used for crypto.
-              '';
-            };
+          crypto_database = lib.mkOption {
+            type = types.str;
+            default = "default";
+            example = "postgresql://username:password@hostname/dbname";
+            description = ''
+              Separate database URL for the crypto database. By default, the regular database is also used for crypto.
+            '';
+          };
 
-            database_opts = lib.mkOption {
-              type = types.attrs;
-              default = { };
-              description = ''
-                Additional arguments for asyncpg.create_pool() or sqlite3.connect()
-              '';
-            };
+          database_opts = lib.mkOption {
+            type = types.attrs;
+            default = { };
+            description = ''
+              Additional arguments for asyncpg.create_pool() or sqlite3.connect()
+            '';
+          };
 
-            plugin_directories = lib.mkOption {
-              default = { };
-              description = "Plugin directory paths";
-              type = types.submodule {
-                options = {
-                  upload = lib.mkOption {
-                    type = types.str;
-                    default = "./plugins";
-                    defaultText = lib.literalExpression ''"''${config.services.maubot.dataDir}/plugins"'';
-                    description = ''
-                      The directory where uploaded new plugins should be stored.
-                    '';
-                  };
-                  load = lib.mkOption {
-                    type = types.listOf types.str;
-                    default = [ "./plugins" ];
-                    defaultText = lib.literalExpression ''[ "''${config.services.maubot.dataDir}/plugins" ]'';
-                    description = ''
-                      The directories from which plugins should be loaded. Duplicate plugin IDs will be moved to the trash.
-                    '';
-                  };
-                  trash = lib.mkOption {
-                    type = with types; nullOr str;
-                    default = "./trash";
-                    defaultText = lib.literalExpression ''"''${config.services.maubot.dataDir}/trash"'';
-                    description = ''
-                      The directory where old plugin versions and conflicting plugins should be moved. Set to null to delete files immediately.
-                    '';
-                  };
+          plugin_directories = lib.mkOption {
+            default = { };
+            description = "Plugin directory paths";
+            type = types.submodule {
+              options = {
+                upload = lib.mkOption {
+                  type = types.str;
+                  default = "./plugins";
+                  defaultText = lib.literalExpression ''"''${config.services.maubot.dataDir}/plugins"'';
+                  description = ''
+                    The directory where uploaded new plugins should be stored.
+                  '';
+                };
+                load = lib.mkOption {
+                  type = types.listOf types.str;
+                  default = [ "./plugins" ];
+                  defaultText = lib.literalExpression ''[ "''${config.services.maubot.dataDir}/plugins" ]'';
+                  description = ''
+                    The directories from which plugins should be loaded. Duplicate plugin IDs will be moved to the trash.
+                  '';
+                };
+                trash = lib.mkOption {
+                  type = with types; nullOr str;
+                  default = "./trash";
+                  defaultText = lib.literalExpression ''"''${config.services.maubot.dataDir}/trash"'';
+                  description = ''
+                    The directory where old plugin versions and conflicting plugins should be moved. Set to null to delete files immediately.
+                  '';
                 };
               };
             };
+          };
 
-            plugin_databases = lib.mkOption {
-              description = "Plugin database settings";
-              default = { };
-              type = types.submodule {
-                options = {
-                  sqlite = lib.mkOption {
-                    type = types.str;
-                    default = "./plugins";
-                    defaultText = lib.literalExpression ''"''${config.services.maubot.dataDir}/plugins"'';
-                    description = ''
-                      The directory where SQLite plugin databases should be stored.
-                    '';
-                  };
+          plugin_databases = lib.mkOption {
+            description = "Plugin database settings";
+            default = { };
+            type = types.submodule {
+              options = {
+                sqlite = lib.mkOption {
+                  type = types.str;
+                  default = "./plugins";
+                  defaultText = lib.literalExpression ''"''${config.services.maubot.dataDir}/plugins"'';
+                  description = ''
+                    The directory where SQLite plugin databases should be stored.
+                  '';
+                };
 
-                  postgres = lib.mkOption {
-                    type = types.nullOr types.str;
-                    default = if isPostgresql cfg.settings.database then "default" else null;
-                    defaultText = lib.literalExpression ''if isPostgresql config.services.maubot.settings.database then "default" else null'';
-                    description = ''
-                      The connection URL for plugin database. See [example config](https://github.com/maubot/maubot/blob/master/maubot/example-config.yaml) for exact format.
-                    '';
-                  };
+                postgres = lib.mkOption {
+                  type = types.nullOr types.str;
+                  default = if isPostgresql cfg.settings.database then "default" else null;
+                  defaultText = lib.literalExpression ''if isPostgresql config.services.maubot.settings.database then "default" else null'';
+                  description = ''
+                    The connection URL for plugin database. See [example config](https://github.com/maubot/maubot/blob/master/maubot/example-config.yaml) for exact format.
+                  '';
+                };
 
-                  postgres_max_conns_per_plugin = lib.mkOption {
-                    type = types.nullOr types.int;
-                    default = 3;
-                    description = ''
-                      Maximum number of connections per plugin instance.
-                    '';
-                  };
+                postgres_max_conns_per_plugin = lib.mkOption {
+                  type = types.nullOr types.int;
+                  default = 3;
+                  description = ''
+                    Maximum number of connections per plugin instance.
+                  '';
+                };
 
-                  postgres_opts = lib.mkOption {
-                    type = types.attrs;
-                    default = { };
-                    description = ''
-                      Overrides for the default database_opts when using a non-default postgres connection URL.
-                    '';
-                  };
+                postgres_opts = lib.mkOption {
+                  type = types.attrs;
+                  default = { };
+                  description = ''
+                    Overrides for the default database_opts when using a non-default postgres connection URL.
+                  '';
+                };
+              };
+            };
+          };
+
+          server = lib.mkOption {
+            default = { };
+            description = "Listener config";
+            type = types.submodule {
+              options = {
+                hostname = lib.mkOption {
+                  type = types.str;
+                  default = "127.0.0.1";
+                  description = ''
+                    The IP to listen on
+                  '';
+                };
+                port = lib.mkOption {
+                  type = types.port;
+                  default = 29316;
+                  description = ''
+                    The port to listen on
+                  '';
+                };
+                public_url = lib.mkOption {
+                  type = types.str;
+                  default = "http://${cfg.settings.server.hostname}:${toString cfg.settings.server.port}";
+                  defaultText = lib.literalExpression ''"http://''${config.services.maubot.settings.server.hostname}:''${toString config.services.maubot.settings.server.port}"'';
+                  description = ''
+                    Public base URL where the server is visible.
+                  '';
+                };
+                ui_base_path = lib.mkOption {
+                  type = types.str;
+                  default = "/_matrix/maubot";
+                  description = ''
+                    The base path for the UI.
+                  '';
+                };
+                plugin_base_path = lib.mkOption {
+                  type = types.str;
+                  default = "${config.services.maubot.settings.server.ui_base_path}/plugin/";
+                  defaultText = lib.literalExpression ''
+                    "''${config.services.maubot.settings.server.ui_base_path}/plugin/"
+                  '';
+                  description = ''
+                    The base path for plugin endpoints. The instance ID will be appended directly.
+                  '';
+                };
+                override_resource_path = lib.mkOption {
+                  type = types.nullOr types.str;
+                  default = null;
+                  description = ''
+                    Override path from where to load UI resources.
+                  '';
                 };
               };
             };
+          };
 
-            server = lib.mkOption {
-              default = { };
-              description = "Listener config";
-              type = types.submodule {
+          homeservers = lib.mkOption {
+            type = types.attrsOf (
+              types.submodule {
                 options = {
-                  hostname = lib.mkOption {
-                    type = types.str;
-                    default = "127.0.0.1";
-                    description = ''
-                      The IP to listen on
-                    '';
-                  };
-                  port = lib.mkOption {
-                    type = types.port;
-                    default = 29316;
-                    description = ''
-                      The port to listen on
-                    '';
-                  };
-                  public_url = lib.mkOption {
+                  url = lib.mkOption {
                     type = types.str;
-                    default = "http://${cfg.settings.server.hostname}:${toString cfg.settings.server.port}";
-                    defaultText = lib.literalExpression ''"http://''${config.services.maubot.settings.server.hostname}:''${toString config.services.maubot.settings.server.port}"'';
                     description = ''
-                      Public base URL where the server is visible.
-                    '';
-                  };
-                  ui_base_path = lib.mkOption {
-                    type = types.str;
-                    default = "/_matrix/maubot";
-                    description = ''
-                      The base path for the UI.
-                    '';
-                  };
-                  plugin_base_path = lib.mkOption {
-                    type = types.str;
-                    default = "${config.services.maubot.settings.server.ui_base_path}/plugin/";
-                    defaultText = lib.literalExpression ''
-                      "''${config.services.maubot.settings.server.ui_base_path}/plugin/"
-                    '';
-                    description = ''
-                      The base path for plugin endpoints. The instance ID will be appended directly.
-                    '';
-                  };
-                  override_resource_path = lib.mkOption {
-                    type = types.nullOr types.str;
-                    default = null;
-                    description = ''
-                      Override path from where to load UI resources.
+                      Client-server API URL
                     '';
                   };
                 };
+              }
+            );
+            default = {
+              "matrix.org" = {
+                url = "https://matrix-client.matrix.org";
               };
             };
+            description = ''
+              Known homeservers. This is required for the `mbc auth` command and also allows more convenient access from the management UI.
+              If you want to specify registration secrets, pass this via extraConfigFile instead.
+            '';
+          };
 
-            homeservers = lib.mkOption {
-              type = types.attrsOf (
-                types.submodule {
-                  options = {
-                    url = lib.mkOption {
-                      type = types.str;
-                      description = ''
-                        Client-server API URL
-                      '';
-                    };
-                  };
-                }
-              );
-              default = {
-                "matrix.org" = {
-                  url = "https://matrix-client.matrix.org";
-                };
-              };
-              description = ''
-                Known homeservers. This is required for the `mbc auth` command and also allows more convenient access from the management UI.
-                If you want to specify registration secrets, pass this via extraConfigFile instead.
-              '';
+          admins = lib.mkOption {
+            type = types.attrsOf types.str;
+            default = {
+              root = "";
             };
+            description = ''
+              List of administrator users. Plaintext passwords will be bcrypted on startup. Set empty password
+              to prevent normal login. Root is a special user that can't have a password and will always exist.
+            '';
+          };
 
-            admins = lib.mkOption {
-              type = types.attrsOf types.str;
-              default = {
-                root = "";
-              };
-              description = ''
-                List of administrator users. Plaintext passwords will be bcrypted on startup. Set empty password
-                to prevent normal login. Root is a special user that can't have a password and will always exist.
-              '';
+          api_features = lib.mkOption {
+            type = types.attrsOf types.bool;
+            default = {
+              login = true;
+              plugin = true;
+              plugin_upload = true;
+              instance = true;
+              instance_database = true;
+              client = true;
+              client_proxy = true;
+              client_auth = true;
+              dev_open = true;
+              log = true;
             };
+            description = ''
+              API feature switches.
+            '';
+          };
 
-            api_features = lib.mkOption {
-              type = types.attrsOf types.bool;
-              default = {
-                login = true;
-                plugin = true;
-                plugin_upload = true;
-                instance = true;
-                instance_database = true;
-                client = true;
-                client_proxy = true;
-                client_auth = true;
-                dev_open = true;
-                log = true;
+          logging = lib.mkOption {
+            type = types.attrs;
+            description = ''
+              Python logging configuration. See [section 16.7.2 of the Python
+              documentation](https://docs.python.org/3.6/library/logging.config.html#configuration-dictionary-schema)
+              for more info.
+            '';
+            default = {
+              version = 1;
+              formatters = {
+                colored = {
+                  "()" = "maubot.lib.color_log.ColorFormatter";
+                  format = "[%(asctime)s] [%(levelname)s@%(name)s] %(message)s";
+                };
+                normal = {
+                  format = "[%(asctime)s] [%(levelname)s@%(name)s] %(message)s";
+                };
               };
-              description = ''
-                API feature switches.
-              '';
-            };
-
-            logging = lib.mkOption {
-              type = types.attrs;
-              description = ''
-                Python logging configuration. See [section 16.7.2 of the Python
-                documentation](https://docs.python.org/3.6/library/logging.config.html#configuration-dictionary-schema)
-                for more info.
-              '';
-              default = {
-                version = 1;
-                formatters = {
-                  colored = {
-                    "()" = "maubot.lib.color_log.ColorFormatter";
-                    format = "[%(asctime)s] [%(levelname)s@%(name)s] %(message)s";
-                  };
-                  normal = {
-                    format = "[%(asctime)s] [%(levelname)s@%(name)s] %(message)s";
-                  };
+              handlers = {
+                file = {
+                  class = "logging.handlers.RotatingFileHandler";
+                  formatter = "normal";
+                  filename = "./maubot.log";
+                  maxBytes = 10485760;
+                  backupCount = 10;
                 };
-                handlers = {
-                  file = {
-                    class = "logging.handlers.RotatingFileHandler";
-                    formatter = "normal";
-                    filename = "./maubot.log";
-                    maxBytes = 10485760;
-                    backupCount = 10;
-                  };
-                  console = {
-                    class = "logging.StreamHandler";
-                    formatter = "colored";
-                  };
+                console = {
+                  class = "logging.StreamHandler";
+                  formatter = "colored";
                 };
-                loggers = {
-                  maubot = {
-                    level = "DEBUG";
-                  };
-                  mau = {
-                    level = "DEBUG";
-                  };
-                  aiohttp = {
-                    level = "INFO";
-                  };
+              };
+              loggers = {
+                maubot = {
+                  level = "DEBUG";
                 };
-                root = {
+                mau = {
                   level = "DEBUG";
-                  handlers = [
-                    "file"
-                    "console"
-                  ];
+                };
+                aiohttp = {
+                  level = "INFO";
                 };
               };
+              root = {
+                level = "DEBUG";
+                handlers = [
+                  "file"
+                  "console"
+                ];
+              };
             };
           };
         };
+      };
     };
   };
 
diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
index 69aaaa8a83d8..afa1d5305e38 100644
--- a/nixos/modules/services/matrix/synapse.nix
+++ b/nixos/modules/services/matrix/synapse.nix
@@ -123,7 +123,7 @@ let
     logName:
     format.generate "synapse-log-${logName}.yaml" (
       lib.attrsets.recursiveUpdate cfg.log (
-       lib.optionalAttrs (cfg.log ? handlers.journal) {
+        lib.optionalAttrs (cfg.log ? handlers.journal) {
           handlers.journal = cfg.log.handlers.journal // {
             SYSLOG_IDENTIFIER = logName;
           };
@@ -162,8 +162,16 @@ in
     '')
 
     # options that don't exist in synapse anymore
-    (lib.mkRemovedOptionModule [ "services" "matrix-synapse" "bind_host" ] "Use listener settings instead.")
-    (lib.mkRemovedOptionModule [ "services" "matrix-synapse" "bind_port" ] "Use listener settings instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "matrix-synapse"
+      "bind_host"
+    ] "Use listener settings instead.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "matrix-synapse"
+      "bind_port"
+    ] "Use listener settings instead.")
     (lib.mkRemovedOptionModule [ "services" "matrix-synapse" "expire_access_tokens" ] "")
     (lib.mkRemovedOptionModule [
       "services"
@@ -229,7 +237,11 @@ in
       "enable_registration"
     ] "Use settings.enable_registration instead")
     (lib.mkRemovedOptionModule [ "services" "matrix-synapse" "extraConfig" ] "Use settings instead.")
-    (lib.mkRemovedOptionModule [ "services" "matrix-synapse" "listeners" ] "Use settings.listeners instead")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "matrix-synapse"
+      "listeners"
+    ] "Use settings.listeners instead")
     (lib.mkRemovedOptionModule [
       "services"
       "matrix-synapse"
@@ -286,7 +298,11 @@ in
       "matrix-synapse"
       "turn_shared_secret"
     ] "Use settings.turn_shared_secret instead")
-    (lib.mkRemovedOptionModule [ "services" "matrix-synapse" "turn_uris" ] "Use settings.turn_uris instead")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "matrix-synapse"
+      "turn_uris"
+    ] "Use settings.turn_uris instead")
     (lib.mkRemovedOptionModule [
       "services"
       "matrix-synapse"
@@ -770,446 +786,445 @@ in
 
             Secrets should be passed in by using the `extraConfigFiles` option.
           '';
-          type =
-            types.submodule {
-              freeformType = format.type;
-              options = {
-                # This is a reduced set of popular options and defaults
-                # Do not add every available option here, they can be specified
-                # by the user at their own discretion. This is a freeform type!
-
-                server_name = lib.mkOption {
-                  type = types.str;
-                  example = "example.com";
-                  default = config.networking.hostName;
-                  defaultText = lib.literalExpression "config.networking.hostName";
-                  description = ''
-                    The domain name of the server, withlib.optional explicit port.
-                    This is used by remote servers to look up the server address.
-                    This is also the last part of your UserID.
-
-                    The server_name cannot be changed later so it is important to configure this correctly before you start Synapse.
-                  '';
-                };
+          type = types.submodule {
+            freeformType = format.type;
+            options = {
+              # This is a reduced set of popular options and defaults
+              # Do not add every available option here, they can be specified
+              # by the user at their own discretion. This is a freeform type!
+
+              server_name = lib.mkOption {
+                type = types.str;
+                example = "example.com";
+                default = config.networking.hostName;
+                defaultText = lib.literalExpression "config.networking.hostName";
+                description = ''
+                  The domain name of the server, withlib.optional explicit port.
+                  This is used by remote servers to look up the server address.
+                  This is also the last part of your UserID.
 
-                enable_registration = lib.mkOption {
-                  type = types.bool;
-                  default = false;
-                  description = ''
-                    Enable registration for new users.
-                  '';
-                };
+                  The server_name cannot be changed later so it is important to configure this correctly before you start Synapse.
+                '';
+              };
 
-                registration_shared_secret = lib.mkOption {
-                  type = types.nullOr types.str;
-                  default = null;
-                  description = ''
-                    If set, allows registration by anyone who also has the shared
-                    secret, even if registration is otherwise disabled.
+              enable_registration = lib.mkOption {
+                type = types.bool;
+                default = false;
+                description = ''
+                  Enable registration for new users.
+                '';
+              };
 
-                    Secrets should be passed in via `extraConfigFiles`!
-                  '';
-                };
+              registration_shared_secret = lib.mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                description = ''
+                  If set, allows registration by anyone who also has the shared
+                  secret, even if registration is otherwise disabled.
 
-                macaroon_secret_key = lib.mkOption {
-                  type = types.nullOr types.str;
-                  default = null;
-                  description = ''
-                    Secret key for authentication tokens. If none is specified,
-                    the registration_shared_secret is used, if one is given; otherwise,
-                    a secret key is derived from the signing key.
+                  Secrets should be passed in via `extraConfigFiles`!
+                '';
+              };
 
-                    Secrets should be passed in via `extraConfigFiles`!
-                  '';
-                };
+              macaroon_secret_key = lib.mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                description = ''
+                  Secret key for authentication tokens. If none is specified,
+                  the registration_shared_secret is used, if one is given; otherwise,
+                  a secret key is derived from the signing key.
 
-                enable_metrics = lib.mkOption {
-                  type = types.bool;
-                  default = false;
-                  description = ''
-                    Enable collection and rendering of performance metrics
-                  '';
-                };
+                  Secrets should be passed in via `extraConfigFiles`!
+                '';
+              };
 
-                report_stats = lib.mkOption {
-                  type = types.bool;
-                  default = false;
-                  description = ''
-                    Whether or not to report anonymized homeserver usage statistics.
-                  '';
-                };
+              enable_metrics = lib.mkOption {
+                type = types.bool;
+                default = false;
+                description = ''
+                  Enable collection and rendering of performance metrics
+                '';
+              };
 
-                signing_key_path = lib.mkOption {
-                  type = types.path;
-                  default = "${cfg.dataDir}/homeserver.signing.key";
-                  description = ''
-                    Path to the signing key to sign messages with.
-                  '';
-                };
+              report_stats = lib.mkOption {
+                type = types.bool;
+                default = false;
+                description = ''
+                  Whether or not to report anonymized homeserver usage statistics.
+                '';
+              };
 
-                pid_file = lib.mkOption {
-                  type = types.path;
-                  default = "/run/matrix-synapse.pid";
-                  readOnly = true;
-                  description = ''
-                    The file to store the PID in.
-                  '';
-                };
+              signing_key_path = lib.mkOption {
+                type = types.path;
+                default = "${cfg.dataDir}/homeserver.signing.key";
+                description = ''
+                  Path to the signing key to sign messages with.
+                '';
+              };
 
-                log_config = lib.mkOption {
-                  type = types.path;
-                  default = genLogConfigFile "synapse";
-                  defaultText = logConfigText "synapse";
-                  description = ''
-                    The file that holds the logging configuration.
-                  '';
-                };
+              pid_file = lib.mkOption {
+                type = types.path;
+                default = "/run/matrix-synapse.pid";
+                readOnly = true;
+                description = ''
+                  The file to store the PID in.
+                '';
+              };
 
-                media_store_path = lib.mkOption {
-                  type = types.path;
-                  default =
-                    if lib.versionAtLeast config.system.stateVersion "22.05" then
-                      "${cfg.dataDir}/media_store"
-                    else
-                      "${cfg.dataDir}/media";
-                  defaultText = "${cfg.dataDir}/media_store for when system.stateVersion is at least 22.05, ${cfg.dataDir}/media when lower than 22.05";
-                  description = ''
-                    Directory where uploaded images and attachments are stored.
-                  '';
-                };
+              log_config = lib.mkOption {
+                type = types.path;
+                default = genLogConfigFile "synapse";
+                defaultText = logConfigText "synapse";
+                description = ''
+                  The file that holds the logging configuration.
+                '';
+              };
 
-                public_baseurl = lib.mkOption {
-                  type = types.nullOr types.str;
-                  default = null;
-                  example = "https://example.com:8448/";
-                  description = ''
-                    The public-facing base URL for the client API (not including _matrix/...)
-                  '';
-                };
+              media_store_path = lib.mkOption {
+                type = types.path;
+                default =
+                  if lib.versionAtLeast config.system.stateVersion "22.05" then
+                    "${cfg.dataDir}/media_store"
+                  else
+                    "${cfg.dataDir}/media";
+                defaultText = "${cfg.dataDir}/media_store for when system.stateVersion is at least 22.05, ${cfg.dataDir}/media when lower than 22.05";
+                description = ''
+                  Directory where uploaded images and attachments are stored.
+                '';
+              };
 
-                tls_certificate_path = lib.mkOption {
-                  type = types.nullOr types.str;
-                  default = null;
-                  example = "/var/lib/acme/example.com/fullchain.pem";
-                  description = ''
-                    PEM encoded X509 certificate for TLS.
-                    You can replace the self-signed certificate that synapse
-                    autogenerates on launch with your own SSL certificate + key pair
-                    if you like.  Any required intermediary certificates can be
-                    appended after the primary certificate in hierarchical order.
-                  '';
-                };
+              public_baseurl = lib.mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "https://example.com:8448/";
+                description = ''
+                  The public-facing base URL for the client API (not including _matrix/...)
+                '';
+              };
 
-                tls_private_key_path = lib.mkOption {
-                  type = types.nullOr types.str;
-                  default = null;
-                  example = "/var/lib/acme/example.com/key.pem";
-                  description = ''
-                    PEM encoded private key for TLS. Specify null if synapse is not
-                    speaking TLS directly.
-                  '';
-                };
+              tls_certificate_path = lib.mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "/var/lib/acme/example.com/fullchain.pem";
+                description = ''
+                  PEM encoded X509 certificate for TLS.
+                  You can replace the self-signed certificate that synapse
+                  autogenerates on launch with your own SSL certificate + key pair
+                  if you like.  Any required intermediary certificates can be
+                  appended after the primary certificate in hierarchical order.
+                '';
+              };
 
-                presence.enabled = lib.mkOption {
-                  type = types.bool;
-                  default = true;
-                  example = false;
-                  description = ''
-                    Whether to enable presence tracking.
+              tls_private_key_path = lib.mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "/var/lib/acme/example.com/key.pem";
+                description = ''
+                  PEM encoded private key for TLS. Specify null if synapse is not
+                  speaking TLS directly.
+                '';
+              };
 
-                    Presence tracking allows users to see the state (e.g online/offline)
-                    of other local and remote users.
-                  '';
-                };
+              presence.enabled = lib.mkOption {
+                type = types.bool;
+                default = true;
+                example = false;
+                description = ''
+                  Whether to enable presence tracking.
 
-                listeners = lib.mkOption {
-                  type = types.listOf (listenerType false);
-                  default = [
-                    {
-                      port = 8008;
-                      bind_addresses = [ "127.0.0.1" ];
-                      type = "http";
-                      tls = false;
-                      x_forwarded = true;
-                      resources = [
-                        {
-                          names = [ "client" ];
-                          compress = true;
-                        }
-                        {
-                          names = [ "federation" ];
-                          compress = false;
-                        }
-                      ];
-                    }
-                  ]
-                  ++ lib.optional hasWorkers {
-                    path = "/run/matrix-synapse/main_replication.sock";
+                  Presence tracking allows users to see the state (e.g online/offline)
+                  of other local and remote users.
+                '';
+              };
+
+              listeners = lib.mkOption {
+                type = types.listOf (listenerType false);
+                default = [
+                  {
+                    port = 8008;
+                    bind_addresses = [ "127.0.0.1" ];
                     type = "http";
+                    tls = false;
+                    x_forwarded = true;
                     resources = [
                       {
-                        names = [ "replication" ];
+                        names = [ "client" ];
+                        compress = true;
+                      }
+                      {
+                        names = [ "federation" ];
                         compress = false;
                       }
                     ];
-                  };
-                  description = ''
-                    List of ports that Synapse should listen on, their purpose and their configuration.
-
-                    By default, synapse will be configured for client and federation traffic on port 8008, and
-                    use a UNIX domain socket for worker replication. See [`services.matrix-synapse.workers`](#opt-services.matrix-synapse.workers)
-                    for more details.
-                  '';
-                };
-
-                database.name = lib.mkOption {
-                  type = types.enum [
-                    "sqlite3"
-                    "psycopg2"
-                  ];
-                  default = if lib.versionAtLeast config.system.stateVersion "18.03" then "psycopg2" else "sqlite3";
-                  defaultText = lib.literalExpression ''
-                    if versionAtLeast config.system.stateVersion "18.03"
-                    then "psycopg2"
-                    else "sqlite3"
-                  '';
-                  description = ''
-                    The database engine name. Can be sqlite3 or psycopg2.
-                  '';
-                };
-
-                database.args.database = lib.mkOption {
-                  type = types.str;
-                  default =
+                  }
+                ]
+                ++ lib.optional hasWorkers {
+                  path = "/run/matrix-synapse/main_replication.sock";
+                  type = "http";
+                  resources = [
                     {
-                      sqlite3 = "${cfg.dataDir}/homeserver.db";
-                      psycopg2 = "matrix-synapse";
+                      names = [ "replication" ];
+                      compress = false;
                     }
-                    .${cfg.settings.database.name};
-                  defaultText = lib.literalExpression ''
-                    {
-                      sqlite3 = "''${${options.services.matrix-synapse.dataDir}}/homeserver.db";
-                      psycopg2 = "matrix-synapse";
-                    }.''${${options.services.matrix-synapse.settings}.database.name};
-                  '';
-                  description = ''
-                    Name of the database when using the psycopg2 backend,
-                    path to the database location when using sqlite3.
-                  '';
+                  ];
                 };
+                description = ''
+                  List of ports that Synapse should listen on, their purpose and their configuration.
 
-                database.args.user = lib.mkOption {
-                  type = types.nullOr types.str;
-                  default =
-                    {
-                      sqlite3 = null;
-                      psycopg2 = "matrix-synapse";
-                    }
-                    .${cfg.settings.database.name};
-                  defaultText = lib.literalExpression ''
-                    {
-                      sqlite3 = null;
-                      psycopg2 = "matrix-synapse";
-                    }.''${cfg.settings.database.name};
-                  '';
-                  description = ''
-                    Username to connect with psycopg2, set to null
-                    when using sqlite3.
-                  '';
-                };
+                  By default, synapse will be configured for client and federation traffic on port 8008, and
+                  use a UNIX domain socket for worker replication. See [`services.matrix-synapse.workers`](#opt-services.matrix-synapse.workers)
+                  for more details.
+                '';
+              };
 
-                url_preview_enabled = lib.mkOption {
-                  type = types.bool;
-                  default = true;
-                  example = false;
-                  description = ''
-                    Is the preview URL API enabled?  If enabled, you *must* specify an
-                    explicit url_preview_ip_range_blacklist of IPs that the spider is
-                    denied from accessing.
-                  '';
-                };
+              database.name = lib.mkOption {
+                type = types.enum [
+                  "sqlite3"
+                  "psycopg2"
+                ];
+                default = if lib.versionAtLeast config.system.stateVersion "18.03" then "psycopg2" else "sqlite3";
+                defaultText = lib.literalExpression ''
+                  if versionAtLeast config.system.stateVersion "18.03"
+                  then "psycopg2"
+                  else "sqlite3"
+                '';
+                description = ''
+                  The database engine name. Can be sqlite3 or psycopg2.
+                '';
+              };
 
-                url_preview_ip_range_blacklist = lib.mkOption {
-                  type = types.listOf types.str;
-                  default = [
-                    "10.0.0.0/8"
-                    "100.64.0.0/10"
-                    "127.0.0.0/8"
-                    "169.254.0.0/16"
-                    "172.16.0.0/12"
-                    "192.0.0.0/24"
-                    "192.0.2.0/24"
-                    "192.168.0.0/16"
-                    "192.88.99.0/24"
-                    "198.18.0.0/15"
-                    "198.51.100.0/24"
-                    "2001:db8::/32"
-                    "203.0.113.0/24"
-                    "224.0.0.0/4"
-                    "::1/128"
-                    "fc00::/7"
-                    "fe80::/10"
-                    "fec0::/10"
-                    "ff00::/8"
-                  ];
-                  description = ''
-                    List of IP address CIDR ranges that the URL preview spider is denied
-                    from accessing.
-                  '';
-                };
+              database.args.database = lib.mkOption {
+                type = types.str;
+                default =
+                  {
+                    sqlite3 = "${cfg.dataDir}/homeserver.db";
+                    psycopg2 = "matrix-synapse";
+                  }
+                  .${cfg.settings.database.name};
+                defaultText = lib.literalExpression ''
+                  {
+                    sqlite3 = "''${${options.services.matrix-synapse.dataDir}}/homeserver.db";
+                    psycopg2 = "matrix-synapse";
+                  }.''${${options.services.matrix-synapse.settings}.database.name};
+                '';
+                description = ''
+                  Name of the database when using the psycopg2 backend,
+                  path to the database location when using sqlite3.
+                '';
+              };
 
-                url_preview_ip_range_whitelist = lib.mkOption {
-                  type = types.listOf types.str;
-                  default = [ ];
-                  description = ''
-                    List of IP address CIDR ranges that the URL preview spider is allowed
-                    to access even if they are specified in url_preview_ip_range_blacklist.
-                  '';
-                };
+              database.args.user = lib.mkOption {
+                type = types.nullOr types.str;
+                default =
+                  {
+                    sqlite3 = null;
+                    psycopg2 = "matrix-synapse";
+                  }
+                  .${cfg.settings.database.name};
+                defaultText = lib.literalExpression ''
+                  {
+                    sqlite3 = null;
+                    psycopg2 = "matrix-synapse";
+                  }.''${cfg.settings.database.name};
+                '';
+                description = ''
+                  Username to connect with psycopg2, set to null
+                  when using sqlite3.
+                '';
+              };
 
-                url_preview_url_blacklist = lib.mkOption {
-                  # FIXME revert to just `listOf (attrsOf str)` after some time(tm).
-                  type = types.listOf (
-                    types.coercedTo types.str (lib.const (throw ''
-                      Setting `config.services.matrix-synapse.settings.url_preview_url_blacklist`
-                      to a list of strings has never worked. Due to a bug, this was the type accepted
-                      by the module, but in practice it broke on runtime and as a result, no URL
-                      preview worked anywhere if this was set.
-
-                      See https://element-hq.github.io/synapse/latest/usage/configuration/config_documentation.html#url_preview_url_blacklist
-                      on how to configure it properly.
-                    '')) (types.attrsOf types.str)
-                  );
-                  default = [ ];
-                  example = lib.literalExpression ''
-                    [
-                      { scheme = "http"; } # no http previews
-                      { netloc = "www.acme.com"; path = "/foo"; } # block http(s)://www.acme.com/foo
-                    ]
-                  '';
-                  description = ''
-                    Optional list of URL matches that the URL preview spider is
-                    denied from accessing.
-                  '';
-                };
+              url_preview_enabled = lib.mkOption {
+                type = types.bool;
+                default = true;
+                example = false;
+                description = ''
+                  Is the preview URL API enabled?  If enabled, you *must* specify an
+                  explicit url_preview_ip_range_blacklist of IPs that the spider is
+                  denied from accessing.
+                '';
+              };
 
-                max_upload_size = lib.mkOption {
-                  type = types.str;
-                  default = "50M";
-                  example = "100M";
-                  description = ''
-                    The largest allowed upload size in bytes
-                  '';
-                };
+              url_preview_ip_range_blacklist = lib.mkOption {
+                type = types.listOf types.str;
+                default = [
+                  "10.0.0.0/8"
+                  "100.64.0.0/10"
+                  "127.0.0.0/8"
+                  "169.254.0.0/16"
+                  "172.16.0.0/12"
+                  "192.0.0.0/24"
+                  "192.0.2.0/24"
+                  "192.168.0.0/16"
+                  "192.88.99.0/24"
+                  "198.18.0.0/15"
+                  "198.51.100.0/24"
+                  "2001:db8::/32"
+                  "203.0.113.0/24"
+                  "224.0.0.0/4"
+                  "::1/128"
+                  "fc00::/7"
+                  "fe80::/10"
+                  "fec0::/10"
+                  "ff00::/8"
+                ];
+                description = ''
+                  List of IP address CIDR ranges that the URL preview spider is denied
+                  from accessing.
+                '';
+              };
 
-                max_image_pixels = lib.mkOption {
-                  type = types.str;
-                  default = "32M";
-                  example = "64M";
-                  description = ''
-                    Maximum number of pixels that will be thumbnailed
-                  '';
-                };
+              url_preview_ip_range_whitelist = lib.mkOption {
+                type = types.listOf types.str;
+                default = [ ];
+                description = ''
+                  List of IP address CIDR ranges that the URL preview spider is allowed
+                  to access even if they are specified in url_preview_ip_range_blacklist.
+                '';
+              };
 
-                dynamic_thumbnails = lib.mkOption {
-                  type = types.bool;
-                  default = false;
-                  example = true;
-                  description = ''
-                    Whether to generate new thumbnails on the fly to precisely match
-                    the resolution requested by the client. If true then whenever
-                    a new resolution is requested by the client the server will
-                    generate a new thumbnail. If false the server will pick a thumbnail
-                    from a precalculated list.
-                  '';
-                };
+              url_preview_url_blacklist = lib.mkOption {
+                # FIXME revert to just `listOf (attrsOf str)` after some time(tm).
+                type = types.listOf (
+                  types.coercedTo types.str (lib.const (throw ''
+                    Setting `config.services.matrix-synapse.settings.url_preview_url_blacklist`
+                    to a list of strings has never worked. Due to a bug, this was the type accepted
+                    by the module, but in practice it broke on runtime and as a result, no URL
+                    preview worked anywhere if this was set.
+
+                    See https://element-hq.github.io/synapse/latest/usage/configuration/config_documentation.html#url_preview_url_blacklist
+                    on how to configure it properly.
+                  '')) (types.attrsOf types.str)
+                );
+                default = [ ];
+                example = lib.literalExpression ''
+                  [
+                    { scheme = "http"; } # no http previews
+                    { netloc = "www.acme.com"; path = "/foo"; } # block http(s)://www.acme.com/foo
+                  ]
+                '';
+                description = ''
+                  Optional list of URL matches that the URL preview spider is
+                  denied from accessing.
+                '';
+              };
 
-                turn_uris = lib.mkOption {
-                  type = types.listOf types.str;
-                  default = [ ];
-                  example = [
-                    "turn:turn.example.com:3487?transport=udp"
-                    "turn:turn.example.com:3487?transport=tcp"
-                    "turns:turn.example.com:5349?transport=udp"
-                    "turns:turn.example.com:5349?transport=tcp"
-                  ];
-                  description = ''
-                    The public URIs of the TURN server to give to clients
-                  '';
-                };
-                turn_shared_secret = lib.mkOption {
-                  type = types.str;
-                  default = "";
-                  example = lib.literalExpression ''
-                    config.services.coturn.static-auth-secret
-                  '';
-                  description = ''
-                    The shared secret used to compute passwords for the TURN server.
+              max_upload_size = lib.mkOption {
+                type = types.str;
+                default = "50M";
+                example = "100M";
+                description = ''
+                  The largest allowed upload size in bytes
+                '';
+              };
 
-                    Secrets should be passed in via `extraConfigFiles`!
-                  '';
-                };
+              max_image_pixels = lib.mkOption {
+                type = types.str;
+                default = "32M";
+                example = "64M";
+                description = ''
+                  Maximum number of pixels that will be thumbnailed
+                '';
+              };
 
-                trusted_key_servers = lib.mkOption {
-                  type = types.listOf (
-                    types.submodule {
-                      freeformType = format.type;
-                      options = {
-                        server_name = lib.mkOption {
-                          type = types.str;
-                          example = "matrix.org";
-                          description = ''
-                            Hostname of the trusted server.
-                          '';
-                        };
-                      };
-                    }
-                  );
-                  default = [
-                    {
-                      server_name = "matrix.org";
-                      verify_keys = {
-                        "ed25519:auto" = "Noi6WqcDj0QmPxCNQqgezwTlBKrfqehY1u2FyWP9uYw";
-                      };
-                    }
-                  ];
-                  description = ''
-                    The trusted servers to download signing keys from.
-                  '';
-                };
+              dynamic_thumbnails = lib.mkOption {
+                type = types.bool;
+                default = false;
+                example = true;
+                description = ''
+                  Whether to generate new thumbnails on the fly to precisely match
+                  the resolution requested by the client. If true then whenever
+                  a new resolution is requested by the client the server will
+                  generate a new thumbnail. If false the server will pick a thumbnail
+                  from a precalculated list.
+                '';
+              };
 
-                app_service_config_files = lib.mkOption {
-                  type = types.listOf types.path;
-                  default = [ ];
-                  description = ''
-                    A list of application service config file to use
-                  '';
-                };
+              turn_uris = lib.mkOption {
+                type = types.listOf types.str;
+                default = [ ];
+                example = [
+                  "turn:turn.example.com:3487?transport=udp"
+                  "turn:turn.example.com:3487?transport=tcp"
+                  "turns:turn.example.com:5349?transport=udp"
+                  "turns:turn.example.com:5349?transport=tcp"
+                ];
+                description = ''
+                  The public URIs of the TURN server to give to clients
+                '';
+              };
+              turn_shared_secret = lib.mkOption {
+                type = types.str;
+                default = "";
+                example = lib.literalExpression ''
+                  config.services.coturn.static-auth-secret
+                '';
+                description = ''
+                  The shared secret used to compute passwords for the TURN server.
+
+                  Secrets should be passed in via `extraConfigFiles`!
+                '';
+              };
 
-                redis = lib.mkOption {
-                  type = types.submodule {
+              trusted_key_servers = lib.mkOption {
+                type = types.listOf (
+                  types.submodule {
                     freeformType = format.type;
                     options = {
-                      enabled = lib.mkOption {
-                        type = types.bool;
-                        default = false;
+                      server_name = lib.mkOption {
+                        type = types.str;
+                        example = "matrix.org";
                         description = ''
-                          Whether to use redis support
+                          Hostname of the trusted server.
                         '';
                       };
                     };
-                  };
-                  default = { };
-                  description = ''
-                    Redis configuration for synapse.
+                  }
+                );
+                default = [
+                  {
+                    server_name = "matrix.org";
+                    verify_keys = {
+                      "ed25519:auto" = "Noi6WqcDj0QmPxCNQqgezwTlBKrfqehY1u2FyWP9uYw";
+                    };
+                  }
+                ];
+                description = ''
+                  The trusted servers to download signing keys from.
+                '';
+              };
 
-                    See the
-                    [upstream documentation](https://github.com/element-hq/synapse/blob/v${pkgs.matrix-synapse-unwrapped.version}/docs/usage/configuration/config_documentation.md#redis)
-                    for available options.
-                  '';
+              app_service_config_files = lib.mkOption {
+                type = types.listOf types.path;
+                default = [ ];
+                description = ''
+                  A list of application service config file to use
+                '';
+              };
+
+              redis = lib.mkOption {
+                type = types.submodule {
+                  freeformType = format.type;
+                  options = {
+                    enabled = lib.mkOption {
+                      type = types.bool;
+                      default = false;
+                      description = ''
+                        Whether to use redis support
+                      '';
+                    };
+                  };
                 };
+                default = { };
+                description = ''
+                  Redis configuration for synapse.
+
+                  See the
+                  [upstream documentation](https://github.com/element-hq/synapse/blob/v${pkgs.matrix-synapse-unwrapped.version}/docs/usage/configuration/config_documentation.md#redis)
+                  for available options.
+                '';
               };
             };
+          };
         };
 
         workers = lib.mkOption {
@@ -1442,7 +1457,7 @@ in
     systemd.targets.matrix-synapse = lib.mkIf hasWorkers {
       description = "Synapse Matrix parent target";
       wants = [ "network-online.target" ];
-      after = [ "network-online.target" ] ++lib.optional hasLocalPostgresDB "postgresql.target";
+      after = [ "network-online.target" ] ++ lib.optional hasLocalPostgresDB "postgresql.target";
       wantedBy = [ "multi-user.target" ];
     };
 
@@ -1454,17 +1469,17 @@ in
               partOf = [ "matrix-synapse.target" ];
               wantedBy = [ "matrix-synapse.target" ];
               unitConfig.ReloadPropagatedFrom = "matrix-synapse.target";
-              requires =lib.optional hasLocalPostgresDB "postgresql.target";
+              requires = lib.optional hasLocalPostgresDB "postgresql.target";
             }
           else
             {
               wants = [ "network-online.target" ];
-              after = [ "network-online.target" ] ++lib.optional hasLocalPostgresDB "postgresql.target";
-              requires =lib.optional hasLocalPostgresDB "postgresql.target";
+              after = [ "network-online.target" ] ++ lib.optional hasLocalPostgresDB "postgresql.target";
+              requires = lib.optional hasLocalPostgresDB "postgresql.target";
               wantedBy = [ "multi-user.target" ];
             };
         baseServiceConfig = {
-          environment =lib.optionalAttrs (cfg.withJemalloc) {
+          environment = lib.optionalAttrs (cfg.withJemalloc) {
             LD_PRELOAD = "${pkgs.jemalloc}/lib/libjemalloc.so";
             PYTHONMALLOC = "malloc";
           };
