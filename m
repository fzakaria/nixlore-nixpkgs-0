From: "boogiewoogie" <boogie@woogie>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/vouch-proxy: init
Date: Mon, 19 Oct 2026 15:36:13 +0000
Message-ID: <576030.patch.9fcf25a73895@nixpkgs.nixlore.dev>
In-Reply-To: <576030@nixpkgs.nixlore.dev>
References: <576030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576030/commits/9fcf25a73895cdef3f0035e00fb03a8fed1c2bb6
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/security/vouch-proxy.nix | 281 ++++++++++++++++++
 3 files changed, 284 insertions(+)
 create mode 100644 nixos/modules/services/security/vouch-proxy.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 25d312b17660..c11eee726503 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -180,6 +180,8 @@
 
 - [Spotify Soloist](https://developer.spotify.com/documentation/soloist), a headless Spotify Connect client. Available as [services.soloist](#opt-services.soloist.enable).
 
+- [Vouch Proxy](https://github.com/vouch/vouch-proxy), an SSO and OAuth / OIDC login solution for Nginx using the auth_request module. Available as [services.vouch-proxy](#opt-services.vouch-proxy.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 3014fe4973ea..98bbae14bdac 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1619,6 +1619,7 @@
   ./services/security/vault-agent.nix
   ./services/security/vault.nix
   ./services/security/vaultwarden/default.nix
+  ./services/security/vouch-proxy.nix
   ./services/security/warpgate.nix
   ./services/security/yubikey-agent.nix
   ./services/system/automatic-timezoned.nix
diff --git a/nixos/modules/services/security/vouch-proxy.nix b/nixos/modules/services/security/vouch-proxy.nix
new file mode 100644
index 000000000000..40d060a57968
--- /dev/null
+++ b/nixos/modules/services/security/vouch-proxy.nix
@@ -0,0 +1,281 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.services.vouch-proxy;
+  yaml = pkgs.formats.yaml { };
+in
+
+{
+  options.services.vouch-proxy = {
+    enable = lib.mkEnableOption "vouch-proxy";
+
+    package = lib.mkPackageOption pkgs "vouch-proxy" { };
+
+    configureNginx = lib.mkOption {
+      default = true;
+      type = lib.types.bool;
+      description = ''
+        Automatic configuration of `services.nginx.virtualHosts.''${services.vouch-proxy.clients.<name>.domain}` to use vouch-proxy, for every client defined in `services.vouch-proxy.clients`.
+      '';
+    };
+
+    kanidmDomain = lib.mkOption {
+      default = null;
+      type = lib.types.nullOr lib.types.str;
+      description = ''
+        If kanidm is used as an oauth2 provider, this can be set to the domain kanidm manages. From this setting, `settings.oauth.auth_url`, `settings.oauth.token_url` and `settings.oauth.user_info_url` are set accordingly for every client.
+      '';
+    };
+
+    clients = lib.mkOption {
+      default = { };
+      description = ''
+        Set of oauth2 clients. A vouch-proxy systemd unit with the name of the client will be run for every client in this set.
+        Each of these sets should at least define the `port` attribute that defines the port this client's specific vouch-proxy instance listens on.
+
+        If `configureNginx` is set to `true`, the `domain` attribute defining the name of the nginx virtualHost (`services.nginx.virtualHost.<name>`) that this client is running under should also be set.
+      '';
+      type = lib.types.attrsOf (
+        lib.types.submodule {
+          options = {
+            port = lib.mkOption {
+              type = lib.types.port;
+              description = ''
+                The port the vouch-proxy instance protecting this client is listening on.
+              '';
+            };
+            domain = lib.mkOption {
+              type = lib.types.str;
+              description = ''
+                The domain of the nginx.virtualHost this client is running under. This should match the corresponding attribute name in `services.nginx.virtualHost.<name>`.
+              '';
+            };
+            environmentFile = lib.mkOption {
+              type = lib.types.nullOr lib.types.path;
+              default = null;
+              description = ''
+                Environment file as defined in {manpage}`systemd.exec(5)`.
+
+                The environment variables defined therein are passed to the vouch-proxy instance protecting this client.
+                You can use environment variables to pass secrets to the service without adding
+                them to the world-redable nix store.
+              '';
+            };
+            settings = lib.mkOption {
+              default = {
+              };
+              description = ''
+                Free-form settings written to the `config.yml` file used by vouch-proxy.
+                These settings override the global settings set in `services.vouch-proxy.settings` for this specific client.
+                A sample config can be found at <https://github.com/vouch/vouch-proxy/blob/master/config/config.yml_example>.
+              '';
+              type = lib.types.submodule {
+                freeformType = yaml.type;
+                options = {
+                  vouch = {
+                    domains = lib.mkOption {
+                      default = [ ];
+                      type = lib.types.listOf lib.types.str;
+                      description = ''
+                        Explicit list of domains protected by this vouch-proxy instance. Each $domain in this list must serve the url `https://vouch.$domain`.
+
+                        If left empty, anyone who can authenticate with the configured provider will be accepted.
+                      '';
+                    };
+                  };
+                };
+              };
+            };
+          };
+        }
+      );
+    };
+
+    user = lib.mkOption {
+      default = "vouch-proxy";
+      type = lib.types.str;
+      description = "The unix user all vouch-proxy instances run as.";
+    };
+
+    group = lib.mkOption {
+      default = "vouch-proxy";
+      type = lib.types.str;
+      description = "The unix group all vouch-proxy instances run as.";
+    };
+
+    settings = lib.mkOption {
+      default = {
+      };
+      description = ''
+        Free-form settings written to the `config.yml` file used by vouch-proxy.
+        These settings will be used globally for all clients running behind vouch-proxy.
+        A sample config can be found at <https://github.com/vouch/vouch-proxy/blob/master/config/config.yml_example>.
+      '';
+      type = lib.types.submodule {
+        freeformType = yaml.type;
+        options = {
+          vouch = {
+            listen = lib.mkOption {
+              default = "[::1]";
+              type = lib.types.str;
+              description = "The address vouch-proxy listens on.";
+            };
+            document_root = lib.mkOption {
+              default = "/vouch";
+              type = lib.types.str;
+              description = "The location within every client's host where its corresponding vouch-proxy is served.";
+            };
+          };
+          oauth = {
+            provider = lib.mkOption {
+              default = "oidc";
+              type = lib.types.enum [
+                "adfs"
+                "google"
+                "github"
+                "indieauth"
+                "oidc"
+              ];
+              description = "The oauth2 provider to use.";
+            };
+            code_challenge_method = lib.mkOption {
+              default = "S256";
+              type = lib.types.str;
+              description = "PKCE method if enabled, S256 is currently supported.";
+            };
+            scopes = lib.mkOption {
+              default = [
+                "openid"
+                "email"
+              ];
+              type = lib.types.listOf lib.types.str;
+              description = "List of oauth2 scopes requested by vouch-proxy.";
+            };
+          };
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    systemd.services = lib.mapAttrs' (client: clientConfig: {
+      name = "vouch-${client}";
+      value = {
+        description = "Vouch Proxy for ${client}.";
+        after = [ "network.target" ];
+        wantedBy = [ "default.target" ];
+        serviceConfig = {
+          Type = "simple";
+          DevicePolicy = "closed";
+          DynamicUser = true;
+          User = cfg.user;
+          Group = cfg.group;
+          EnvironmentFile = clientConfig.environmentFile;
+          ExecStart = "${cfg.package}/bin/vouch-proxy -config ${
+            yaml.generate "config.yml" (
+              lib.recursiveUpdate (lib.recursiveUpdate cfg.settings {
+                vouch = {
+                  port = clientConfig.port;
+                }
+                // (lib.optionalAttrs (clientConfig.settings.vouch.domains == [ ]) {
+                  allowAllUsers = true;
+                  cookie.domain = clientConfig.domain;
+                });
+                oauth = {
+                  client_id = "${client}";
+                  callback_url = "https://${clientConfig.domain}${cfg.settings.vouch.document_root}/auth";
+                }
+                // (lib.optionalAttrs (cfg.kanidmDomain != null) {
+                  auth_url = "https://${cfg.kanidmDomain}/ui/oauth2";
+                  token_url = "https://${cfg.kanidmDomain}/oauth2/token";
+                  user_info_url = "https://${cfg.kanidmDomain}/oauth2/openid/${client}/userinfo";
+                });
+              }) cfg.clients.${client}.settings
+            )
+          }";
+          Restart = "on-failure";
+          RestartSec = 5;
+          StartLimitBurst = 3;
+          StateDirectory = "vouch-${client}";
+          RuntimeDirectory = "vouch-${client}";
+          WorkingDirectory = "/var/lib/vouch-${client}";
+
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          PrivateDevices = true;
+          PrivateMounts = true;
+          PrivateTmp = true;
+          PrivateUsers = true;
+          PrivateIPC = true;
+          RemoveIPC = true;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_UNIX"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service @resources"
+            "~@clock @debug @module @mount @reboot @swap @cpu-emulation @obsolete @timer @chown @setuid @privileged @keyring @ipc"
+          ];
+          SystemCallErrorNumber = "EPERM";
+        };
+      };
+    }) cfg.clients;
+
+    services.nginx.virtualHosts = lib.mkIf cfg.configureNginx (
+      lib.mapAttrs' (_: clientConfig: {
+        name = clientConfig.domain;
+        value = {
+          extraConfig = ''
+            error_page 401 = @error401;
+          '';
+          locations."@error401".return = ''
+            302 https://${clientConfig.domain}${cfg.settings.vouch.document_root}/login?url=$scheme://$http_host$request_uri&vouch-failcount=$auth_resp_failcount&X-Vouch-Token=$auth_resp_jwt&error=$auth_resp_err
+          '';
+
+          locations."/".extraConfig = ''
+            auth_request /vouch/validate;
+          '';
+
+          locations."${cfg.settings.vouch.document_root}" = {
+            proxyPass = "http://[::1]:${toString clientConfig.port}";
+            extraConfig = ''
+              proxy_set_header X-Forwarded-Host $host;
+              proxy_pass_request_body off;
+              proxy_set_header Content-Length "";
+
+              auth_request_set $auth_resp_jwt $upstream_http_x_vouch_jwt;
+              auth_request_set $auth_resp_err $upstream_http_x_vouch_err;
+              auth_request_set $auth_resp_failcount $upstream_http_x_vouch_failcount;
+            '';
+          };
+        };
+      }) cfg.clients
+    );
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    boogiewoogit
+    azahi
+  ];
+}
