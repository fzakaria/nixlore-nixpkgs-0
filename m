From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/forgejo-runner: init
Date: Mon, 20 Jul 2026 18:50:47 +0000
Message-ID: <529621.c5025968260@nixpkgs.nixlore.dev>
In-Reply-To: <529621@nixpkgs.nixlore.dev>
References: <529621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529621#issuecomment-5025968260
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
git diff ebbed83ea980369df17fef7c6820c8f5d26fc1e5..d7729a36242f9f9c5b496c1ba21042cbccde8dcc -- nixos/modules/services/continuous-integration/forgejo-runner.nix
```
```diff
diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
index 7f5f15acd1f7..aa270dfc6806 100644
--- a/nixos/modules/services/continuous-integration/forgejo-runner.nix
+++ b/nixos/modules/services/continuous-integration/forgejo-runner.nix
@@ -10,6 +10,7 @@ let
   inherit (lib)
     foldlAttrs
     literalExpression
+    literalMD
     mkEnableOption
     mkIf
     mkOption
@@ -17,13 +18,13 @@ let
     mkRemovedOptionModule
     mkRenamedOptionModule
     nameValuePair
-    optionalAttrs
     optionals
     types
     ;
 
   cfg = config.services.forgejo-runner;
   settingsFormat = pkgs.formats.yaml { };
+  config' = config;
 
   # An option type for cfg.secrets that is like cfg.settings (free-form yaml), but limited
   # to just path and attrsOf path. It uses the same implementation primivites as
@@ -31,22 +32,14 @@ let
   # The alternative would be something like types.any, which is too weak, or a hard-coded
   # max-depth by chaining multiple types.oneOf and types.attrsOf together, which is both
   # longer in code and less future-proof.
-  pathType = types.pathWith {
-    inStore = false;
-    absolute = true;
-  };
   secretsTypeBase = types.oneOf [
-    pathType
+    types.externalPath
     (types.attrsOf secretsTypeBase)
   ];
   secretsType = secretsTypeBase // {
-    description = "nested attribute set of ${pathType.description}";
+    description = "nested attribute set of ${types.externalPath.description}";
   };
 
-  # provide shorthands for whether container runtimes are enabled
-  hasDocker = config.virtualisation.docker.enable;
-  hasPodman = config.virtualisation.podman.enable;
-  hasContainerRuntime = hasDocker || hasPodman;
   labels =
     instance:
     instance.settings.runner.labels
@@ -130,17 +123,31 @@ in
               '')
             ];
 
