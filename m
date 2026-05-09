From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/forgejo-runner: init module
Date: Sat, 09 May 2026 08:36:54 +0000
Message-ID: <518320.patch.0df95736a5ac@nixpkgs.nixlore.dev>
In-Reply-To: <518320@nixpkgs.nixlore.dev>
References: <518320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518320/commits/0df95736a5ac0f827ad9daab56031cd3766c6bb1
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../continuous-integration/forgejo-runner.nix | 364 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/forgejo-runner.nix                |  64 +++
 4 files changed, 430 insertions(+)
 create mode 100644 nixos/modules/services/continuous-integration/forgejo-runner.nix
 create mode 100644 nixos/tests/forgejo-runner.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 718fb29d4d8d..37dea0821a9d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -509,6 +509,7 @@
   ./services/continuous-integration/buildbot/master.nix
   ./services/continuous-integration/buildbot/worker.nix
   ./services/continuous-integration/buildkite-agents.nix
+  ./services/continuous-integration/forgejo-runner.nix
   ./services/continuous-integration/gitea-actions-runner.nix
   ./services/continuous-integration/github-runners.nix
   ./services/continuous-integration/gitlab-runner/runner.nix
diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
new file mode 100644
index 000000000000..069731b33bf0
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/forgejo-runner.nix
@@ -0,0 +1,364 @@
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
+    all
+    any
+    attrByPath
+    attrValues
+    concatLists
+    filterAttrs
+    hasInfix
+    hasSuffix
+    literalExpression
+    mapAttrs
+    mapAttrs'
+    mapAttrsToList
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    nameValuePair
+    optionalAttrs
+    optionals
+    recursiveUpdate
+    types
+    ;
+
+  inherit (utils) escapeSystemdPath;
+
+  cfg = config.services.forgejo-runner;
+
+  settingsFormat = pkgs.formats.yaml { };
+
+  enabledInstances = filterAttrs (_: instance: instance.enable) cfg.instances;
+
+  credentialName = connectionName: "${escapeSystemdPath connectionName}-token";
+
+  runnerLabels =
+    instance:
+    let
+      labels =
+        attrByPath
+          [
+            "runner"
+            "labels"
+          ]
+          [ ]
+          instance.settings;
+    in
+    if builtins.isList labels then labels else [ ];
+
+  connectionLabels =
+    instance: concatLists (mapAttrsToList (_: connection: connection.labels) instance.connections);
+
+  instanceLabels = instance: runnerLabels instance ++ connectionLabels instance;
+
+  hasDockerScheme = instance: any (label: hasInfix ":docker://" label) (instanceLabels instance);
+
+  hasHostScheme = instance: any (label: hasSuffix ":host" label) (instanceLabels instance);
+
+  hasDocker = config.virtualisation.docker.enable;
+  hasPodman = config.virtualisation.podman.enable;
+
+  wantsContainerRuntime = any hasDockerScheme (attrValues enabledInstances);
+
+  tokenXorTokenFile =
+    connection:
+    (connection.token == null && connection.tokenFile != null)
+    || (connection.token != null && connection.tokenFile == null);
+
+  serverConnectionsInSettings =
+    instance:
+    let
+      server = instance.settings.server or { };
+    in
+    builtins.isAttrs server && server ? connections;
+
+  allConnections = concatLists (
+    mapAttrsToList (
+      instanceName: instance:
+      mapAttrsToList (connectionName: connection: {
+        inherit
+          instanceName
+          connectionName
+          connection
+          ;
+      }) instance.connections
+    ) enabledInstances
+  );
+
+  mkConnectionSettings =
+    connectionName: connection:
+    {
+      inherit (connection) url uuid;
+    }
+    // optionalAttrs (connection.labels != [ ]) {
+      inherit (connection) labels;
+    }
+    // optionalAttrs (connection.fetchInterval != null) {
+      fetch_interval = connection.fetchInterval;
+    }
+    // optionalAttrs (connection.token != null) {
+      inherit (connection) token;
+    }
+    // optionalAttrs (connection.tokenFile != null) {
+      token_url = "file:$CREDENTIALS_DIRECTORY/${credentialName connectionName}";
+    };
+in
+{
+  meta.maintainers = lib.teams.forgejo.members;
+
+  options.services.forgejo-runner = with types; {
+    package = mkPackageOption pkgs "forgejo-runner" { };
+
+    instances = mkOption {
+      default = { };
+      description = ''
+        Forgejo Runner instances.
+      '';
+      type = attrsOf (
+        submodule (
+          { name, ... }:
+          {
+            options = {
+              enable = mkEnableOption "Forgejo Runner instance";
+
+              settings = mkOption {
+                description = ''
+                  Configuration for `forgejo-runner daemon`.
+
+                  The `server.connections` section is generated from the
+                  [](#opt-services.forgejo-runner.instances._name_.connections)
+                  option.
+
+                  See <https://code.forgejo.org/forgejo/runner/src/branch/main/internal/pkg/config/config.example.yaml>
+                  for an example configuration.
+                '';
+                type = submodule {
+                  freeformType = settingsFormat.type;
+                };
+                default = {
+                  runner.name = name;
+                };
+                defaultText = literalExpression ''
+                  {
+                    runner.name = "<instance name>";
+                  }
+                '';
+                example = literalExpression ''
+                  {
+                    log.level = "info";
+                    runner.capacity = 2;
+                    container.network = "bridge";
+                    cache.enabled = true;
+                  }
+                '';
+              };
+
+              connections = mkOption {
+                default = { };
+                description = ''
+                  Forgejo server connections for this runner instance.
+                '';
+                type = attrsOf (submodule {
+                  options = {
+                    url = mkOption {
+                      type = str;
+                      example = "https://codeberg.org/";
+                      description = ''
+                        Base URL of the Forgejo instance.
+                      '';
+                    };
+
+                    uuid = mkOption {
+                      type = str;
+                      example = "33834eef-e758-48c4-a676-1745426747aa";
+                      description = ''
+                        UUID identifying this runner towards the Forgejo instance.
+                      '';
+                    };
+
+                    token = mkOption {
+                      type = nullOr str;
+                      default = null;
+                      description = ''
+                        Plain runner token for this connection.
+
+                        This is copied into the Nix store. Use
+                        [](#opt-services.forgejo-runner.instances._name_.connections._name_.tokenFile)
+                        for secrets.
+                      '';
+                    };
+
+                    tokenFile = mkOption {
+                      type = nullOr (either str path);
+                      default = null;
+                      description = ''
+                        Path to a file containing the runner token for this connection.
+                        The file is passed to the service with `LoadCredential`.
+                      '';
+                    };
+
+                    labels = mkOption {
+                      type = listOf str;
+                      default = [ ];
+                      example = literalExpression ''
+                        [
+                          "debian-latest:docker://node:22-bookworm"
+                          "ubuntu-latest:docker://node:22-bookworm"
+                          "native:host"
+                        ]
+                      '';
+                      description = ''
+                        Labels used to map jobs to their runtime environment.
+
+                        If empty, the runner falls back to labels declared in
+                        `settings.runner.labels`.
+                      '';
+                    };
+
+                    fetchInterval = mkOption {
+                      type = nullOr str;
+                      default = null;
+                      example = "30s";
+                      description = ''
+                        How often Forgejo Runner should ask this connection for pending jobs.
+                      '';
+                    };
+                  };
+                });
+              };
+
+              hostPackages = mkOption {
+                type = listOf package;
+                default = with pkgs; [
+                  bash
+                  coreutils
+                  curl
+                  gawk
+                  gitMinimal
+                  gnused
+                  nodejs
+                  wget
+                ];
+                defaultText = literalExpression ''
+                  with pkgs; [
+                    bash
+                    coreutils
+                    curl
+                    gawk
+                    gitMinimal
+                    gnused
+                    nodejs
+                    wget
+                  ]
+                '';
+                description = ''
+                  Packages available to actions when this runner has a host execution label.
+                '';
+              };
+            };
+          }
+        )
+      );
+    };
+  };
+
+  config = mkIf (cfg.instances != { }) {
+    assertions = [
+      {
+        assertion = all (instance: !instance.enable || instance.connections != { }) (
+          attrValues cfg.instances
+        );
+        message = "Enabled instances of forgejo-runner must define at least one connection.";
+      }
+      {
+        assertion = all ({ connection, ... }: tokenXorTokenFile connection) allConnections;
+        message = "Connections of forgejo-runner instances must have `token` or `tokenFile`, not both.";
+      }
+      {
+        assertion = all (instance: !serverConnectionsInSettings instance) (attrValues enabledInstances);
+        message = "Configure Forgejo Runner server connections with `services.forgejo-runner.instances.<name>.connections`, not `settings.server.connections`.";
+      }
+      {
+        assertion = wantsContainerRuntime -> hasDocker || hasPodman;
+        message = "Docker labels on forgejo-runner instances require either Docker or Podman.";
+      }
+    ];
+
+    systemd.services =
+      let
+        mkRunnerService =
+          name: instance:
+          let
+            wantsDockerScheme = hasDockerScheme instance;
+            wantsHost = hasHostScheme instance;
+            wantsDocker = wantsDockerScheme && hasDocker;
+            wantsPodman = wantsDockerScheme && hasPodman;
+            settings = recursiveUpdate instance.settings {
+              server.connections = mapAttrs mkConnectionSettings instance.connections;
+            };
+            configFile = settingsFormat.generate "forgejo-runner-${name}.yaml" settings;
+          in
+          nameValuePair "forgejo-runner-${escapeSystemdPath name}" {
+            inherit (instance) enable;
+            description = "Forgejo Runner";
+            wants = [ "network-online.target" ];
+            after = [
+              "network-online.target"
+            ]
+            ++ optionals wantsDocker [
+              "docker.service"
+            ]
+            ++ optionals wantsPodman [
+              "podman.service"
+            ];
+            wantedBy = [ "multi-user.target" ];
+            environment =
+              optionalAttrs wantsPodman {
+                DOCKER_HOST = "unix:///run/podman/podman.sock";
+              }
+              // {
+                HOME = "/var/lib/forgejo-runner/${name}";
+              };
+            path = [
+              pkgs.coreutils
+            ]
+            ++ optionals wantsHost instance.hostPackages;
+            serviceConfig = {
+              DynamicUser = true;
+              User = "forgejo-runner";
+              StateDirectory = "forgejo-runner";
+              WorkingDirectory = "-/var/lib/forgejo-runner/${name}";
+
+              Restart = "on-failure";
+              RestartSec = 2;
+
+              ExecStart = "${cfg.package}/bin/forgejo-runner daemon --config ${configFile}";
+              SupplementaryGroups =
+                optionals wantsDocker [
+                  "docker"
+                ]
+                ++ optionals wantsPodman [
+                  "podman"
+                ];
+            }
+            //
+              optionalAttrs (any (connection: connection.tokenFile != null) (attrValues instance.connections))
+                {
+                  LoadCredential = mapAttrsToList (
+                    connectionName: connection: "${credentialName connectionName}:${connection.tokenFile}"
+                  ) (filterAttrs (_: connection: connection.tokenFile != null) instance.connections);
+                };
+          };
+      in
+      mapAttrs' mkRunnerService enabledInstances;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 56c496713f21..d79bc1855c9d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -607,6 +607,7 @@ in
     inherit runTest;
     forgejoPackage = pkgs.forgejo-lts;
   };
+  forgejo-runner = runTest ./forgejo-runner.nix;
   freenet = runTest ./freenet.nix;
   freeswitch = runTest ./freeswitch.nix;
   freetube = discoverTests (import ./freetube.nix);
diff --git a/nixos/tests/forgejo-runner.nix b/nixos/tests/forgejo-runner.nix
new file mode 100644
index 000000000000..6f4a93e68402
--- /dev/null
+++ b/nixos/tests/forgejo-runner.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  ...
+}:
+
+{
+  name = "forgejo-runner";
+  meta.maintainers = lib.teams.forgejo.members;
+
+  nodes.machine = {
+    virtualisation.podman = {
+      enable = true;
+      dockerSocket.enable = true;
+    };
+
+    environment.etc."forgejo-runner-token".text = "0123456789abcdef0123456789abcdef01234567";
+
+    services.forgejo-runner.instances.codeberg = {
+      enable = true;
+      settings = {
+        log.level = "info";
+        runner = {
+          name = "test-runner";
+          capacity = 2;
+        };
+        container.network = "bridge";
+        cache.enabled = true;
+      };
+      connections.codeberg = {
+        url = "https://codeberg.org/";
+        uuid = "33834eef-e758-48c4-a676-1745426747aa";
+        tokenFile = "/etc/forgejo-runner-token";
+        labels = [
+          "ubuntu-latest:docker://ghcr.io/catthehacker/ubuntu:act-latest"
+        ];
+        fetchInterval = "30s";
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+
+    unit = machine.succeed("systemctl cat forgejo-runner-codeberg.service")
+    assert "LoadCredential=codeberg-token:/etc/forgejo-runner-token" in unit
+    assert "DOCKER_HOST=unix:///run/podman/podman.sock" in unit
+    assert "SupplementaryGroups=podman" in unit
+
+    config_path = machine.succeed(
+        "systemctl show forgejo-runner-codeberg.service -p ExecStart --value "
+        "| sed -n 's/.* --config \\([^ ;]*\\).*/\\1/p'"
+    ).strip()
+    config = machine.succeed(f"cat {config_path}")
+
+    assert "server:" in config
+    assert "connections:" in config
+    assert "codeberg:" in config
+    assert "url: https://codeberg.org/" in config
+    assert "uuid: 33834eef-e758-48c4-a676-1745426747aa" in config
+    assert "token_url: file:$CREDENTIALS_DIRECTORY/codeberg-token" in config
+    assert "fetch_interval: 30s" in config
+    assert "token: " not in config
+  '';
+}
