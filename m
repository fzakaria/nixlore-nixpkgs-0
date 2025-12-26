From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud-spreed-signaling: init module
Date: Fri, 26 Dec 2025 10:58:37 +0000
Message-ID: <474302.patch.f784342ba53b@nixpkgs.nixlore.dev>
In-Reply-To: <474302@nixpkgs.nixlore.dev>
References: <474302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474302/commits/f784342ba53baa07c84da4cc03268271bc5387a0
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a nixos module for configuring `pkgs.nextcloud-spreed-signaling`
and running it as a systemd service. This allows setting up a "High
Performance Backend" for use with Nextcloud Talk.

(cherry picked from commit fd676936a36ef7ce4995736decd2f3ac33ac70e9)
---
 doc/release-notes/rl-2511.section.md          |   2 +
 nixos/doc/manual/redirects.json               |   9 +
 nixos/modules/module-list.nix                 |   1 +
 .../networking/nextcloud-spreed-signaling.md  |  64 ++
 .../networking/nextcloud-spreed-signaling.nix | 571 ++++++++++++++++++
 5 files changed, 647 insertions(+)
 create mode 100644 nixos/modules/services/networking/nextcloud-spreed-signaling.md
 create mode 100644 nixos/modules/services/networking/nextcloud-spreed-signaling.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 82ec0a2a4991..0e9e8050da2d 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -382,6 +382,8 @@ and [release notes for v18](https://goteleport.com/docs/changelog/#1800-070325).
 - `neovim` now has support for the `vim.o.exrc` option, the `VIMINIT` environment variable, and sourcing of `sysinit.vim`.
   See the neovim help page [`:help startup`](https://neovim.io/doc/user/starting.html#startup) for more information, as well as [the nixpkgs neovim wrapper documentation](#neovim-custom-configuration).
 
+- The `services.nextcloud-spreed-signaling` NixOS module has been added to facilitate declarative management of a standalone Spreed signaling server ("High Performance Backend" for Nextcloud Talk).
+
 - New hardening flags `strictflexarrays1`, `strictflexarrays3`, `glibcxxassertions`, `libcxxhardeningfast` and `libcxxhardeningextensive` were made available.
 
 - `nix-prefetch-git` now has a `--no-add-path` argument to disable adding the path to the store. This is useful when working with a [read-only store](https://nix.dev/manual/nix/2.28/command-ref/new-cli/nix3-help-stores#store-experimental-local-overlay-store-read-only).
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index e7a60706ecfe..51850427c859 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -722,6 +722,15 @@
   "module-services-nextcloud-maintainer-info": [
     "index.html#module-services-nextcloud-maintainer-info"
   ],
+  "module-services-nextcloud-spreed-signaling": [
+    "index.html#module-services-nextcloud-spreed-signaling"
+  ],
+  "module-services-nextcloud-spreed-signaling-config": [
+    "index.html#module-services-nextcloud-spreed-signaling-config"
+  ],
+  "module-services-nextcloud-spreed-signaling-nats": [
+    "index.html#module-services-nextcloud-spreed-signaling-nats"
+  ],
   "module-services-matomo": [
     "index.html#module-services-matomo"
   ],
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 50323f0dd888..78dbebf46dd9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1279,6 +1279,7 @@
   ./services/networking/networkd-dispatcher.nix
   ./services/networking/networkmanager.nix
   ./services/networking/newt.nix
+  ./services/networking/nextcloud-spreed-signaling.nix
   ./services/networking/nextdns.nix
   ./services/networking/nftables.nix
   ./services/networking/nghttpx/default.nix
diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.md b/nixos/modules/services/networking/nextcloud-spreed-signaling.md
new file mode 100644
index 000000000000..64d7e60e867a
--- /dev/null
+++ b/nixos/modules/services/networking/nextcloud-spreed-signaling.md
@@ -0,0 +1,64 @@
+# Spreed standalone signaling server {#module-services-nextcloud-spreed-signaling}
+
+`pkgs.nextcloud-spreed-signaling` is a standalone signaling server for use with [Nextcloud Talk](https://apps.nextcloud.com/apps/spreed), as a "High Performance Backend".
+The project is situated at <https://github.com/strukturag/nextcloud-spreed-signaling>.
+
+Upstream's documentation for setting up a signaling server can be found at <https://github.com/strukturag/nextcloud-spreed-signaling#setup-of-nextcloud-talk>.
+
+The method of choice for running the signaling server is [`services.nextcloud-spreed-signaling`](#opt-services.nextcloud-spreed-signaling.enable).
+
+To set up `nextcloud-spreed-signaling` as a high performance backend, the following minimal configuration can provide a good starting point:
+
+```nix
+{
+  services.nextcloud-spreed-signaling = {
+    enable = true;
+
+    # optional, recommended by upstream instead of connecting to the signaling server directly
+    # see https://github.com/strukturag/nextcloud-spreed-signaling?tab=readme-ov-file#setup-of-frontend-webserver
+    configureNginx = true;
+    hostName = "talk.mydomain.org";
+
+    backends.nextcloud = {
+      urls = [ "https://cloud.example.com" ];
+      secretFile = "/run/secrets/nextcloud";
+    };
+    settings = {
+      clients = {
+        internalsecretFile = "/run/secrets/internalsecret";
+      };
+      sessions = {
+        hashkeyFile = "/run/secrets/hashkey";
+        blockkeyFile = "/run/secrets/blockkey";
+      };
+      http = {
+        listen = "127.0.0.1:8080";
+      };
+    };
+  };
+
+  # optional, for SSL support
+  services.nginx.virtualHosts."${config.services.nextcloud-spreed-signaling.hostName}" = {
+    enableACME = true;
+    forceSSL = true;
+  };
+}
+```
+
+## NATS {#module-services-nextcloud-spreed-signaling-nats}
+
+By default, `services.nextcloud-spreed-signaling` uses an internal / loopback NATS implementation.
+To connect to an actual NATS backend (e.g. one enabled via `services.nats`), set [`services.nextcloud-spreed-signaling.settings.nats.url`](#opt-services.nextcloud-spreed-signaling.settings.nats.url) to the URL of your NATS backend.
+
+## Configuration & Secrets Management {#module-services-nextcloud-spreed-signaling-config}
+
+Configuration is done declaratively via [`services.nextcloud-spreed-signaling.settings`](#opt-services.nextcloud-spreed-signaling.settings).
+Secrets that are normally embedded into the server config file (e.g. `clients.internalsecret`) can be declared using auxiliary options that take in a file path instead, e.g. [`services.nextcloud-spreed-signaling.settings.clients.internalsecretFile`](#opt-services.nextcloud-spreed-signaling.settings.clients.internalsecretFile).
+On startup, the secrets contained within the files will be substituted in the server's config file.
+
+Backends (Nextcloud installations to be given access permissions) are configured via [`services.nextcloud-spreed-signaling.backends`](#opt-services.nextcloud-spreed-signaling.backends) and will automatically populate the `backend.backends` config entry with the correct values.
+
+Many config options have been adapted to better suit Nix' declarative style, e.g. "comma-separated lists" can be declared using proper Nix lists instead.
+
+Any other attributes that are not explicitly listed as Nix options will be copied into the config verbatim.
+See <https://github.com/strukturag/nextcloud-spreed-signaling/blob/master/server.conf.in> for a comprehensive overview of possible configuration options.
diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.nix b/nixos/modules/services/networking/nextcloud-spreed-signaling.nix
new file mode 100644
index 000000000000..c3aa5448dd19
--- /dev/null
+++ b/nixos/modules/services/networking/nextcloud-spreed-signaling.nix
@@ -0,0 +1,571 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+
+  cfg = config.services.nextcloud-spreed-signaling;
+
+  iniFmt = pkgs.formats.ini { };
+
+  filterSettings =
+    settings: lib.filterAttrsRecursive (n: v: (v != null) && (!(lib.hasSuffix "File" n))) settings;
+
+  finalSettings = filterSettings (cfg.backends // cfg.settings);
+
+  configFile = iniFmt.generate "server.conf" finalSettings;
+
+  mkSecretOptions =
+    {
+      name,
+      description,
+      path,
+      nullable ? false,
+    }:
+    {
+      ${name} = mkOption {
+        type = types.str;
+        internal = true;
+        readOnly = true;
+        default = "#${path}-${name}#";
+      };
+
+      "${name}File" =
+        mkOption {
+          type = if nullable then types.nullOr types.path else types.path;
+          description = ''
+            The path to the file containing the value for `${path}.${name}`.
+
+            ${description}
+          '';
+          example = "/run/secrets/${path}.${name}";
+        }
+        // (lib.optionalAttrs nullable { default = null; });
+    };
+
+  mkManySecretOptions =
+    {
+      options,
+      path,
+      nullable ? false,
+    }:
+    lib.foldlAttrs (
+      acc: name: value:
+      acc
+      // (mkSecretOptions {
+        inherit name path nullable;
+        description = value;
+      })
+    ) { } options;
+
+  # backends are declared alongside other config groups,
+  # so we need to make sure users don't accidentally override their configs,
+  # since backend names can be chosen arbitrarily
+  illegalBackendNames = [
+    "app"
+    "backend"
+    "clients"
+    "continent-overrides"
+    "etcd"
+    "federation"
+    "geoip"
+    "geoip-overrides"
+    "grpc"
+    "http"
+    "https"
+    "mcu"
+    "nats"
+    "sessions"
+    "stats"
+    "tun"
+  ];
+in
+{
+  options.services.nextcloud-spreed-signaling = {
+    enable = lib.mkEnableOption "Spreed standalone signaling server";
+
+    package = lib.mkPackageOption pkgs "nextcloud-spreed-signaling" { };
+
+    stateDir = mkOption {
+      type = types.path;
+      default = "/var/lib/nextcloud-spreed-signaling";
+      description = "Directory used for state & config files.";
+    };
+
+    user = mkOption {
+      type = types.str;
+      default = "nextcloud-spreed-signaling";
+      description = "User account under which to run the Spreed signaling server.";
+    };
+
+    group = mkOption {
+      type = types.str;
+      default = "nextcloud-spreed-signaling";
+      description = "Group under which to run the Spreed signaling server.";
+    };
+
+    hostName = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "talk.mydomain.org";
+      description = ''
+        The host name to bind the nginx virtual host to, if
+        `config.services.nextcloud-spreed-signaling.configureNginx` is set to `true`.
+      '';
+    };
+
+    configureNginx = mkOption {
+      type = types.bool;
+      default = false;
+      example = true;
+      description = ''
+        Whether to set up and configure an nginx virtual host according to upstream's recommendations.
+
+        The virtualHost domain must be specified under `config.services.nextcloud-spreed-signaling.hostName` if this is enabled.
+      '';
+    };
+
+    backends = mkOption {
+      type = types.attrsOf (
+        types.submodule {
+          options = {
+            urls = mkOption {
+              type = types.listOf types.str;
+              description = "List of URLs of the Nextcloud instance";
+              apply = builtins.concatStringsSep ", ";
+            };
+          }
+          // (mkSecretOptions {
+            name = "secret";
+            path = "backends.<name>";
+            description = ''
+              Shared secret for requests from and to the backend servers.
+
+              This must be the same value as configured in the Nextloud Talk admin UI.
+            '';
+          });
+        }
+      );
+      default = { };
+      example = {
+        nextcloud = {
+          urls = [ "https://cloud.example.com" ];
+          secretFile = "/run/secrets/nextcloud-secret";
+        };
+      };
+      description = ''
+        A list of backends from which clients are allowed to connect from. The name of the attribute will be used as the
+        backend id.
+
+        Each backend will have isolated rooms, i.e. clients connecting to room "abc12345" on backend 1 will be in a
+        different room than clients connected to a room with the same name on backend 2. Also sessions connected from
+        different backends will not be able to communicate with each other.
+      '';
+      apply = lib.mapAttrs (
+        n: v:
+        (
+          v
+          // {
+            secret = "#backend-${n}-secret#";
+          }
+        )
+      );
+    };
+
+    settings = mkOption {
+      default = { };
+      type = types.submodule (
+        { config, options, ... }:
+        {
+          freeformType = iniFmt.type;
+
+          options = {
+            app = {
+              debug = mkOption {
+                type = types.bool;
+                default = false;
+                description = ''
+                  Set to "true" to install pprof debug handlers. Access will only be possible from IPs allowed through
+                  IPs declared in `config.${options.stats.allowed_ips}`.
+
+                  See "https://golang.org/pkg/net/http/pprof/" for further information.
+                '';
+              };
+            };
+            clients = mkSecretOptions {
+              name = "internalsecret";
+              path = "clients";
+              description = ''
+                Shared secret for connections from internal clients.
+                This must be the same value as configured in the respective internal services.
+              '';
+            };
+            sessions = mkManySecretOptions {
+              options = {
+                "hashkey" = ''
+                  Secret value used to generate the checksums of sessions.
+                  This should be a random string of 32 or 64 bytes.
+                  Generate one using `openssl rand -hex 32`
+                '';
+                "blockkey" = ''
+                  Key for encrypting data in the sessions. Must be either 16, 24, or 32 bytes.
+                  Generate one using `openssl rand -hex 16`
+                '';
+              };
+              path = "sessions";
+            };
+            http = {
+              listen = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "127.0.0.1:8080";
+                description = ''
+                  IP and port to listen on for HTTP requests, in the format of `ip:port`.
+
+                  If set to `null`, will not spawn a HTTP listener at all.
+                '';
+              };
+            };
+            https = {
+              listen = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "127.0.0.1:8443";
+                description = ''
+                  IP and port to listen on for HTTPS requests, in the format of `ip:port`.
+
+                  If set, must also specify `config.${options.https.certificate}` and `config.${options.https.key}`.
+                  If set to `null`, will not spawn a HTTPS listener at all.
+                '';
+              };
+
+              certificate = mkOption {
+                type = types.nullOr types.path;
+                default = null;
+                example = "/etc/nginx/ssl/server.crt";
+                description = ''
+                  Path to the certificate used for the HTTPS listener. Must be set if `config.${options.https.listen}`
+                  is not `null`.
+                '';
+              };
+
+              key = mkOption {
+                type = types.nullOr types.path;
+                default = null;
+                example = "/etc/nginx/ssl/server.key";
+                description = ''
+                  Path to the private key used for the HTTPS listener. Must be set if `config.${options.https.listen}`
+                  is not `null`.
+                '';
+              };
+            };
+            backend = {
+              backendtype = mkOption {
+                type = types.enum [
+                  "static"
+                  "etcd"
+                ];
+                default = "static";
+                description = ''
+                  Type of backend configuration.
+                  Defaults to "static".
+
+                  Possible values:
+                  - static: A comma-separated list of backends is given in the "backends" option (derived from
+                    `config.services.nextcloud-spreed-signaling.backends`)
+                  - etcd: Backends are retrieved from an etcd cluster.
+                '';
+              };
+              backends = mkOption {
+                type = types.str;
+                internal = true;
+                readOnly = true;
+                default = builtins.concatStringsSep ", " (builtins.attrNames cfg.backends);
+              };
+              allowall = mkOption {
+                type = types.bool;
+                default = false;
+                example = true;
+                description = "Allow any hostname as backend endpoint. This is insecure and not advised.";
+              };
+              timeout = mkOption {
+                type = types.ints.positive;
+                default = 10;
+                example = 30;
+                description = "Timeout in seconds for requests to the backend";
+              };
+              connectionsperhost = mkOption {
+                type = types.ints.positive;
+                default = 8;
+                example = 12;
+                description = "Maximum number of concurrent backend connections per host";
+              };
+            };
+            nats = {
+              url = mkOption {
+                type = types.listOf types.str;
+                default = [ "nats://loopback" ];
+                example = [ "nats://localhost:4222" ];
+                description = ''
+                  URL of one or more NATS backends to use.
+
+                  This can be set to `nats://loopback` to process NATS messages internally instead.
+                '';
+                apply = builtins.concatStringsSep ",";
+              };
+            };
+            mcu = {
+              type = mkOption {
+                type = types.nullOr (
+                  types.enum [
+                    "janus"
+                    "proxy"
+                  ]
+                );
+                default = null;
+                example = "janus";
+                description = "The type of MCU to use. Leave empty to disable MCU functionality.";
+              };
+            };
+            turn = {
+              servers = mkOption {
+                type = types.listOf types.str;
+                default = [ ];
+                example = [ "turn:1.2.3.4:9991?transport=udp" ];
+                description = "A list of TURN servers to use. Leave empty to disable the TURN REST API.";
+                apply = v: if v == [ ] then null else (builtins.concatStringsSep "," v);
+              };
+            }
+            // (mkManySecretOptions {
+              options = {
+                "apikey" = ''
+                  API key that the MCU will need to send when requesting TURN credentials.
+                '';
+                "secret" = ''
+                  The shared secret to use for generating TURN credentials. This must be the same as on the TURN server.
+                '';
+              };
+              path = "turn";
+              nullable = true;
+            });
+            etcd = {
+              endpoints = mkOption {
+                type = types.listOf types.str;
+                default = [ ];
+                example = [ "127.0.0.1:2379" ];
+                description = "List of static etcd endpoints to connect to.";
+                apply = v: if v == [ ] then null else (builtins.concatStringsSep "," v);
+              };
+            };
+            stats = {
+              allowed_ips = mkOption {
+                type = types.nullOr (types.listOf types.str);
+                default = null;
+                example = [ "127.0.0.1" ];
+                description = ''
+                  List of IP addresses that are allowed to access the debug, stats and metrics endpoints.
+
+                  Leave empty or `null` to only allow access from localhost.
+                '';
+                apply = v: if (v == null || v == [ ]) then null else (builtins.concatStringsSep ", " v);
+              };
+            };
+            grpc = {
+              listen = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "127.0.0.1:9090";
+                description = "IP and port to listen on for GRPC requests. Leave `null` to disable the listener.";
+              };
+
+              targets = mkOption {
+                type = types.listOf types.str;
+                default = [ ];
+                example = [ "192.168.0.1:9090" ];
+                description = "For target type `static`: List of GRPC targets to connect to for clustering mode.";
+                apply = v: if v == [ ] then null else (builtins.concatStringsSep ", " v);
+              };
+            };
+          };
+        }
+      );
+      description = ''
+        Declarative configuration. Refer to
+        <https://github.com/strukturag/nextcloud-spreed-signaling/blob/master/server.conf.in> for a list of available
+        options.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        assertions = [
+          {
+            assertion =
+              (cfg.settings.https.listen != null)
+              -> ((cfg.settings.https.certificate != null) && (cfg.settings.https.key != null));
+            message = ''
+              When enabling `services.nextcloud-spreed-signaling.settings.https.listen`, you must specify certificate &
+              private key files.
+            '';
+          }
+          {
+            assertion =
+              (cfg.settings.turn.servers != null)
+              -> ((cfg.settings.turn.apikeyFile != null) && (cfg.settings.turn.secretFile != null));
+            message = ''
+              When enabling `services.nextcloud-spreed-signaling.settings.turn.servers`, api & secret keys must be
+              configured.
+            '';
+          }
+          {
+            assertion =
+              !(lib.lists.any (v: builtins.elem v illegalBackendNames) (builtins.attrNames cfg.backends));
+            message = ''
+              Backends defined in `services.nextcloud-spreed-signaling.backends` may not have any of the following names:
+
+              ${builtins.concatStringsSep "\n" (map (e: "- `${e}`") illegalBackendNames)}
+            '';
+          }
+          {
+            assertion = cfg.configureNginx -> (cfg.settings.http.listen != null);
+            message = ''
+              You must specify a listening address & port in `services.nextcloud-spreed-signaling.settings.http.listen` when choosing to configure nginx.
+            '';
+          }
+          {
+            assertion = cfg.configureNginx -> (cfg.hostName != null);
+            message = ''
+              You must specify a host name in `services.nextcloud-spreed-signaling.hostName` when choosing to configure nginx.
+            '';
+          }
+        ];
+
+        systemd.services.nextcloud-spreed-signaling =
+          let
+            runConfig = "${cfg.stateDir}/server.conf";
+          in
+          {
+            description = "Spreed standalone signaling server";
+            after = [ "network-online.target" ];
+            wants = [ "network-online.target" ];
+            wantedBy = [ "multi-user.target" ];
+            preStart =
+              let
+                replaceSecretBin = lib.getExe pkgs.replace-secret;
+              in
+              ''
+                cp -f '${configFile}' '${runConfig}'
+                chmod u+w '${runConfig}'
+
+                ${replaceSecretBin} '${cfg.settings.sessions.hashkey}' '${cfg.settings.sessions.hashkeyFile}' '${runConfig}'
+                ${replaceSecretBin} '${cfg.settings.sessions.blockkey}' '${cfg.settings.sessions.blockkeyFile}' '${runConfig}'
+                ${replaceSecretBin} '${cfg.settings.clients.internalsecret}' '${cfg.settings.clients.internalsecretFile}' '${runConfig}'
+
+                ${lib.optionalString (cfg.settings.turn.apikeyFile != null)
+                  "${replaceSecretBin} '${cfg.settings.turn.apikey}' '${cfg.settings.turn.apikeyFile}' '${runConfig}'"
+                }
+                ${lib.optionalString (cfg.settings.turn.secretFile != null)
+                  "${replaceSecretBin} '${cfg.settings.turn.secret}' '${cfg.settings.turn.secretFile}' '${runConfig}'"
+                }
+
+                ${builtins.concatStringsSep "\n" (
+                  lib.mapAttrsToList (
+                    _: v: "${replaceSecretBin} '${v.secret}' '${v.secretFile}' '${runConfig}'"
+                  ) cfg.backends
+                )}
+
+                chmod u-w '${runConfig}'
+              '';
+            serviceConfig = {
+              Type = "simple";
+              User = cfg.user;
+              Group = cfg.group;
+              ExecStart = "${lib.getExe cfg.package} --config '${runConfig}'";
+              Restart = "on-failure";
+              WorkingDirectory = cfg.stateDir;
+              RuntimeDirectory = "nextcloud-spreed-signaling";
+              RuntimeDirectoryMode = "0755";
+              ReadWritePaths = [
+                cfg.stateDir
+              ];
+
+              # Taken from https://github.com/strukturag/nextcloud-spreed-signaling/blob/master/dist/init/systemd/signaling.service
+              LockPersonality = true;
+              MemoryDenyWriteExecute = true;
+              NoNewPrivileges = true;
+              PrivateDevices = true;
+              PrivateTmp = true;
+              PrivateUsers = true;
+              ProcSubset = "pid";
+              ProtectClock = true;
+              ProtectControlGroups = true;
+              ProtectHome = true;
+              ProtectHostname = true;
+              ProtectKernelLogs = true;
+              ProtectKernelModules = true;
+              ProtectKernelTunables = true;
+              ProtectProc = "invisible";
+              ProtectSystem = "strict";
+              RemoveIPC = true;
+              RestrictAddressFamilies = [
+                "AF_INET"
+                "AF_INET6"
+                "AF_UNIX"
+              ];
+              RestrictNamespaces = true;
+              RestrictRealtime = true;
+              RestrictSUIDSGID = true;
+              SystemCallArchitectures = "native";
+              SystemCallFilter = [
+                "@system-service"
+                "~@privileged"
+              ];
+            };
+          };
+
+        users.users = lib.mkIf (cfg.user == "nextcloud-spreed-signaling") {
+          nextcloud-spreed-signaling = {
+            inherit (cfg) group;
+            isSystemUser = true;
+          };
+        };
+
+        users.groups = lib.mkIf (cfg.group == "nextcloud-spreed-signaling") {
+          nextcloud-spreed-signaling = { };
+        };
+
+        systemd.tmpfiles.rules = [
+          "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -"
+        ];
+      }
+      (lib.mkIf cfg.configureNginx {
+        services.nginx = {
+          enable = true;
+          virtualHosts."${cfg.hostName}" = {
+            locations."/" = {
+              recommendedProxySettings = true;
+              proxyPass = "http://${cfg.settings.http.listen}";
+            };
+            locations."/spreed" = {
+              recommendedProxySettings = true;
+              proxyWebsockets = true;
+              proxyPass = "http://${cfg.settings.http.listen}/spreed";
+            };
+          };
+        };
+      })
+    ]
+  );
+
+  meta = {
+    maintainers = [
+      lib.maintainers.naxdy
+    ];
+    doc = ./nextcloud-spreed-signaling.md;
+  };
+}