-            config = {
+            config = mkIf config.enable {
               assertions = [
                 {
-                  assertion = config.isDockerRunner -> hasContainerRuntime;
+                  assertion =
+                    lib.any (label: lib.hasInfix ":docker" label) (labels config)
+                    -> (
+                      config.runtimes.docker
+                      || config.runtimes.podman
+                      # Mute assertion as an escape hatch for end-users
+                      # that override our options.runtimes default.
+                      || options.runtimes.docker.highestPrio < (lib.mkOptionDefault { }).priority
+                      || options.runtimes.podman.highestPrio < (lib.mkOptionDefault { }).priority
+                    );
                   message = ''
                     The option `${options.settings}' has at least one label of
-                    type `:docker:' configured, but no compatible container runtime enabled.
+                    type `docker' configured, but no compatible container runtime enabled.
 
                     You need to enable either
                     `config.virtualisation.docker.enable' or
                     `config.virtualisation.podman.enable'.
+
+                    If you are absolutely sure what you are doing
+                    and are certain this is wrong, may can set
+                    `${options.runtimes.docker}' or
+                    `${options.runtimes.podman}' to dismiss this assertion.
                   '';
                 }
               ]
@@ -171,6 +178,8 @@ in
                   options = {
                     runner = {
                       labels = mkOption {
+                        # TODO: Support new attrset format (yaml map)
+                        # https://code.forgejo.org/forgejo/runner/pulls/1571
                         type = types.listOf types.str;
                         example = literalExpression ''
                           [
@@ -188,10 +197,16 @@ in
                           Many common actions require {command}`bash`, {command}`git` and {command}`node`,
                           as well as a filesystem that follows the filesystem hierarchy standard.
 
-                          If you specify a label of type `:docker:`, the resulting runner service
+                          If you specify a label of type `docker`, the resulting runner service
                           will be automatically added to the *Podman* or *Docker* group.
 
                           See <https://forgejo.org/docs/latest/admin/actions/configuration/#choosing-labels>.
+
+                          ::: {.note}
+                          Labels of type [`lxc`] are currently not supported.
+                          :::
+
+                          [`lxc`]: https://forgejo.org/docs/latest/admin/actions/configuration/#lxc
                         '';
                       };
                     };
@@ -247,7 +262,7 @@ in
 
                                       Hint:
                                       `${options.secrets}.server.connections.${name}.token_url' will set
-                                      `${options.settings}.settings.server.connections.${name}.token_url' for you.
+                                      `${options.settings}.server.connections.${name}.token_url' for you.
                                     '';
                                   }
                                 ];
@@ -348,7 +363,7 @@ in
                 '';
                 description = ''
                   List of packages, that are available to your workflow and actions, when the
-                  runner is configured with a label of type `:host`.
+                  runner is configured with a label of type `host` ({option}`${options.runtimes.host}`).
 
                   ::: {.note}
                   {command}`gitMinimal` is always part of the environment because {command}`forgejo-runner`
@@ -358,20 +373,55 @@ in
                 '';
               };
 
-              isDockerRunner = mkOption {
-                internal = true;
-                readOnly = true;
-                type = types.bool;
-                default = lib.any (label: lib.hasInfix ":docker:" label) (labels config);
-                description = "Whether this instance has at least one label of type `:docker:`.";
-              };
+              runtimes = {
+                host = mkOption {
+                  type = types.bool;
+                  default = lib.any (label: lib.hasSuffix ":host" label) (labels config);
+                  defaultText = literalMD "Whether this instance has at least one label with suffix `:host`.";
+                  description = ''
+                    Whether to configure the systemd service for jobs with the backend of type `host`.
+
+                    ::: {.warning}
+                    Setting this will override the automatic detection and safeguards.
+                    :::
+                  '';
+                };
 
-              isHostRunner = mkOption {
-                internal = true;
-                readOnly = true;
-                type = types.bool;
-                default = lib.any (label: lib.hasSuffix ":host" label) (labels config);
-                description = "Whether this instance has at least one label of type `:host`.";
+                docker = mkOption {
+                  type = types.bool;
+                  default =
+                    lib.any (label: lib.hasInfix ":docker" label) (labels config)
+                    && config'.virtualisation.docker.enable;
+                  defaultText = literalMD ''
+                    Whether this instance has at least one label with infix `:docker`
+                    and {option}`config.virtualisation.docker.enable` set to `true`.
+                  '';
+                  description = ''
+                    Whether to configure the systemd service to work with Docker.
+
+                    ::: {.warning}
+                    Setting this will override the automatic detection and safeguards.
+                    :::
+                  '';
+                };
+
+                podman = mkOption {
+                  type = types.bool;
+                  default =
+                    lib.any (label: lib.hasInfix ":docker" label) (labels config)
+                    && config'.virtualisation.podman.enable;
+                  defaultText = literalMD ''
+                    Whether this instance has at least one label with infix `:docker`
+                    and {option}`config.virtualisation.podman.enable` set to `true`.
+                  '';
+                  description = ''
+                    Whether to configure the systemd service to work with Podman.
+
+                    ::: {.warning}
+                    Setting this will override the automatic detection and safeguards.
+                    :::
+                  '';
+                };
               };
 
               configFile = mkOption {
@@ -420,10 +470,11 @@ in
         after = [
           "network-online.target"
         ]
-        ++ optionals (instance.isDockerRunner && hasDocker) [
+        ++ optionals instance.runtimes.docker [
           "docker.service"
         ]
-        ++ optionals (instance.isDockerRunner && hasPodman) [
+        ++ optionals instance.runtimes.podman [
+          # TODO: Add support for rootless Podman
           "podman.service"
         ];
         wantedBy = [
@@ -431,12 +482,8 @@ in
         ];
         environment = {
           HOME = "/var/lib/forgejo-runner/${name}";
-        }
-        // optionalAttrs (instance.isDockerRunner && hasPodman) {
-          # TODO: Add support for rootless Podman
-          DOCKER_HOST = "unix:///run/podman/podman.sock";
         };
-        path = optionals instance.isHostRunner instance.hostPackages ++ [ pkgs.gitMinimal ];
+        path = optionals instance.runtimes.host instance.hostPackages ++ [ pkgs.gitMinimal ];
 
         serviceConfig = {
           DynamicUser = true;
@@ -447,7 +494,7 @@ in
           # which has the side-effect of setting nosuid and noexec as mount option.
           # Users of host runners expect to be able to execute scripts in their
           # pipeline, so we override the noexec mount option by setting ExecPaths.
-          ExecPaths = optionals instance.isHostRunner [ "/var/lib/forgejo-runner/${name}" ];
+          ExecPaths = optionals instance.runtimes.host [ "/var/lib/forgejo-runner/${name}" ];
           ExecStart = toString [
             (lib.getExe cfg.package)
             "daemon"
@@ -463,10 +510,10 @@ in
           ) instance.secrets;
 
           SupplementaryGroups =
-            optionals (instance.isDockerRunner && hasDocker) [
+            optionals instance.runtimes.docker [
               "docker"
             ]
-            ++ optionals (instance.isDockerRunner && hasPodman) [
+            ++ optionals instance.runtimes.podman [
               "podman"
             ];
         };

```
Full git range-diff
```shellSession
$ git range-diff master ebbed83ea980369df17fef7c6820c8f5d26fc1e5 d7729a36242f9f9c5b496c1ba21042cbccde8dcc
```
```
1:  48f87539d9cf ! 1:  2e22da095d18 nixos/forgejo-runner: init
    @@ Commit message
      ## nixos/doc/manual/release-notes/rl-2611.section.md ##
     @@
      
    - - [scx_loader](https://github.com/sched-ext/scx-loader), a system daemon and DBus-based loader for sched_ext schedulers. `scxctl` is the command-line client for interacting with the loader, allowing users to switch schedulers, modes, and arguments dynamically. Available as [services.scx-loader](#opt-services.scx-loader.enable)
    + - [Koito](https://koito.io/), a modern, themeable scrobbler that you can use with any program that scrobbles to a custom ListenBrainz URL. Available as [services.koito](#opt-services.koito.enable).
      
     +- [Forgejo Runner](https://forgejo.org/docs/latest/admin/actions/), a daemon for Forgejo Actions. Available as [services.forgejo-runner](#opt-services.forgejo-runner.instances).
     +
      - [FlapAlerted](https://github.com/Kioubit/FlapAlerted), detects BGP flapping events and provides statistics based on BGP update messages. Available as [services.flap-alerted](#opt-services.flap-alerted.enable).
      
    - ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
    + - [gocron](https://github.com/flohoss/gocron), a task scheduler with web interface. Available as [services.gocron](#opt-services.gocron.enable).
     
      ## nixos/modules/module-list.nix ##
     @@
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +  inherit (lib)
     +    foldlAttrs
     +    literalExpression
    ++    literalMD
     +    mkEnableOption
     +    mkIf
     +    mkOption
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +    mkRemovedOptionModule
     +    mkRenamedOptionModule
     +    nameValuePair
    -+    optionalAttrs
     +    optionals
     +    types
     +    ;
     +
     +  cfg = config.services.forgejo-runner;
     +  settingsFormat = pkgs.formats.yaml { };
    ++  config' = config;
     +
     +  # An option type for cfg.secrets that is like cfg.settings (free-form yaml), but limited
     +  # to just path and attrsOf path. It uses the same implementation primivites as
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +  # The alternative would be something like types.any, which is too weak, or a hard-coded
     +  # max-depth by chaining multiple types.oneOf and types.attrsOf together, which is both
     +  # longer in code and less future-proof.
    -+  pathType = types.pathWith {
    -+    inStore = false;
    -+    absolute = true;
    -+  };
     +  secretsTypeBase = types.oneOf [
    -+    pathType
    ++    types.externalPath
     +    (types.attrsOf secretsTypeBase)
     +  ];
     +  secretsType = secretsTypeBase // {
    -+    description = "nested attribute set of ${pathType.description}";
    ++    description = "nested attribute set of ${types.externalPath.description}";
     +  };
     +
    -+  # provide shorthands for whether container runtimes are enabled
    -+  hasDocker = config.virtualisation.docker.enable;
    -+  hasPodman = config.virtualisation.podman.enable;
    -+  hasContainerRuntime = hasDocker || hasPodman;
     +  labels =
     +    instance:
     +    instance.settings.runner.labels
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +              '')
     +            ];
     +
    -+            config = {
    ++            config = mkIf config.enable {
     +              assertions = [
     +                {
    -+                  assertion = config.isDockerRunner -> hasContainerRuntime;
    ++                  assertion =
    ++                    lib.any (label: lib.hasInfix ":docker" label) (labels config)
    ++                    -> (
    ++                      config.runtimes.docker
    ++                      || config.runtimes.podman
    ++                      # Mute assertion as an escape hatch for end-users
    ++                      # that override our options.runtimes default.
    ++                      || options.runtimes.docker.highestPrio < (lib.mkOptionDefault { }).priority
    ++                      || options.runtimes.podman.highestPrio < (lib.mkOptionDefault { }).priority
    ++                    );
     +                  message = ''
     +                    The option `${options.settings}' has at least one label of
    -+                    type `:docker:' configured, but no compatible container runtime enabled.
    ++                    type `docker' configured, but no compatible container runtime enabled.
     +
     +                    You need to enable either
     +                    `config.virtualisation.docker.enable' or
     +                    `config.virtualisation.podman.enable'.
    ++
    ++                    If you are absolutely sure what you are doing
    ++                    and are certain this is wrong, may can set
    ++                    `${options.runtimes.docker}' or
    ++                    `${options.runtimes.podman}' to dismiss this assertion.
     +                  '';
     +                }
     +              ]
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +                  options = {
     +                    runner = {
     +                      labels = mkOption {
    ++                        # TODO: Support new attrset format (yaml map)
    ++                        # https://code.forgejo.org/forgejo/runner/pulls/1571
     +                        type = types.listOf types.str;
     +                        example = literalExpression ''
     +                          [
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +                          Many common actions require {command}`bash`, {command}`git` and {command}`node`,
     +                          as well as a filesystem that follows the filesystem hierarchy standard.
     +
    -+                          If you specify a label of type `:docker:`, the resulting runner service
    ++                          If you specify a label of type `docker`, the resulting runner service
     +                          will be automatically added to the *Podman* or *Docker* group.
     +
     +                          See <https://forgejo.org/docs/latest/admin/actions/configuration/#choosing-labels>.
    ++
    ++                          ::: {.note}
    ++                          Labels of type [`lxc`] are currently not supported.
    ++                          :::
    ++
    ++                          [`lxc`]: https://forgejo.org/docs/latest/admin/actions/configuration/#lxc
     +                        '';
     +                      };
     +                    };
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +
     +                                      Hint:
     +                                      `${options.secrets}.server.connections.${name}.token_url' will set
    -+                                      `${options.settings}.settings.server.connections.${name}.token_url' for you.
    ++                                      `${options.settings}.server.connections.${name}.token_url' for you.
     +                                    '';
     +                                  }
     +                                ];
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +                '';
     +                description = ''
     +                  List of packages, that are available to your workflow and actions, when the
    -+                  runner is configured with a label of type `:host`.
    ++                  runner is configured with a label of type `host` ({option}`${options.runtimes.host}`).
     +
     +                  ::: {.note}
     +                  {command}`gitMinimal` is always part of the environment because {command}`forgejo-runner`
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +                '';
     +              };
     +
    -+              isDockerRunner = mkOption {
    -+                internal = true;
    -+                readOnly = true;
    -+                type = types.bool;
    -+                default = lib.any (label: lib.hasInfix ":docker:" label) (labels config);
    -+                description = "Whether this instance has at least one label of type `:docker:`.";
    -+              };
    ++              runtimes = {
    ++                host = mkOption {
    ++                  type = types.bool;
    ++                  default = lib.any (label: lib.hasSuffix ":host" label) (labels config);
    ++                  defaultText = literalMD "Whether this instance has at least one label with suffix `:host`.";
    ++                  description = ''
    ++                    Whether to configure the systemd service for jobs with the backend of type `host`.
    ++
    ++                    ::: {.warning}
    ++                    Setting this will override the automatic detection and safeguards.
    ++                    :::
    ++                  '';
    ++                };
     +
    -+              isHostRunner = mkOption {
    -+                internal = true;
    -+                readOnly = true;
    -+                type = types.bool;
    -+                default = lib.any (label: lib.hasSuffix ":host" label) (labels config);
    -+                description = "Whether this instance has at least one label of type `:host`.";
    ++                docker = mkOption {
    ++                  type = types.bool;
    ++                  default =
    ++                    lib.any (label: lib.hasInfix ":docker" label) (labels config)
    ++                    && config'.virtualisation.docker.enable;
    ++                  defaultText = literalMD ''
    ++                    Whether this instance has at least one label with infix `:docker`
    ++                    and {option}`config.virtualisation.docker.enable` set to `true`.
    ++                  '';
    ++                  description = ''
    ++                    Whether to configure the systemd service to work with Docker.
    ++
    ++                    ::: {.warning}
    ++                    Setting this will override the automatic detection and safeguards.
    ++                    :::
    ++                  '';
    ++                };
    ++
    ++                podman = mkOption {
    ++                  type = types.bool;
    ++                  default =
    ++                    lib.any (label: lib.hasInfix ":docker" label) (labels config)
    ++                    && config'.virtualisation.podman.enable;
    ++                  defaultText = literalMD ''
    ++                    Whether this instance has at least one label with infix `:docker`
    ++                    and {option}`config.virtualisation.podman.enable` set to `true`.
    ++                  '';
    ++                  description = ''
    ++                    Whether to configure the systemd service to work with Podman.
    ++
    ++                    ::: {.warning}
    ++                    Setting this will override the automatic detection and safeguards.
    ++                    :::
    ++                  '';
    ++                };
     +              };
     +
     +              configFile = mkOption {
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +        after = [
     +          "network-online.target"
     +        ]
    -+        ++ optionals (instance.isDockerRunner && hasDocker) [
    ++        ++ optionals instance.runtimes.docker [
     +          "docker.service"
     +        ]
    -+        ++ optionals (instance.isDockerRunner && hasPodman) [
    ++        ++ optionals instance.runtimes.podman [
    ++          # TODO: Add support for rootless Podman
     +          "podman.service"
     +        ];
     +        wantedBy = [
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +        ];
     +        environment = {
     +          HOME = "/var/lib/forgejo-runner/${name}";
    -+        }
    -+        // optionalAttrs (instance.isDockerRunner && hasPodman) {
    -+          # TODO: Add support for rootless Podman
    -+          DOCKER_HOST = "unix:///run/podman/podman.sock";
     +        };
    -+        path = optionals instance.isHostRunner instance.hostPackages ++ [ pkgs.gitMinimal ];
    ++        path = optionals instance.runtimes.host instance.hostPackages ++ [ pkgs.gitMinimal ];
     +
     +        serviceConfig = {
     +          DynamicUser = true;
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +          # which has the side-effect of setting nosuid and noexec as mount option.
     +          # Users of host runners expect to be able to execute scripts in their
     +          # pipeline, so we override the noexec mount option by setting ExecPaths.
    -+          ExecPaths = optionals instance.isHostRunner [ "/var/lib/forgejo-runner/${name}" ];
    ++          ExecPaths = optionals instance.runtimes.host [ "/var/lib/forgejo-runner/${name}" ];
     +          ExecStart = toString [
     +            (lib.getExe cfg.package)
     +            "daemon"
    @@ nixos/modules/services/continuous-integration/forgejo-runner.nix (new)
     +          ) instance.secrets;
     +
     +          SupplementaryGroups =
    -+            optionals (instance.isDockerRunner && hasDocker) [
    ++            optionals instance.runtimes.docker [
     +              "docker"
     +            ]
    -+            ++ optionals (instance.isDockerRunner && hasPodman) [
    ++            ++ optionals instance.runtimes.podman [
     +              "podman"
     +            ];
     +        };
2:  ebbed83ea980 = 2:  d7729a36242f nixos/tests/forgejo: test `nixos/forgejo-runner`
```
---

> There is also [code.forgejo.org/forgejo/runner/pulls/1571](https://code.forgejo.org/forgejo/runner/pulls/1571) which added yet another way to specify runner labels. We probably want to extend the module to support that too.

I would like to defer this to a follow-up PR.
