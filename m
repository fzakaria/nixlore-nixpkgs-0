From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/forgejo.runner: switch to full systemd services
Date: Tue, 03 Mar 2026 20:17:23 +0000
Message-ID: <496325.patch.4c73d06c6710@nixpkgs.nixlore.dev>
In-Reply-To: <496325@nixpkgs.nixlore.dev>
References: <496325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496325/commits/4c73d06c6710825729fff4df1e1361d47f350385
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../continuous-integration/forgejo-runner.nix | 505 +++++++++---------
 nixos/tests/forgejo.nix                       |  31 +-
 2 files changed, 260 insertions(+), 276 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
index 6f246e927210..da3e2ef6bbea 100644
--- a/nixos/modules/services/continuous-integration/forgejo-runner.nix
+++ b/nixos/modules/services/continuous-integration/forgejo-runner.nix
@@ -78,6 +78,125 @@ let
       Can also be specified in `settings.servier.connections`
     '';
   };
+
+  mkRunnerInstance =
+    name: instance:
+    let
+      allLabels = instanceLabels instance;
+      wantsContainer = hasDockerScheme allLabels;
+      wantsHost = hasHostScheme allLabels;
+      wantsDocker = wantsContainer && hasDocker;
+      wantsPodman = wantsContainer && hasPodman;
+      configFile = settingsFormat.generate "forgejo-runner-${name}.yaml" instance.settings;
+    in
+    nameValuePair "forgejo-runner-${escapeSystemdPath name}" {
+      inherit (instance) enable;
+
+      description = "Forgejo Actions Runner (${name})";
+
+      environment = {
+        HOME = "/var/lib/forgejo-runner/${name}";
+      }
+      // optionalAttrs wantsPodman {
+        DOCKER_HOST = "unix:///run/podman/podman.sock";
+      };
+
+      wants = [
+        "network-online.target"
+      ]
+      ++ optionals wantsDocker [ "docker.service" ]
+      ++ optionals wantsPodman [ "podman.service" ];
+      after = [
+        "network-online.target"
+      ]
+      ++ optionals wantsDocker [ "docker.service" ]
+      ++ optionals wantsPodman [ "podman.service" ];
+      wantedBy = [ "multi-user.target" ];
+
+      path = [ pkgs.coreutils ] ++ lib.optionals wantsHost instance.hostPackages;
+
+      serviceConfig = {
+        DynamicUser = true;
+        StateDirectory = "forgejo-runner/${name}";
+        WorkingDirectory = "/var/lib/forgejo-runner/${name}";
+
+        Restart = "on-failure";
+        RestartSec = 2;
+
+        AmbientCapabilities = "";
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateTmp = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [ "@system-service" ];
+        UMask = "0077";
+        MemoryDenyWriteExecute = !wantsHost;
+
+        LoadCredential =
+          lib.optionals (instance.registrationTokenFile != null) [
+            "REGISTRATION_TOKEN:${instance.registrationTokenFile}"
+          ]
+          ++ lib.mapAttrsToList (name: value: "${name}:${value}") instance.credentials;
+
+        SupplementaryGroups = optionals wantsDocker [ "docker" ] ++ optionals wantsPodman [ "podman" ];
+        ExecPaths = lib.optionals wantsHost [ "/var/lib/forgejo-runner/${name}" ];
+
+        ExecStartPre = lib.optionals (instance.registrationTokenFile != null) [
+          (lib.getExe (
+            pkgs.writeShellApplication {
+              name = "forgejo-register-runner-${name}";
+              text = ''
+                INSTANCE_DIR="$STATE_DIRECTORY"
+                mkdir -vp "$INSTANCE_DIR"
+                cd "$INSTANCE_DIR"
+
+                LABELS_FILE="$INSTANCE_DIR/.labels.sha256"
+                LABELS_WANTED="$(echo ${escapeShellArg (concatStringsSep "\n" instance.labels)} | sort)"
+                LABELS_WANTED_HASH="$(printf '%s' "$LABELS_WANTED" | sha256sum | cut -d' ' -f1)"
+                LABELS_CURRENT_HASH="$(cat "$LABELS_FILE" 2>/dev/null || true)"
+
+                if [ ! -e "$INSTANCE_DIR/.runner" ] || [ "$LABELS_WANTED_HASH" != "$LABELS_CURRENT_HASH" ]; then
+                  rm -vf "$INSTANCE_DIR/.runner" || true
+
+                  ${cfg.package}/bin/forgejo-runner register \
+                    --no-interactive \
+                    --instance ${escapeShellArg instance.url} \
+                    --token "$(cat "$CREDENTIALS_DIRECTORY/REGISTRATION_TOKEN")" \
+                    --name ${escapeShellArg name} \
+                    --labels ${escapeShellArg (concatStringsSep "," instance.labels)} \
+                    --config ${configFile}
+
+                  printf '%s' "$LABELS_WANTED_HASH" > "$LABELS_FILE"
+                fi
+              '';
+            }
+          ))
+        ];
+
+        ExecStart = lib.mkForce "${cfg.package}/bin/forgejo-runner daemon --config '${configFile}'";
+      };
+    };
 in
 {
   meta.maintainers = teams.forgejo.members;
@@ -90,164 +209,154 @@ in
       description = ''
         Forgejo Actions Runner instances.
       '';
-      type = attrsOf (
-        submodule (
-          { name, ... }:
-          {
-            options = {
-              labels = labelsOption;
-              enable = mkEnableOption "Forgejo Actions Runner instance";
+      type = attrsOf (submodule {
+        options = {
+          labels = labelsOption;
+          enable = mkEnableOption "Forgejo Actions Runner instance";
 
-              name = mkOption {
-                type = types.str;
-                example = literalExpression "config.networking.hostName";
-                description = ''
-                  The name identifying the runner instance towards the Forgejo instance.
-                '';
-                default = name;
-              };
+          url = urlOption;
 
-              url = urlOption;
+          registrationTokenFile = mkOption {
+            type = types.nullOr (types.either types.str types.path);
+            default = null;
+            description = ''
+              Path to a file containing only the token that will be used to register
+              on start with the the configured Forgejo instance.
 
-              registrationTokenFile = mkOption {
-                type = types.nullOr (types.either types.str types.path);
-                default = null;
-                description = ''
-                  Path to a file containing only the token that will be used to register
-                  on start with the the configured Forgejo instance.
-
-                  **Deprecated** Replaced by `settings.server.connections`
-
-                  <https://forgejo.org/docs/latest/admin/actions/registration/>
-                '';
-              };
+              **Deprecated** Replaced by `settings.server.connections`
 
-              credentials = mkOption {
-                type = types.attrsOf types.path;
-                default = { };
-                example = {
-                  WORKER1_TOKEN = "/run/keys/worker1";
-                };
-                description = ''
-                  Environment variables with absolute paths to credentials files to load
-                  on runner startup.
+              <https://forgejo.org/docs/latest/admin/actions/registration/>
+            '';
+          };
 
-                  Use with Forgejo v15+ pre-registered server connections:
+          credentials = mkOption {
+            type = types.attrsOf types.path;
+            default = { };
+            example = {
+              WORKER1_TOKEN = "/run/keys/worker1";
+            };
+            description = ''
+              Environment variables with absolute paths to credentials files to load
+              on runner startup.
 
-                  `settings.server.connections.<connection>.token_url = "file:$CREDENTIALS_DIRECTORY/WORKER1_TOKEN"`
-                '';
-              };
+              Use with Forgejo v15+ pre-registered server connections:
 
-              settings = mkOption {
-                description = ''
-                  Configuration for `forgejo-runner daemon`.
-                  See <https://code.forgejo.org/forgejo/runner/src/branch/main/internal/pkg/config/config.example.yaml> for an example configuration.
-                '';
+              `settings.server.connections.<connection>.token_url = "file:$CREDENTIALS_DIRECTORY/WORKER1_TOKEN"`
+            '';
+          };
 
-                type = types.submodule {
-                  freeformType = settingsFormat.type;
-
-                  options.server.connections = mkOption {
-                    type = types.attrsOf (
-                      types.submodule {
-                        freeformType = settingsFormat.type;
-                        options = {
-                          url = urlOption;
-                          labels = labelsOption;
-                          token_url = mkOption {
-                            type = types.either types.str types.path;
-                            description = ''
-                              Path to the Forgejo v15+ pre-registered runner token.
-                              Supports a single placeholder: `$CREDENTIALS_DIRECTORY`
-
-                              Can be combined with `instances.<instance>.credentails`
-
-                              <https://forgejo.org/docs/latest/admin/actions/registration/>
-                            '';
-                          };
-                        };
-                      }
-                    );
-                    default = { };
-                    description = ''
-                      Forgejo v15+ pre-registered server connections.
-
-                      See <https://forgejo.org/docs/latest/admin/actions/registration>
-                    '';
-                    example = literalExpression ''
-                      {
-                        worker1 = {
-                          url = "https://forgejo.mine";
-                          uuid = "4708f0f2-4185-49b4-8552-bc7261ec26aa";
-                          token_url = "file:$CREDENTIALS_DIRECTORY/WORKER1_TOKEN";
-                          labels = [
-                            "debian:docker://docker.io/library/node:lts"
-                            "local/x86_64-linux:host"
-                          ];
-                        };
+          settings = mkOption {
+            description = ''
+              Configuration for `forgejo-runner daemon`.
+              See <https://code.forgejo.org/forgejo/runner/src/branch/main/internal/pkg/config/config.example.yaml> for an example configuration.
+            '';
+
+            type = types.submodule {
+              freeformType = settingsFormat.type;
+
+              options.server.connections = mkOption {
+                type = types.attrsOf (
+                  types.submodule {
+                    freeformType = settingsFormat.type;
+                    options = {
+                      url = urlOption;
+                      labels = labelsOption;
+                      token_url = mkOption {
+                        type = types.pathWith { inStore = false; };
+                        description = ''
+                          Path to the Forgejo v15+ pre-registered runner token.
+                          Supports a single placeholder: `$CREDENTIALS_DIRECTORY`
+
+                          Can be combined with `instances.<instance>.credentails`
+
+                          <https://forgejo.org/docs/latest/admin/actions/registration/>
+                        '';
                       };
-                    '';
-                  };
-
-                };
+                      uuid = mkOption {
+                        type = types.str;
+                        description = ''
+                          UUID of runner provided by Forgejo server during pre-registration.
 
+                          <https://forgejo.org/docs/latest/admin/actions/registration/>
+                        '';
+                      };
+                    };
+                  }
+                );
                 default = { };
-              };
+                description = ''
+                  Forgejo v15+ pre-registered server connections.
 
-              hostPackages = mkOption {
-                type = types.listOf types.package;
-                default = with pkgs; [
-                  bash
-                  coreutils
-                  curl
-                  gawk
-                  gitMinimal
-                  gnused
-                  nodejs
-                  wget
-                ];
-                defaultText = literalExpression ''
-                  with pkgs; [
-                    bash
-                    coreutils
-                    curl
-                    gawk
-                    gitMinimal
-                    gnused
-                    nodejs
-                    wget
-                  ]
+                  See <https://forgejo.org/docs/latest/admin/actions/registration>
                 '';
-                description = ''
-                  List of packages that are available to actions, when the runner is configured
-                  with a host execution label.
+                example = literalExpression ''
+                  {
+                    worker1 = {
+                      url = "https://forgejo.mine";
+                      uuid = "4708f0f2-4185-49b4-8552-bc7261ec26aa";
+                      token_url = "file:$CREDENTIALS_DIRECTORY/WORKER1_TOKEN";
+                      labels = [
+                        "debian:docker://docker.io/library/node:lts"
+                        "local/x86_64-linux:host"
+                      ];
+                    };
+                  };
                 '';
               };
+
             };
-          }
-        )
-      );
+
+            default = { };
+          };
+
+          hostPackages = mkOption {
+            type = types.listOf types.package;
+            default = with pkgs; [
+              bash
+              coreutils
+              curl
+              gawk
+              gitMinimal
+              gnused
+              nodejs
+              wget
+            ];
+            defaultText = literalExpression ''
+              with pkgs; [
+                bash
+                coreutils
+                curl
+                gawk
+                gitMinimal
+                gnused
+                nodejs
+                wget
+              ]
+            '';
+            description = ''
+              List of packages that are available to actions, when the runner is configured
+              with a host execution label.
+            '';
+          };
+        };
+      });
     };
   };
 
   config = mkIf (cfg.instances != { }) {
     assertions = lib.foldlAttrs (
-      acc_inst: _: instance:
+      acc_inst: name_inst: instance:
       (lib.foldlAttrs (
         acc_conn: name: connection:
         acc_conn
         ++ [
           {
             assertion = connection.url != null;
-            message = "forgejo.runner.instances.${instance.name}.settings.server.connections.${name} requires `url` to be set.";
+            message = "forgejo.runner.instances.${name_inst}.settings.server.connections.${name} requires `url` to be set.";
           }
           {
             assertion = !(connection ? token);
-            message = "forgejo.runner.instances.${instance.name}.settings.server.connections.${name}.token cannot be used, use token_url instead.";
-          }
-          {
-            assertion = connection ? uuid;
-            message = "forgejo.runner.instances.${instance.name}.settings.server.connections.${name}.uuid is required.";
+            message = "forgejo.runner.instances.${name_inst}.settings.server.connections.${name}.token cannot be used, use token_url instead.";
           }
         ]
       ) acc_inst instance.settings.server.connections)
@@ -256,153 +365,23 @@ in
           assertion =
             instance.settings.server.connections != { }
             -> instance.registrationTokenFile == null && instance.url == null && instance.labels == null;
-          message = "forgejo.runner.instances.${instance.name} cannot contain both url/registrationTokenFile and settings.server.connections";
+          message = "forgejo.runner.instances.${name_inst} cannot contain both url/registrationTokenFile and settings.server.connections";
         }
         {
           assertion = instance.registrationTokenFile != null -> instance.url != null;
-          message = "forgejo.runner.instances.${instance.name}.registrationTokenFile requires `url` to be set.";
+          message = "forgejo.runner.instances.${name_inst}.registrationTokenFile requires `url` to be set.";
         }
         {
           assertion = instance.labels != null -> instance.registrationTokenFile != null;
-          message = "forgejo.runner.instances.${instance.name}.labels requires `registrationTokenFile` to be set.";
+          message = "forgejo.runner.instances.${name_inst}.labels requires `registrationTokenFile` to be set.";
         }
         {
           assertion = hasDockerScheme (instanceLabels instance) -> hasDocker || hasPodman;
-          message = "forgejo.runner.instances.${instance.name} label configuration requires either docker or podman.";
+          message = "forgejo.runner.instances.${name_inst} label configuration requires either docker or podman.";
         }
       ]
     ) [ ] cfg.instances;
 
-    systemd.services =
-      let
-        mkRunnerInstance =
-          _: instance:
-          let
-            allLabels = instanceLabels instance;
-            escapedName = escapeSystemdPath instance.name;
-            wantsContainer = hasDockerScheme allLabels;
-            wantsHost = hasHostScheme allLabels;
-            wantsDocker = wantsContainer && hasDocker;
-            wantsPodman = wantsContainer && hasPodman;
-            configFile = settingsFormat.generate "forgejo-runner-${escapedName}.yaml" instance.settings;
-          in
-          nameValuePair "forgejo-runner@${escapedName}" {
-            overrideStrategy = "asDropin";
-            inherit (instance) enable;
-            wants = [
-              "network-online.target"
-            ]
-            ++ optionals wantsDocker [ "docker.service" ]
-            ++ optionals wantsPodman [ "podman.service" ];
-            after = [
-              "network-online.target"
-            ]
-            ++ optionals wantsDocker [ "docker.service" ]
-            ++ optionals wantsPodman [ "podman.service" ];
-            wantedBy = [ "multi-user.target" ];
-
-            environment = optionalAttrs wantsPodman {
-              DOCKER_HOST = "unix:///run/podman/podman.sock";
-            };
-
-            path = [ pkgs.coreutils ] ++ lib.optionals wantsHost instance.hostPackages;
-
-            serviceConfig = {
-              MemoryDenyWriteExecute = !wantsHost;
-
-              LoadCredential =
-                lib.optionals (instance.registrationTokenFile != null) [
-                  "REGISTRATION_TOKEN:${instance.registrationTokenFile}"
-                ]
-                ++ lib.mapAttrsToList (name: value: "${name}:${value}") instance.credentials;
-
-              SupplementaryGroups = optionals wantsDocker [ "docker" ] ++ optionals wantsPodman [ "podman" ];
-              ExecPaths = lib.optionals wantsHost [ "/var/lib/forgejo-runner/${escapedName}" ];
-
-              ExecStartPre = lib.optionals (instance.registrationTokenFile != null) [
-                (lib.getExe (
-                  pkgs.writeShellApplication {
-                    name = "forgejo-register-runner-${escapedName}";
-                    text = ''
-                      INSTANCE_DIR="$STATE_DIRECTORY"
-                      mkdir -vp "$INSTANCE_DIR"
-                      cd "$INSTANCE_DIR"
-
-                      LABELS_FILE="$INSTANCE_DIR/.labels.sha256"
-                      LABELS_WANTED="$(echo ${escapeShellArg (concatStringsSep "\n" instance.labels)} | sort)"
-                      LABELS_WANTED_HASH="$(printf '%s' "$LABELS_WANTED" | sha256sum | cut -d' ' -f1)"
-                      LABELS_CURRENT_HASH="$(cat "$LABELS_FILE" 2>/dev/null || true)"
-
-                      if [ ! -e "$INSTANCE_DIR/.runner" ] || [ "$LABELS_WANTED_HASH" != "$LABELS_CURRENT_HASH" ]; then
-                        rm -vf "$INSTANCE_DIR/.runner" || true
-
-                        ${cfg.package}/bin/forgejo-runner register \
-                          --no-interactive \
-                          --instance ${escapeShellArg instance.url} \
-                          --token "$(cat "$CREDENTIALS_DIRECTORY/REGISTRATION_TOKEN")" \
-                          --name ${escapeShellArg instance.name} \
-                          --labels ${escapeShellArg (concatStringsSep "," instance.labels)} \
-                          --config ${configFile}
-
-                        printf '%s' "$LABELS_WANTED_HASH" > "$LABELS_FILE"
-                      fi
-                    '';
-                  }
-                ))
-              ];
-
-              ExecStart = lib.mkForce "${cfg.package}/bin/forgejo-runner daemon --config ${configFile}";
-            };
-          };
-      in
-      {
-        "forgejo-runner@" = {
-          description = "Forgejo Actions Runner (%I)";
-
-          environment = {
-            HOME = "/var/lib/forgejo-runner/%i";
-          };
-
-          serviceConfig = {
-            DynamicUser = true;
-            User = "forgejo-runner-%i";
-            StateDirectory = "forgejo-runner/%i";
-            WorkingDirectory = "/var/lib/forgejo-runner/%i";
-
-            Restart = "on-failure";
-            RestartSec = 2;
-
-            AmbientCapabilities = "";
-            CapabilityBoundingSet = "";
-            LockPersonality = true;
-            NoNewPrivileges = true;
-            PrivateDevices = true;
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
-            RemoveIPC = true;
-            RestrictAddressFamilies = [
-              "AF_INET"
-              "AF_INET6"
-              "AF_UNIX"
-            ];
-            RestrictNamespaces = true;
-            RestrictRealtime = true;
-            RestrictSUIDSGID = true;
-            SystemCallArchitectures = "native";
-            SystemCallFilter = [ "@system-service" ];
-            UMask = "0077";
-          };
-        };
-      }
-      // mapAttrs' mkRunnerInstance cfg.instances;
+    systemd.services = mapAttrs' mkRunnerInstance cfg.instances;
   };
 }
diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index 85c6d5feba16..384694efa830 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -63,16 +63,21 @@ let
             specialisation = {
               runner = {
                 inheritParentConfig = true;
-                configuration.services.forgejo.runner = {
-                  package = pkgs.forgejo-runner;
-                  instances."test" = {
-                    enable = true;
-                    url = "http://localhost:3000";
-                    labels = [
-                      # type ":host" does not depend on docker/podman/lxc
-                      "native:host"
-                    ];
-                    registrationTokenFile = "/var/lib/forgejo/runner_token";
+                configuration = {
+                  services.forgejo.runner = {
+                    package = pkgs.forgejo-runner;
+
+                    instances = {
+                      legacy-registration = {
+                        enable = true;
+                        url = "http://localhost:3000";
+                        labels = [
+                          # type ":host" does not depend on docker/podman/lxc
+                          "native:host"
+                        ];
+                        registrationTokenFile = "/var/lib/forgejo/runner_token";
+                      };
+                    };
                   };
                 };
               };
@@ -81,7 +86,7 @@ let
                 inheritParentConfig = true;
                 configuration.services.gitea-actions-runner = {
                   package = pkgs.forgejo-runner;
-                  instances."test" = {
+                  instances.test = {
                     enable = true;
                     name = "ci";
                     url = "http://localhost:3000";
@@ -269,8 +274,8 @@ let
               )
 
               server.succeed("${serverSystem}/specialisation/runner/bin/switch-to-configuration test")
-              server.wait_for_unit("forgejo-runner@test.service")
-              server.succeed("journalctl -o cat -u forgejo-runner@test.service | grep -q 'Runner registered successfully'")
+              server.wait_for_unit("forgejo-runner-legacy\\\\x2dregistration.service", timeout=10)
+              server.succeed("journalctl -o cat -u forgejo-runner-legacy\\\\x2dregistration.service | grep -q 'Runner registered successfully'")
 
               # enable actions feature for this repository, defaults to disabled
               server.succeed(
