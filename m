From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] nixos/act-runner: split off as generic file from gitea-actions-runner
Date: Sat, 31 Jan 2026 11:13:30 +0000
Message-ID: <485596.patch.5d3e1c817980@nixpkgs.nixlore.dev>
In-Reply-To: <485596@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596/commits/5d3e1c817980199cb6de3a6f925bae62bb723f1c
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 nixos/modules/module-list.nix                 |   2 +-
 .../act-runner/generic.nix                    | 309 ++++++++++++++++++
 .../act-runner/gitea-actions-runner.nix       |  12 +
 .../gitea-actions-runner.nix                  | 309 ------------------
 4 files changed, 322 insertions(+), 310 deletions(-)
 create mode 100644 nixos/modules/services/continuous-integration/act-runner/generic.nix
 create mode 100644 nixos/modules/services/continuous-integration/act-runner/gitea-actions-runner.nix
 delete mode 100644 nixos/modules/services/continuous-integration/gitea-actions-runner.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4539b49f7ba8..032ffc77245a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -499,10 +499,10 @@
   ./services/computing/slurm/slurm.nix
   ./services/computing/torque/mom.nix
   ./services/computing/torque/server.nix
+  ./services/continuous-integration/act-runner/gitea-actions-runner.nix
   ./services/continuous-integration/buildbot/master.nix
   ./services/continuous-integration/buildbot/worker.nix
   ./services/continuous-integration/buildkite-agents.nix
-  ./services/continuous-integration/gitea-actions-runner.nix
   ./services/continuous-integration/github-runners.nix
   ./services/continuous-integration/gitlab-runner/runner.nix
   ./services/continuous-integration/gocd-agent/default.nix
diff --git a/nixos/modules/services/continuous-integration/act-runner/generic.nix b/nixos/modules/services/continuous-integration/act-runner/generic.nix
new file mode 100644
index 000000000000..3c1cbb4a1c2c
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/act-runner/generic.nix
@@ -0,0 +1,309 @@
+{
+  attributeName,
+  mainProgram,
+  name,
+  prettyName,
+  runnerPrettyName,
+  srcUrl,
+}:
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  inherit (lib)
+    any
+    attrValues
+    concatStringsSep
+    escapeShellArg
+    getExe
+    hasInfix
+    hasSuffix
+    literalExpression
+    maintainers
+    mapAttrs'
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    mkPackageOption
+    nameValuePair
+    optionalAttrs
+    optionals
+    types
+    ;
+
+  inherit (types)
+    attrsOf
+    either
+    listOf
+    nullOr
+    package
+    path
+    str
+    submodule
+    ;
+
+  inherit (utils)
+    escapeSystemdPath
+    ;
+
+  cfg = config.services.${attributeName};
+
+  settingsFormat = pkgs.formats.yaml { };
+in
+{
+  meta.maintainers = with maintainers; [
+    hexa
+    sigmasquadron
+  ];
+
+  options.services.${attributeName} = {
+    package = mkPackageOption pkgs attributeName { };
+
+    instances = mkOption {
+      default = { };
+      description = ''
+        ${runnerPrettyName} instances.
+      '';
+      type = attrsOf (submodule {
+        options = {
+          enable = mkEnableOption "${runnerPrettyName} instance";
+
+          name = mkOption {
+            type = str;
+            example = literalExpression "config.networking.hostName";
+            description = ''
+              The name identifying the runner instance towards the ${prettyName} instance.
+            '';
+          };
+
+          url = mkOption {
+            type = str;
+            example = "https://forge.example.com";
+            description = ''
+              Base URL of your ${prettyName} instance.
+            '';
+          };
+
+          token = mkOption {
+            type = nullOr str;
+            default = null;
+            description = ''
+              Plain token to register at the configured ${prettyName} instance.
+            '';
+          };
+
+          tokenFile = mkOption {
+            type = nullOr (either str path);
+            default = null;
+            description = ''
+              Path to an environment file, containing the `TOKEN` environment
+              variable, that holds a token to register at the configured
+              ${prettyName} instance.
+            '';
+          };
+
+          labels = mkOption {
+            type = listOf str;
+            example = literalExpression ''
+              [
+                # provide a debian base with nodejs for actions
+                "debian-latest:docker://node:18-bullseye"
+                # fake the ubuntu name, because node provides no ubuntu builds
+                "ubuntu-latest:docker://node:18-bullseye"
+                # provide native execution on the host
+                #"native:host"
+              ]
+            '';
+            description = ''
+              Labels used to map jobs to their runtime environment. Changing these
+              labels currently requires a new registration token.
+
+              Many common actions require `bash`, `git` and `nodejs`, as well as a
+              filesystem that follows the filesystem hierarchy standard.
+            '';
+          };
+          settings = mkOption {
+            description = ''
+              Configuration for the `${mainProgram}` daemon.
+              See <${srcUrl}/src/branch/main/internal/pkg/config/config.example.yaml> for an example configuration.
+            '';
+
+            type = types.submodule {
+              freeformType = settingsFormat.type;
+            };
+
+            default = { };
+          };
+
+          hostPackages = mkOption {
+            type = listOf package;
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
+              List of packages that are available to actions when the runner
+              is configured with a host execution label.
+            '';
+          };
+        };
+      });
+    };
+  };
+
+  config = mkMerge [
+    (mkIf (cfg.instances != { }) (
+      let
+        tokenXorTokenFile =
+          instance:
+          (instance.token == null && instance.tokenFile != null)
+          || (instance.token != null && instance.tokenFile == null);
+
+        # Check whether any runner instance label requires a container runtime.
+        # Empty label strings result in the upstream defined defaultLabels, which require docker.
+        hasDockerScheme =
+          instance: instance.labels == [ ] || any (label: hasInfix ":docker:" label) instance.labels;
+        anyWantsContainerRuntime = any hasDockerScheme (attrValues cfg.instances);
+
+        # provide shorthands for whether container runtimes are enabled and whether host execution is possible.
+        hasDocker = config.virtualisation.docker.enable;
+        hasPodman = config.virtualisation.podman.enable;
+        hasHostScheme = instance: any (label: hasSuffix ":host" label) instance.labels;
+      in
+      {
+        assertions = [
+          {
+            assertion = any tokenXorTokenFile (attrValues cfg.instances);
+            message = "${runnerPrettyName} instances may have either a `token` or a `tokenFile` configured, but not both simultaneously.";
+          }
+          {
+            assertion = anyWantsContainerRuntime -> hasDocker || hasPodman;
+            message = "At least one of the configured ${runnerPrettyName} instances require a container hypervisor, but neither Docker nor Podman are enabled.";
+          }
+        ];
+
+        systemd.services =
+          let
+            mkRunnerService =
+              id: instance:
+              let
+                wantsContainerRuntime = hasDockerScheme instance;
+                wantsHost = hasHostScheme instance;
+                wantsDocker = wantsContainerRuntime && hasDocker;
+                wantsPodman = wantsContainerRuntime && hasPodman;
+                configFile = settingsFormat.generate "config.yaml" instance.settings;
+              in
+              nameValuePair "${name}-runner-${escapeSystemdPath id}" {
+                inherit (instance) enable;
+                description = runnerPrettyName;
+                wants = [ "network-online.target" ];
+                after = [
+                  "network-online.target"
+                ]
+                ++ optionals wantsDocker [
+                  "docker.service"
+                ]
+                ++ optionals wantsPodman [
+                  "podman.service"
+                ];
+                wantedBy = [
+                  "multi-user.target"
+                ];
+                environment =
+                  optionalAttrs (instance.token != null) {
+                    TOKEN = "${instance.token}";
+                  }
+                  // optionalAttrs wantsPodman {
+                    DOCKER_HOST = "unix:///run/podman/podman.sock";
+                  }
+                  // {
+                    HOME = "/var/lib/${name}-runner/${id}";
+                  };
+                path =
+                  with pkgs;
+                  [
+                    coreutils
+                  ]
+                  ++ optionals wantsHost instance.hostPackages;
+                serviceConfig = {
+                  DynamicUser = true;
+                  User = "${name}-runner";
+                  StateDirectory = "${name}-runner";
+                  WorkingDirectory = "-/var/lib/${name}-runner/${id}";
+
+                  # act_runner might fail when the forge is restarted during an upgrade.
+                  Restart = "on-failure";
+                  RestartSec = 2;
+
+                  ExecStartPre = [
+                    (pkgs.writeShellScript "${name}-register-runner-${id}" ''
+                      export INSTANCE_DIR="$STATE_DIRECTORY/${id}"
+                      mkdir -vp "$INSTANCE_DIR"
+                      cd "$INSTANCE_DIR"
+
+                      # force reregistration on changed labels
+                      export LABELS_FILE="$INSTANCE_DIR/.labels"
+                      export LABELS_WANTED="$(echo ${escapeShellArg (concatStringsSep "\n" instance.labels)} | sort)"
+                      export LABELS_CURRENT="$(cat $LABELS_FILE 2>/dev/null || echo 0)"
+
+                      if [ ! -e "$INSTANCE_DIR/.runner" ] || [ "$LABELS_WANTED" != "$LABELS_CURRENT" ]; then
+                        # remove existing registration file, so that changing the labels forces a re-registration
+                        rm -v "$INSTANCE_DIR/.runner" || true
+
+                        # perform the registration
+                        ${getExe cfg.package} register --no-interactive \
+                          --instance ${escapeShellArg instance.url} \
+                          --token "$TOKEN" \
+                          --name ${escapeShellArg instance.name} \
+                          --labels ${escapeShellArg (concatStringsSep "," instance.labels)} \
+                          --config ${configFile}
+
+                        # and write back the configured labels
+                        echo "$LABELS_WANTED" > "$LABELS_FILE"
+                      fi
+
+                    '')
+                  ];
+                  ExecStart = "${getExe cfg.package} daemon --config ${configFile}";
+                  SupplementaryGroups =
+                    optionals wantsDocker [
+                      "docker"
+                    ]
+                    ++ optionals wantsPodman [
+                      "podman"
+                    ];
+                }
+                // optionalAttrs (instance.tokenFile != null) {
+                  EnvironmentFile = instance.tokenFile;
+                };
+              };
+          in
+          mapAttrs' mkRunnerService cfg.instances;
+      }
+    ))
+  ];
+}
diff --git a/nixos/modules/services/continuous-integration/act-runner/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/act-runner/gitea-actions-runner.nix
new file mode 100644
index 000000000000..9069d4bf958b
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/act-runner/gitea-actions-runner.nix
@@ -0,0 +1,12 @@
+{
+  imports = [
+    (import ./generic.nix {
+      attributeName = "gitea-actions-runner";
+      mainProgram = "act_runner";
+      name = "gitea";
+      prettyName = "Gitea";
+      runnerPrettyName = "Gitea Actions Runner";
+      srcUrl = "https://gitea.com/gitea/act_runner";
+    })
+  ];
+}
diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
deleted file mode 100644
index 48c66e7912a5..000000000000
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ /dev/null
@@ -1,309 +0,0 @@
-let
-  attributeName = "gitea-actions-runner";
-  mainProgram = "act_runner";
-  name = "gitea";
-  prettyName = "Gitea";
-  runnerPrettyName = "Gitea Actions Runner";
-  srcUrl = "https://gitea.com/gitea/act_runner";
-in
-{
-  config,
-  lib,
-  pkgs,
-  utils,
-  ...
-}:
-
-let
-  inherit (lib)
-    any
-    attrValues
-    concatStringsSep
-    escapeShellArg
-    getExe
-    hasInfix
-    hasSuffix
-    literalExpression
-    maintainers
-    mapAttrs'
-    mkEnableOption
-    mkIf
-    mkMerge
-    mkOption
-    mkPackageOption
-    nameValuePair
-    optionalAttrs
-    optionals
-    types
-    ;
-
-  inherit (types)
-    attrsOf
-    either
-    listOf
-    nullOr
-    package
-    path
-    str
-    submodule
-    ;
-
-  inherit (utils)
-    escapeSystemdPath
-    ;
-
-  cfg = config.services.${attributeName};
-
-  settingsFormat = pkgs.formats.yaml { };
-in
-{
-  meta.maintainers = with maintainers; [
-    hexa
-    sigmasquadron
-  ];
-
-  options.services.${attributeName} = {
-    package = mkPackageOption pkgs attributeName { };
-
-    instances = mkOption {
-      default = { };
-      description = ''
-        ${runnerPrettyName} instances.
-      '';
-      type = attrsOf (submodule {
-        options = {
-          enable = mkEnableOption "${runnerPrettyName} instance";
-
-          name = mkOption {
-            type = str;
-            example = literalExpression "config.networking.hostName";
-            description = ''
-              The name identifying the runner instance towards the ${prettyName} instance.
-            '';
-          };
-
-          url = mkOption {
-            type = str;
-            example = "https://forge.example.com";
-            description = ''
-              Base URL of your ${prettyName} instance.
-            '';
-          };
-
-          token = mkOption {
-            type = nullOr str;
-            default = null;
-            description = ''
-              Plain token to register at the configured ${prettyName} instance.
-            '';
-          };
-
-          tokenFile = mkOption {
-            type = nullOr (either str path);
-            default = null;
-            description = ''
-              Path to an environment file, containing the `TOKEN` environment
-              variable, that holds a token to register at the configured
-              ${prettyName} instance.
-            '';
-          };
-
-          labels = mkOption {
-            type = listOf str;
-            example = literalExpression ''
-              [
-                # provide a debian base with nodejs for actions
-                "debian-latest:docker://node:18-bullseye"
-                # fake the ubuntu name, because node provides no ubuntu builds
-                "ubuntu-latest:docker://node:18-bullseye"
-                # provide native execution on the host
-                #"native:host"
-              ]
-            '';
-            description = ''
-              Labels used to map jobs to their runtime environment. Changing these
-              labels currently requires a new registration token.
-
-              Many common actions require `bash`, `git` and `nodejs`, as well as a
-              filesystem that follows the filesystem hierarchy standard.
-            '';
-          };
-          settings = mkOption {
-            description = ''
-              Configuration for the `${mainProgram}` daemon.
-              See <${srcUrl}/src/branch/main/internal/pkg/config/config.example.yaml> for an example configuration.
-            '';
-
-            type = types.submodule {
-              freeformType = settingsFormat.type;
-            };
-
-            default = { };
-          };
-
-          hostPackages = mkOption {
-            type = listOf package;
-            default = with pkgs; [
-              bash
-              coreutils
-              curl
-              gawk
-              gitMinimal
-              gnused
-              nodejs
-              wget
-            ];
-            defaultText = literalExpression ''
-              with pkgs; [
-                bash
-                coreutils
-                curl
-                gawk
-                gitMinimal
-                gnused
-                nodejs
-                wget
-              ]
-            '';
-            description = ''
-              List of packages that are available to actions when the runner
-              is configured with a host execution label.
-            '';
-          };
-        };
-      });
-    };
-  };
-
-  config = mkMerge [
-    (mkIf (cfg.instances != { }) (
-      let
-        tokenXorTokenFile =
-          instance:
-          (instance.token == null && instance.tokenFile != null)
-          || (instance.token != null && instance.tokenFile == null);
-
-        # Check whether any runner instance label requires a container runtime.
-        # Empty label strings result in the upstream defined defaultLabels, which require docker.
-        hasDockerScheme =
-          instance: instance.labels == [ ] || any (label: hasInfix ":docker:" label) instance.labels;
-        anyWantsContainerRuntime = any hasDockerScheme (attrValues cfg.instances);
-
-        # provide shorthands for whether container runtimes are enabled and whether host execution is possible.
-        hasDocker = config.virtualisation.docker.enable;
-        hasPodman = config.virtualisation.podman.enable;
-        hasHostScheme = instance: any (label: hasSuffix ":host" label) instance.labels;
-      in
-      {
-        assertions = [
-          {
-            assertion = any tokenXorTokenFile (attrValues cfg.instances);
-            message = "${runnerPrettyName} instances may have either a `token` or a `tokenFile` configured, but not both simultaneously.";
-          }
-          {
-            assertion = anyWantsContainerRuntime -> hasDocker || hasPodman;
-            message = "At least one of the configured ${runnerPrettyName} instances require a container hypervisor, but neither Docker nor Podman are enabled.";
-          }
-        ];
-
-        systemd.services =
-          let
-            mkRunnerService =
-              id: instance:
-              let
-                wantsContainerRuntime = hasDockerScheme instance;
-                wantsHost = hasHostScheme instance;
-                wantsDocker = wantsContainerRuntime && hasDocker;
-                wantsPodman = wantsContainerRuntime && hasPodman;
-                configFile = settingsFormat.generate "config.yaml" instance.settings;
-              in
-              nameValuePair "${name}-runner-${escapeSystemdPath id}" {
-                inherit (instance) enable;
-                description = runnerPrettyName;
-                wants = [ "network-online.target" ];
-                after = [
-                  "network-online.target"
-                ]
-                ++ optionals wantsDocker [
-                  "docker.service"
-                ]
-                ++ optionals wantsPodman [
-                  "podman.service"
-                ];
-                wantedBy = [
-                  "multi-user.target"
-                ];
-                environment =
-                  optionalAttrs (instance.token != null) {
-                    TOKEN = "${instance.token}";
-                  }
-                  // optionalAttrs wantsPodman {
-                    DOCKER_HOST = "unix:///run/podman/podman.sock";
-                  }
-                  // {
-                    HOME = "/var/lib/${name}-runner/${id}";
-                  };
-                path =
-                  with pkgs;
-                  [
-                    coreutils
-                  ]
-                  ++ optionals wantsHost instance.hostPackages;
-                serviceConfig = {
-                  DynamicUser = true;
-                  User = "${name}-runner";
-                  StateDirectory = "${name}-runner";
-                  WorkingDirectory = "-/var/lib/${name}-runner/${id}";
-
-                  # act_runner might fail when the forge is restarted during an upgrade.
-                  Restart = "on-failure";
-                  RestartSec = 2;
-
-                  ExecStartPre = [
-                    (pkgs.writeShellScript "${name}-register-runner-${id}" ''
-                      export INSTANCE_DIR="$STATE_DIRECTORY/${id}"
-                      mkdir -vp "$INSTANCE_DIR"
-                      cd "$INSTANCE_DIR"
-
-                      # force reregistration on changed labels
-                      export LABELS_FILE="$INSTANCE_DIR/.labels"
-                      export LABELS_WANTED="$(echo ${escapeShellArg (concatStringsSep "\n" instance.labels)} | sort)"
-                      export LABELS_CURRENT="$(cat $LABELS_FILE 2>/dev/null || echo 0)"
-
-                      if [ ! -e "$INSTANCE_DIR/.runner" ] || [ "$LABELS_WANTED" != "$LABELS_CURRENT" ]; then
-                        # remove existing registration file, so that changing the labels forces a re-registration
-                        rm -v "$INSTANCE_DIR/.runner" || true
-
-                        # perform the registration
-                        ${getExe cfg.package} register --no-interactive \
-                          --instance ${escapeShellArg instance.url} \
-                          --token "$TOKEN" \
-                          --name ${escapeShellArg instance.name} \
-                          --labels ${escapeShellArg (concatStringsSep "," instance.labels)} \
-                          --config ${configFile}
-
-                        # and write back the configured labels
-                        echo "$LABELS_WANTED" > "$LABELS_FILE"
-                      fi
-
-                    '')
-                  ];
-                  ExecStart = "${getExe cfg.package} daemon --config ${configFile}";
-                  SupplementaryGroups =
-                    optionals wantsDocker [
-                      "docker"
-                    ]
-                    ++ optionals wantsPodman [
-                      "podman"
-                    ];
-                }
-                // optionalAttrs (instance.tokenFile != null) {
-                  EnvironmentFile = instance.tokenFile;
-                };
-              };
-          in
-          mapAttrs' mkRunnerService cfg.instances;
-      }
-    ))
-  ];
-}
