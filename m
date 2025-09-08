From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gnuetzi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/28] docs: gitlab-runner with example
Date: Mon, 08 Sep 2025 09:46:45 +0000
Message-ID: <441161.patch.0d876f62c416@nixpkgs.nixlore.dev>
In-Reply-To: <441161@nixpkgs.nixlore.dev>
References: <441161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441161/commits/0d876f62c41693c963226176d67640378ca62356
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |   3 +
 nixos/modules/module-list.nix                 |   2 +-
 .../continuous-integration/gitlab-runner.nix  | 897 ------------------
 .../example/get-podman-config-files.nix       |  24 +
 .../example/runner-prebuild-script.nix        |  84 ++
 .../gitlab-runner/example/runner.nix          | 311 ++++++
 .../gitlab-runner/runner.md                   |  72 ++
 .../gitlab-runner/runner.nix                  | 897 ++++++++++++++++++
 nixos/modules/services/misc/gitlab.md         |   8 +
 9 files changed, 1400 insertions(+), 898 deletions(-)
 delete mode 100644 nixos/modules/services/continuous-integration/gitlab-runner.nix
 create mode 100644 nixos/modules/services/continuous-integration/gitlab-runner/example/get-podman-config-files.nix
 create mode 100644 nixos/modules/services/continuous-integration/gitlab-runner/example/runner-prebuild-script.nix
 create mode 100644 nixos/modules/services/continuous-integration/gitlab-runner/example/runner.nix
 create mode 100644 nixos/modules/services/continuous-integration/gitlab-runner/runner.md
 create mode 100644 nixos/modules/services/continuous-integration/gitlab-runner/runner.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index e7a60706ecfe..1add75cd1335 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -38,6 +38,9 @@
   "module-boot-plymouth-tpm2-totp-quick-start-enable": [
     "index.html#module-boot-plymouth-tpm2-totp-quick-start-enable"
   ],
+  "module-service-gitlab-runner": [
+    "index.html#module-service-gitlab-runner#module-service-gitlab-runner"
+  ],
   "sec-override-nixos-test": [
     "index.html#sec-override-nixos-test"
   ],
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 196871d14b22..47200a3863c7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -499,7 +499,7 @@
   ./services/continuous-integration/buildkite-agents.nix
   ./services/continuous-integration/gitea-actions-runner.nix
   ./services/continuous-integration/github-runners.nix
-  ./services/continuous-integration/gitlab-runner.nix
+  ./services/continuous-integration/gitlab-runner/runner.nix
   ./services/continuous-integration/gocd-agent/default.nix
   ./services/continuous-integration/gocd-server/default.nix
   ./services/continuous-integration/hercules-ci-agent/default.nix
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
deleted file mode 100644
index 8361ce7f71d4..000000000000
--- a/nixos/modules/services/continuous-integration/gitlab-runner.nix
+++ /dev/null
@@ -1,897 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  inherit (builtins)
-    hashString
-    map
-    substring
-    toJSON
-    toString
-    unsafeDiscardStringContext
-    ;
-
-  inherit (lib)
-    any
-    assertMsg
-    attrValues
-    concatStringsSep
-    escapeShellArg
-    filterAttrs
-    hasPrefix
-    isStorePath
-    literalExpression
-    mapAttrs'
-    mapAttrsToList
-    mkDefault
-    mkEnableOption
-    mkIf
-    mkOption
-    mkPackageOption
-    mkRemovedOptionModule
-    mkRenamedOptionModule
-    nameValuePair
-    optional
-    optionalAttrs
-    optionals
-    teams
-    toShellVar
-    types
-    ;
-
-  cfg = config.services.gitlab-runner;
-  hasDocker = config.virtualisation.docker.enable;
-  hasPodman = config.virtualisation.podman.enable && config.virtualisation.podman.dockerSocket.enable;
-
-  /*
-    The whole logic of this module is to diff the hashes of the desired vs existing runners
-    The hash is recorded in the runner's name because we can't do better yet
-    See https://gitlab.com/gitlab-org/gitlab-runner/-/issues/29350 for more details
-  */
-  genRunnerName =
-    name: service:
-    let
-      hash = substring 0 12 (hashString "md5" (unsafeDiscardStringContext (toJSON service)));
-    in
-    if service ? description && service.description != null then
-      "${hash} ${service.description}"
-    else
-      "${name}_${config.networking.hostName}_${hash}";
-
-  hashedServices = mapAttrs' (
-    name: service: nameValuePair (genRunnerName name service) service
-  ) cfg.services;
-  configPath = ''"$HOME"/.gitlab-runner/config.toml'';
-  configureScript = pkgs.writeShellApplication {
-    name = "gitlab-runner-configure";
-    runtimeInputs = [
-      cfg.package
-    ]
-    ++ (with pkgs; [
-      bash
-      gawk
-      jq
-      moreutils
-      remarshal
-      util-linux
-      perl
-      python3
-    ]);
-    text =
-      if (cfg.configFile != null) then
-        ''
-          cp ${cfg.configFile} ${configPath}
-          # make config file readable by service
-          chown -R --reference="$HOME" "$(dirname ${configPath})"
-        ''
-      else
-        ''
-          export CONFIG_FILE=${configPath}
-
-          mkdir -p "$(dirname ${configPath})"
-          touch ${configPath}
-
-          # update global options
-          remarshal --if toml --of json --stringify ${configPath} \
-            | jq -cM 'with_entries(select([.key] | inside(["runners"])))' \
-            | jq -scM '.[0] + .[1]' - <(echo ${escapeShellArg (toJSON cfg.settings)}) \
-            | remarshal --if json --of toml \
-            | sponge ${configPath}
-
-          # remove no longer existing services
-          gitlab-runner verify --delete
-
-          ${toShellVar "NEEDED_SERVICES" (lib.mapAttrs (name: value: 1) hashedServices)}
-
-          declare -A REGISTERED_SERVICES
-
-          while IFS="," read -r name token;
-          do
-            REGISTERED_SERVICES["$name"]="$token"
-          done < <(gitlab-runner --log-format json list 2>&1 | grep Token  | jq -r '.msg +"," + .Token')
-
-          echo "NEEDED_SERVICES: " "''${!NEEDED_SERVICES[@]}"
-          echo "REGISTERED_SERVICES:" "''${!REGISTERED_SERVICES[@]}"
-
-          # difference between current and desired state
-          declare -A NEW_SERVICES
-          for name in "''${!NEEDED_SERVICES[@]}"; do
-            if [ ! -v 'REGISTERED_SERVICES[$name]' ]; then
-              NEW_SERVICES[$name]=1
-            fi
-          done
-
-          declare -A OLD_SERVICES
-          # shellcheck disable=SC2034
-          for name in "''${!REGISTERED_SERVICES[@]}"; do
-            if [ ! -v 'NEEDED_SERVICES[$name]' ]; then
-              OLD_SERVICES[$name]=1
-            fi
-          done
-
-          # register new services
-          ${concatStringsSep "\n" (
-            mapAttrsToList (name: service: ''
-              # TODO so here we should mention NEW_SERVICES
-              if [ -v 'NEW_SERVICES["${name}"]' ] ; then
-                bash -c ${
-                  escapeShellArg (
-                    concatStringsSep " \\\n " (
-                      [
-                        "set -a && source ${
-                          if service.registrationConfigFile != null then
-                            service.registrationConfigFile
-                          else
-                            service.authenticationTokenConfigFile
-                        } &&"
-                        "gitlab-runner register"
-                        "--non-interactive"
-                        "--name '${name}'"
-                        "--executor ${service.executor}"
-                        "--limit ${toString service.limit}"
-                        "--request-concurrency ${toString service.requestConcurrency}"
-                      ]
-                      ++ optional (
-                        service.authenticationTokenConfigFile == null
-                      ) "--maximum-timeout ${toString service.maximumTimeout}"
-                      ++ service.registrationFlags
-                      ++ optional (service.buildsDir != null) "--builds-dir ${service.buildsDir}"
-                      ++ optional (service.cloneUrl != null) "--clone-url ${service.cloneUrl}"
-                      ++ optional (
-                        service.preGetSourcesScript != null
-                      ) "--pre-get-sources-script ${service.preGetSourcesScript}"
-                      ++ optional (
-                        service.postGetSourcesScript != null
-                      ) "--post-get-sources-script ${service.postGetSourcesScript}"
-                      ++ optional (service.preBuildScript != null) "--pre-build-script ${service.preBuildScript}"
-                      ++ optional (service.postBuildScript != null) "--post-build-script ${service.postBuildScript}"
-                      ++ optional (
-                        service.authenticationTokenConfigFile == null && service.tagList != [ ]
-                      ) "--tag-list ${concatStringsSep "," service.tagList}"
-                      ++ optional (service.authenticationTokenConfigFile == null && service.runUntagged) "--run-untagged"
-                      ++ optional (
-                        service.authenticationTokenConfigFile == null && service.protected
-                      ) "--access-level ref_protected"
-                      ++ optional service.debugTraceDisabled "--debug-trace-disabled"
-                      ++ map (e: "--env ${escapeShellArg e}") (
-                        mapAttrsToList (name: value: "${name}=${value}") service.environmentVariables
-                      )
-                      ++ optionals (hasPrefix "docker" service.executor) (
-                        assert (
-                          assertMsg (
-                            service.dockerImage != null
-                          ) "dockerImage option is required for ${service.executor} executor (${name})"
-                        );
-                        [ "--docker-image ${service.dockerImage}" ]
-                        ++ optional service.dockerDisableCache "--docker-disable-cache"
-                        ++ optional service.dockerPrivileged "--docker-privileged"
-                        ++ optional (service.dockerPullPolicy != null) "--docker-pull-policy ${service.dockerPullPolicy}"
-                        ++ map (v: "--docker-volumes ${escapeShellArg v}") service.dockerVolumes
-                        ++ map (v: "--docker-extra-hosts ${escapeShellArg v}") service.dockerExtraHosts
-                        ++ map (v: "--docker-allowed-images ${escapeShellArg v}") service.dockerAllowedImages
-                        ++ map (v: "--docker-allowed-services ${escapeShellArg v}") service.dockerAllowedServices
-                      )
-                    )
-                  )
-                } && sleep 1 || exit 1
-              fi
-            '') hashedServices
-          )}
-
-          # check key is in array https://stackoverflow.com/questions/30353951/how-to-check-if-dictionary-contains-a-key-in-bash
-
-          echo "NEW_SERVICES: ''${NEW_SERVICES[*]}"
-          echo "OLD_SERVICES: ''${OLD_SERVICES[*]}"
-          # unregister old services
-          for NAME in "''${!OLD_SERVICES[@]}"
-          do
-            [ -n "$NAME" ] && gitlab-runner unregister \
-              --name "$NAME" && sleep 1
-          done
-
-          # make config file readable by service
-          chown -R --reference="$HOME" "$(dirname ${configPath})"
-        '';
-  };
-  startScript = pkgs.writeShellScriptBin "gitlab-runner-start" ''
-    export CONFIG_FILE=${configPath}
-    exec gitlab-runner run --working-directory $HOME
-  '';
-in
-{
-  options.services.gitlab-runner = {
-    enable = mkEnableOption "Gitlab Runner";
-    configFile = mkOption {
-      type = types.nullOr types.path;
-      default = null;
-      description = ''
-        Configuration file for gitlab-runner.
-
-        {option}`configFile` takes precedence over {option}`services`.
-        {option}`checkInterval` and {option}`concurrent` will be ignored too.
-
-        This option is deprecated, please use {option}`services` instead.
-        You can use {option}`registrationConfigFile` and
-        {option}`registrationFlags`
-        for settings not covered by this module.
-      '';
-    };
-    settings = mkOption {
-      type = types.submodule {
-        freeformType = (pkgs.formats.json { }).type;
-      };
-      default = { };
-      description = ''
-        Global gitlab-runner configuration. See
-        <https://docs.gitlab.com/runner/configuration/advanced-configuration.html#the-global-section>
-        for supported values.
-      '';
-    };
-    gracefulTermination = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Finish all remaining jobs before stopping.
-        If not set gitlab-runner will stop immediately without waiting
-        for jobs to finish, which will lead to failed builds.
-      '';
-    };
-    gracefulTimeout = mkOption {
-      type = types.str;
-      default = "infinity";
-      example = "5min 20s";
-      description = ''
-        Time to wait until a graceful shutdown is turned into a forceful one.
-      '';
-    };
-    package = mkPackageOption pkgs "gitlab-runner" {
-      example = "gitlab-runner_1_11";
-    };
-    extraPackages = mkOption {
-      type = types.listOf types.package;
-      default = [ ];
-      description = ''
-        Extra packages to add to `PATH` for the `gitlab-runner` process.
-        These packages won't be added to the system, use `environment.systemPackages` for that.
-      '';
-    };
-    services = mkOption {
-      description = "GitLab Runner services.";
-      default = { };
-      example = literalExpression ''
-        {
-          # runner for building in docker via host's nix-daemon
-          # nix store will be readable in runner, might be insecure
-          nix = {
-            # File should contain at least these two variables:
-            # - `CI_SERVER_URL`
-            # - `REGISTRATION_TOKEN`
-            #
-            # NOTE: Support for runner registration tokens will be removed in GitLab 18.0.
-            # Please migrate to runner authentication tokens soon. For reference, the example
-            # runners below this one are configured with authentication tokens instead.
-            registrationConfigFile = "/run/secrets/gitlab-runner-registration";
-
-            dockerImage = "alpine";
-            dockerVolumes = [
-              "/nix/store:/nix/store:ro"
-              "/nix/var/nix/db:/nix/var/nix/db:ro"
-              "/nix/var/nix/daemon-socket:/nix/var/nix/daemon-socket:ro"
-            ];
-            dockerDisableCache = true;
-            preBuildScript = pkgs.writeScript "setup-container" '''
-              mkdir -p -m 0755 /nix/var/log/nix/drvs
-              mkdir -p -m 0755 /nix/var/nix/gcroots
-              mkdir -p -m 0755 /nix/var/nix/profiles
-              mkdir -p -m 0755 /nix/var/nix/temproots
-              mkdir -p -m 0755 /nix/var/nix/userpool
-              mkdir -p -m 1777 /nix/var/nix/gcroots/per-user
-              mkdir -p -m 1777 /nix/var/nix/profiles/per-user
-              mkdir -p -m 0755 /nix/var/nix/profiles/per-user/root
-              mkdir -p -m 0700 "$HOME/.nix-defexpr"
-
-              . ''${pkgs.nix}/etc/profile.d/nix.sh
-
-              ''${pkgs.nix}/bin/nix-env -i ''${concatStringsSep " " (with pkgs; [ nix cacert git openssh ])}
-
-              ''${pkgs.nix}/bin/nix-channel --add https://channels.nixos.org/nixpkgs-unstable
-              ''${pkgs.nix}/bin/nix-channel --update nixpkgs
-            ''';
-            environmentVariables = {
-              ENV = "/etc/profile";
-              USER = "root";
-              NIX_REMOTE = "daemon";
-              PATH = "/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/bin:/sbin:/usr/bin:/usr/sbin";
-              NIX_SSL_CERT_FILE = "/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt";
-            };
-            tagList = [ "nix" ];
-          };
-          # runner for building docker images
-          docker-images = {
-            # File should contain at least these two variables:
-            # `CI_SERVER_URL`
-            # `CI_SERVER_TOKEN`
-            authenticationTokenConfigFile = "/run/secrets/gitlab-runner-docker-images-token-env";
-
-            dockerImage = "docker:stable";
-            dockerVolumes = [
-              "/var/run/docker.sock:/var/run/docker.sock"
-            ];
-            tagList = [ "docker-images" ];
-          };
-          # runner for executing stuff on host system (very insecure!)
-          # make sure to add required packages (including git!)
-          # to `environment.systemPackages`
-          shell = {
-            # File should contain at least these two variables:
-            # `CI_SERVER_URL`
-            # `CI_SERVER_TOKEN`
-            authenticationTokenConfigFile = "/run/secrets/gitlab-runner-shell-token-env";
-
-            executor = "shell";
-            tagList = [ "shell" ];
-          };
-          # runner for everything else
-          default = {
-            # File should contain at least these two variables:
-            # `CI_SERVER_URL`
-            # `CI_SERVER_TOKEN`
-            authenticationTokenConfigFile = "/run/secrets/gitlab-runner-default-token-env";
-            dockerImage = "debian:stable";
-          };
-        }
-      '';
-      type = types.attrsOf (
-        types.submodule {
-          options = {
-            authenticationTokenConfigFile = mkOption {
-              type = with types; nullOr path;
-              default = null;
-              description = ''
-                Absolute path to a file containing environment variables used for
-                gitlab-runner registrations with *runner authentication tokens*.
-                They replace the deprecated *runner registration tokens*, as
-                outlined in the [GitLab documentation].
-
-                A list of all supported environment variables can be found with
-                `gitlab-runner register --help`.
-
-                The ones you probably want to set are:
-                - `CI_SERVER_URL=<CI server URL>`
-                - `CI_SERVER_TOKEN=<runner authentication token secret>`
-
-                ::: {.warning}
-                Make sure to use a quoted absolute path,
-                or it is going to be copied to Nix Store.
-                :::
-
-                [GitLab documentation]: https://docs.gitlab.com/17.0/ee/ci/runners/new_creation_workflow.html#estimated-time-frame-for-planned-changes
-              '';
-            };
-            registrationConfigFile = mkOption {
-              type = with types; nullOr path;
-              default = null;
-              description = ''
-                Absolute path to a file with environment variables
-                used for gitlab-runner registration with *runner registration
-                tokens*.
-
-                A list of all supported environment variables can be found in
-                `gitlab-runner register --help`.
-
-                The ones you probably want to set are:
-                - `CI_SERVER_URL=<CI server URL>`
-                - `REGISTRATION_TOKEN=<registration secret>`
-
-                Support for *runner registration tokens* is deprecated since
-                GitLab 16.0, has been disabled by default in GitLab 17.0 and
-                will be removed in GitLab 18.0, as outlined in the
-                [GitLab documentation]. Please consider migrating to
-                [runner authentication tokens] and check the documentation on
-                {option}`services.gitlab-runner.services.<name>.authenticationTokenConfigFile`.
-
-                ::: {.warning}
-                Make sure to use a quoted absolute path,
-                or it is going to be copied to Nix Store.
-                :::
-
-                [GitLab documentation]: https://docs.gitlab.com/17.0/ee/ci/runners/new_creation_workflow.html#estimated-time-frame-for-planned-changes
-                [runner authentication tokens]: https://docs.gitlab.com/17.0/ee/ci/runners/new_creation_workflow.html#the-new-runner-registration-workflow
-              '';
-            };
-            registrationFlags = mkOption {
-              type = types.listOf types.str;
-              default = [ ];
-              example = [ "--docker-helper-image my/gitlab-runner-helper" ];
-              description = ''
-                Extra command-line flags passed to
-                `gitlab-runner register`.
-                Execute `gitlab-runner register --help`
-                for a list of supported flags.
-              '';
-            };
-            environmentVariables = mkOption {
-              type = types.attrsOf types.str;
-              default = { };
-              example = {
-                NAME = "value";
-              };
-              description = ''
-                Custom environment variables injected to build environment.
-                For secrets you can use {option}`registrationConfigFile`
-                with `RUNNER_ENV` variable set.
-              '';
-            };
-            description = mkOption {
-              type = types.nullOr types.str;
-              default = null;
-              description = ''
-                Name/description of the runner.
-              '';
-            };
-            executor = mkOption {
-              type = types.str;
-              default = "docker";
-              description = ''
-                Select executor, eg. shell, docker, etc.
-                See [runner executor documentation](https://docs.gitlab.com/runner/executors/) for more information.
-              '';
-            };
-            buildsDir = mkOption {
-              type = types.nullOr types.path;
-              default = null;
-              example = "/var/lib/gitlab-runner/builds";
-              description = ''
-                Absolute path to a directory where builds will be stored
-                in context of selected executor (Locally, Docker, SSH).
-              '';
-            };
-            cloneUrl = mkOption {
-              type = types.nullOr types.str;
-              default = null;
-              example = "http://gitlab.example.local";
-              description = ''
-                Overwrite the URL for the GitLab instance. Used if the Runner can’t connect to GitLab on the URL GitLab exposes itself.
-              '';
-            };
-            dockerImage = mkOption {
-              type = types.nullOr types.str;
-              default = null;
-              description = ''
-                Docker image to be used.
-              '';
-            };
-            dockerPullPolicy = mkOption {
-              type = types.nullOr (
-                types.enum [
-                  "always"
-                  "never"
-                  "if-not-present"
-                ]
-              );
-              default = null;
-              description = ''
-                Default pull-policy for Docker images
-              '';
-            };
-            dockerVolumes = mkOption {
-              type = types.listOf types.str;
-              default = [ ];
-              example = [ "/var/run/docker.sock:/var/run/docker.sock" ];
-              description = ''
-                Bind-mount a volume and create it
-                if it doesn't exist prior to mounting.
-              '';
-            };
-            dockerDisableCache = mkOption {
-              type = types.bool;
-              default = false;
-              description = ''
-                Disable all container caching.
-              '';
-            };
-            dockerPrivileged = mkOption {
-              type = types.bool;
-              default = false;
-              description = ''
-                Give extended privileges to container.
-              '';
-            };
-            dockerExtraHosts = mkOption {
-              type = types.listOf types.str;
-              default = [ ];
-              example = [ "other-host:127.0.0.1" ];
-              description = ''
-                Add a custom host-to-IP mapping.
-              '';
-            };
-            dockerAllowedImages = mkOption {
-              type = types.listOf types.str;
-              default = [ ];
-              example = [
-                "ruby:*"
-                "python:*"
-                "php:*"
-                "my.registry.tld:5000/*:*"
-              ];
-              description = ''
-                Whitelist allowed images.
-              '';
-            };
-            dockerAllowedServices = mkOption {
-              type = types.listOf types.str;
-              default = [ ];
-              example = [
-                "postgres:9"
-                "redis:*"
-                "mysql:*"
-              ];
-              description = ''
-                Whitelist allowed services.
-              '';
-            };
-            preGetSourcesScript = mkOption {
-              type = types.nullOr (types.either types.str types.path);
-              default = null;
-              description = ''
-                Runner-specific command script executed before code is pulled.
-              '';
-            };
-            postGetSourcesScript = mkOption {
-              type = types.nullOr (types.either types.str types.path);
-              default = null;
-              description = ''
-                Runner-specific command script executed after code is pulled.
-              '';
-            };
-            preBuildScript = mkOption {
-              type = types.nullOr (types.either types.str types.path);
-              default = null;
-              description = ''
-                Runner-specific command script executed after code is pulled,
-                just before build executes.
-              '';
-            };
-            postBuildScript = mkOption {
-              type = types.nullOr (types.either types.str types.path);
-              default = null;
-              description = ''
-                Runner-specific command script executed after code is pulled
-                and just after build executes.
-              '';
-            };
-            tagList = mkOption {
-              type = types.listOf types.str;
-              default = [ ];
-              description = ''
-                Tag list.
-
-                This option has no effect for runners registered with an runner
-                authentication tokens and will be ignored.
-              '';
-            };
-            runUntagged = mkOption {
-              type = types.bool;
-              default = false;
-              description = ''
-                Register to run untagged builds; defaults to
-                `true` when {option}`tagList` is empty.
-
-                This option has no effect for runners registered with an runner
-                authentication tokens and will be ignored.
-              '';
-            };
-            limit = mkOption {
-              type = types.int;
-              default = 0;
-              description = ''
-                Limit how many jobs can be handled concurrently by this service.
-                0 (default) simply means don't limit.
-              '';
-            };
-            requestConcurrency = mkOption {
-              type = types.int;
-              default = 0;
-              description = ''
-                Limit number of concurrent requests for new jobs from GitLab.
-              '';
-            };
-            maximumTimeout = mkOption {
-              type = types.int;
-              default = 0;
-              description = ''
-                What is the maximum timeout (in seconds) that will be set for
-                job when using this Runner. 0 (default) simply means don't limit.
-
-                This option has no effect for runners registered with an runner
-                authentication tokens and will be ignored.
-              '';
-            };
-            protected = mkOption {
-              type = types.bool;
-              default = false;
-              description = ''
-                When set to true Runner will only run on pipelines
-                triggered on protected branches.
-
-                This option has no effect for runners registered with an runner
-                authentication tokens and will be ignored.
-              '';
-            };
-            debugTraceDisabled = mkOption {
-              type = types.bool;
-              default = false;
-              description = ''
-                When set to true Runner will disable the possibility of
-                using the `CI_DEBUG_TRACE` feature.
-              '';
-            };
-          };
-        }
-      );
-    };
-    clear-docker-cache = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Whether to periodically prune gitlab runner's Docker resources. If
-          enabled, a systemd timer will run {command}`clear-docker-cache` as
-          specified by the `dates` option.
-        '';
-      };
-
-      flags = mkOption {
-        type = types.listOf types.str;
-        default = [ ];
-        example = [ "prune" ];
-        description = ''
-          Any additional flags passed to {command}`clear-docker-cache`.
-        '';
-      };
-
-      dates = mkOption {
-        default = "weekly";
-        type = types.str;
-        description = ''
-          Specification (in the format described by
-          {manpage}`systemd.time(7)`) of the time at
-          which the prune will occur.
-        '';
-      };
-
-      package = mkOption {
-        default = config.virtualisation.docker.package;
-        defaultText = literalExpression "config.virtualisation.docker.package";
-        example = literalExpression "pkgs.docker";
-        description = "Docker package to use for clearing up docker cache.";
-      };
-    };
-  };
-  config = mkIf cfg.enable {
-    assertions = mapAttrsToList (name: serviceConfig: {
-      assertion =
-        serviceConfig.registrationConfigFile == null || serviceConfig.authenticationTokenConfigFile == null;
-      message = "`services.gitlab-runner.${name}.registrationConfigFile` and `services.gitlab-runner.services.${name}.authenticationTokenConfigFile` are mutually exclusive.";
-    }) cfg.services;
-
-    warnings =
-      mapAttrsToList (
-        name: serviceConfig:
-        "services.gitlab-runner.services.${name}.`registrationConfigFile` points to a file in Nix Store. You should use quoted absolute path to prevent this."
-      ) (filterAttrs (name: serviceConfig: isStorePath serviceConfig.registrationConfigFile) cfg.services)
-      ++
-        mapAttrsToList
-          (
-            name: serviceConfig:
-            "services.gitlab-runner.services.${name}.`authenticationTokenConfigFile` points to a file in Nix Store. You should use quoted absolute path to prevent this."
-          )
-          (
-            filterAttrs (
-              name: serviceConfig: isStorePath serviceConfig.authenticationTokenConfigFile
-            ) cfg.services
-          )
-      ++
-        mapAttrsToList
-          (name: serviceConfig: ''
-            Runner registration tokens have been deprecated and disabled by default in GitLab >= 17.0.
-            Consider migrating to runner authentication tokens by setting `services.gitlab-runner.services.${name}.authenticationTokenConfigFile`.
-            https://docs.gitlab.com/17.0/ee/ci/runners/new_creation_workflow.html'')
-          (
-            filterAttrs (name: serviceConfig: serviceConfig.authenticationTokenConfigFile == null) cfg.services
-          )
-      ++
-        mapAttrsToList
-          (
-            name: serviceConfig:
-            ''`services.gitlab-runner.services.${name}.protected` with runner authentication tokens has no effect and will be ignored. Please remove it from your configuration.''
-          )
-          (
-            filterAttrs (
-              name: serviceConfig:
-              serviceConfig.authenticationTokenConfigFile != null && serviceConfig.protected == true
-            ) cfg.services
-          )
-      ++
-        mapAttrsToList
-          (
-            name: serviceConfig:
-            ''`services.gitlab-runner.services.${name}.runUntagged` with runner authentication tokens has no effect and will be ignored. Please remove it from your configuration.''
-          )
-          (
-            filterAttrs (
-              name: serviceConfig:
-              serviceConfig.authenticationTokenConfigFile != null && serviceConfig.runUntagged == true
-            ) cfg.services
-          )
-      ++
-        mapAttrsToList
-          (
-            name: v:
-            ''`services.gitlab-runner.services.${name}.maximumTimeout` with runner authentication tokens has no effect and will be ignored. Please remove it from your configuration.''
-          )
-          (
-            filterAttrs (
-              name: serviceConfig:
-              serviceConfig.authenticationTokenConfigFile != null && serviceConfig.maximumTimeout != 0
-            ) cfg.services
-          )
-      ++
-        mapAttrsToList
-          (
-            name: v:
-            ''`services.gitlab-runner.services.${name}.tagList` with runner authentication tokens has no effect and will be ignored. Please remove it from your configuration.''
-          )
-          (
-            filterAttrs (
-              serviceName: serviceConfig:
-              serviceConfig.authenticationTokenConfigFile != null && serviceConfig.tagList != [ ]
-            ) cfg.services
-          );
-
-    environment.systemPackages = [ cfg.package ];
-    systemd.services.gitlab-runner = {
-      description = "Gitlab Runner";
-      documentation = [ "https://docs.gitlab.com/runner/" ];
-      after = [
-        "network.target"
-      ]
-      ++ optional hasDocker "docker.service"
-      ++ optional hasPodman "podman.service";
-
-      requires = optional hasDocker "docker.service" ++ optional hasPodman "podman.service";
-      wantedBy = [ "multi-user.target" ];
-      environment = config.networking.proxy.envVars // {
-        HOME = "/var/lib/gitlab-runner";
-      };
-
-      path =
-        (with pkgs; [
-          bash
-          gawk
-          jq
-          moreutils
-          remarshal
-          util-linux
-        ])
-        ++ [ cfg.package ]
-        ++ cfg.extraPackages;
-
-      reloadIfChanged = true;
-      serviceConfig = {
-        # Set `DynamicUser` under `systemd.services.gitlab-runner.serviceConfig`
-        # to `lib.mkForce false` in your configuration to run this service as root.
-        # You can also set `User` and `Group` options to run this service as desired user.
-        # Make sure to restart service or changes won't apply.
-        DynamicUser = true;
-        StateDirectory = "gitlab-runner";
-        SupplementaryGroups = optional hasDocker "docker" ++ optional hasPodman "podman";
-        ExecStartPre = "!${configureScript}/bin/gitlab-runner-configure";
-        ExecStart = "${startScript}/bin/gitlab-runner-start";
-        ExecReload = "!${configureScript}/bin/gitlab-runner-configure";
-      }
-      // optionalAttrs cfg.gracefulTermination {
-        TimeoutStopSec = "${cfg.gracefulTimeout}";
-        KillSignal = "SIGQUIT";
-        KillMode = "process";
-      };
-    };
-    # Enable periodic clear-docker-cache script
-    systemd.services.gitlab-runner-clear-docker-cache =
-      mkIf (cfg.clear-docker-cache.enable && (any (s: s.executor == "docker") (attrValues cfg.services)))
-        {
-          description = "Prune gitlab-runner docker resources";
-          restartIfChanged = false;
-          unitConfig.X-StopOnRemoval = false;
-
-          serviceConfig.Type = "oneshot";
-
-          path = [
-            cfg.clear-docker-cache.package
-            pkgs.gawk
-          ];
-
-          script = ''
-            ${pkgs.gitlab-runner}/bin/clear-docker-cache ${toString cfg.clear-docker-cache.flags}
-          '';
-
-          startAt = cfg.clear-docker-cache.dates;
-        };
-    # Enable docker if `docker` executor is used in any service
-    virtualisation.docker.enable = mkIf (any (s: s.executor == "docker") (attrValues cfg.services)) (
-      mkDefault true
-    );
-  };
-  imports = [
-    (mkRenamedOptionModule
-      [ "services" "gitlab-runner" "packages" ]
-      [ "services" "gitlab-runner" "extraPackages" ]
-    )
-    (mkRemovedOptionModule [
-      "services"
-      "gitlab-runner"
-      "configOptions"
-    ] "Use services.gitlab-runner.services option instead")
-    (mkRemovedOptionModule [
-      "services"
-      "gitlab-runner"
-      "workDir"
-    ] "You should move contents of workDir (if any) to /var/lib/gitlab-runner")
-
-    (mkRenamedOptionModule
-      [ "services" "gitlab-runner" "checkInterval" ]
-      [ "services" "gitlab-runner" "settings" "check_interval" ]
-    )
-    (mkRenamedOptionModule
-      [ "services" "gitlab-runner" "concurrent" ]
-      [ "services" "gitlab-runner" "settings" "concurrent" ]
-    )
-    (mkRenamedOptionModule
-      [ "services" "gitlab-runner" "sentryDSN" ]
-      [ "services" "gitlab-runner" "settings" "sentry_dsn" ]
-    )
-    (mkRenamedOptionModule
-      [ "services" "gitlab-runner" "prometheusListenAddress" ]
-      [ "services" "gitlab-runner" "settings" "listen_address" ]
-    )
-
-    (mkRenamedOptionModule
-      [ "services" "gitlab-runner" "sessionServer" "listenAddress" ]
-      [ "services" "gitlab-runner" "settings" "session_server" "listen_address" ]
-    )
-    (mkRenamedOptionModule
-      [ "services" "gitlab-runner" "sessionServer" "advertiseAddress" ]
-      [ "services" "gitlab-runner" "settings" "session_server" "advertise_address" ]
-    )
-    (mkRenamedOptionModule
-      [ "services" "gitlab-runner" "sessionServer" "sessionTimeout" ]
-      [ "services" "gitlab-runner" "settings" "session_server" "session_timeout" ]
-    )
-  ];
-
-  meta.maintainers = teams.gitlab.members;
-}
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/example/get-podman-config-files.nix b/nixos/modules/services/continuous-integration/gitlab-runner/example/get-podman-config-files.nix
new file mode 100644
index 000000000000..62422dd874b9
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/gitlab-runner/example/get-podman-config-files.nix
@@ -0,0 +1,24 @@
+let
+  pkgs = ((import <nixpkgs>) { overlays = [ ]; });
+  lib = pkgs.lib;
+  dir = builtins.toString ./.;
+in
+pkgs.writeShellScriptBin "get-podman-config-files" ''
+  dir="''${1:-${dir}}"
+  mkdir -p "$dir/root/etc" "$dir/root/run"
+  podmanExe="${lib.getExe pkgs.podman}"
+
+  function cleanup() {
+    true
+      "$podmanExe" container kill temp-buildah &>/dev/null || true
+      "$podmanExe" container rm temp-buildah &>/dev/null || true
+  }
+  trap cleanup EXIT
+  cleanup
+
+  ${lib.getExe pkgs.podman} run -d --name temp-buildah 'quay.io/buildah/stable:latest'
+  echo "Writing files to '$dir/root/etc' ..."
+
+  "$podmanExe" cp temp-buildah:/etc/containers "$dir/root/etc/"
+  ${pkgs.findutils}/bin/find "$dir/root" -type d -empty -delete
+''
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/example/runner-prebuild-script.nix b/nixos/modules/services/continuous-integration/gitlab-runner/example/runner-prebuild-script.nix
new file mode 100644
index 000000000000..e5cc500b8426
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/gitlab-runner/example/runner-prebuild-script.nix
@@ -0,0 +1,84 @@
+{ writeShellScriptBin, nix }:
+writeShellScriptBin "gitlab-runner-pre-build-script"
+  # bash
+  ''
+    set -e
+    set -u
+
+    function section_start() {
+        local name="$1"
+        shift
+        echo -e "\e[0Ksection_start:$(date +%s):$name[collapsed=true]\r\e[0K$*"
+    }
+
+    function section_end() {
+        local name="$1"
+        echo -e "\e[0Ksection_end:$(date +%s):$name\r\e[0K"
+    }
+
+    function setup_nixos() {
+        # We need to allow modification of nix config for cachix as
+        # otherwise it is link to the read only file in the store.
+        cp --remove-destination \
+            "$(readlink -f /etc/nix/nix.conf)" /etc/nix/nix.conf
+
+        # shellcheck disable=SC1091
+        . "${nix}/etc/profile.d/nix-daemon.sh"
+    }
+
+    function setup_non_nixos() {
+        # shellcheck disable=SC2174
+        {
+            echo "Set missing '/nix/var' directories."
+            mkdir -p -m 0755 /nix/var/log/nix/drvs
+            mkdir -p -m 0755 /nix/var/nix/gcroots
+            mkdir -p -m 0755 /nix/var/nix/profiles
+            mkdir -p -m 0755 /nix/var/nix/temproots
+            mkdir -p -m 0755 /nix/var/nix/userpool
+            mkdir -p -m 1777 /nix/var/nix/gcroots/per-user
+            mkdir -p -m 1777 /nix/var/nix/profiles/per-user
+            mkdir -p -m 0755 /nix/var/nix/profiles/per-user/root
+
+            echo "Set missing '~/.nix-defexpr'."
+            mkdir -p -m 0700 ~/.nix-defexpr
+        }
+
+        echo "Source 'nix-daemon.sh'."
+        # shellcheck disable=SC1091
+        . "${nix}/etc/profile.d/nix-daemon.sh"
+
+        echo "Set nix experimental features."
+        mkdir -p ~/.config/nix
+        touch ~/.config/nix/nix.conf
+        echo "experimental-features = nix-command flakes" >>~/.config/nix/nix.conf
+    }
+
+    function setup_pipeline_scratch_dir() {
+        scratch_dir="/scratch/$CI_PIPELINE_ID"
+
+        echo "Create scrtach directory for pipeline: $scratch_dir"
+        mkdir -p "$scratch_dir" || {
+            echo "Could not create scratch dir '$scratch_dir'." >&2
+            exit 1
+        }
+
+        export CI_CUSTODIAN_SCRATCH_DIR="$scratch_dir"
+    }
+
+    function main() {
+        if [ "$IMAGE_OS_DIST" = "ubuntu" ] || [ "$IMAGE_OS_DIST" = "alpine" ]; then
+            setup_non_nixos
+        elif [ "$IMAGE_OS_DIST" = "nixos" ]; then
+            setup_nixos
+        else
+            echo "OS not implemented."
+            exit 1
+        fi
+
+        setup_pipeline_scratch_dir
+    }
+
+    section_start gitlab-runner-prebuild "Gitlab-Runner PreBuild Script"
+    main "$@"
+    section_end gitlab-runner-prebuild
+  ''
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/example/runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner/example/runner.nix
new file mode 100644
index 000000000000..8cc57c6acbbb
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/gitlab-runner/example/runner.nix
@@ -0,0 +1,311 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+let
+  fs = lib.fileset;
+
+  # Get the repository for Nix for building the Nix image.
+  nix = builtins.fetchGit {
+    url = "https://github.com/NixOS/nix.git";
+    ref = "master";
+  };
+
+  # Either we use a Nix as the base image or Alpine.
+  jobImageNames = {
+    default = jobImageNames.alpine;
+
+    nix = "local/nix";
+    alpine = "local/alpine";
+    ubuntu = "local/ubuntu";
+
+    all = with jobImageNames; [
+      alpine
+      nix
+      ubuntu
+    ];
+  };
+
+  noPruneLabels = {
+    no-prune = "true";
+  };
+
+  # This derivation will contain a folder `/etc`
+  # If its added to `contents` all files in the
+  # derivation will be symlinked in `/`.
+  # NOTE: You need to run `nix run -f get-podman-config-files.nix`
+  auxRootFiles = fs.toSource {
+    root = ./root;
+    fileset = fs.gitTracked ./root/etc;
+  };
+
+  # The prebuild script which is run before every job.
+  preBuildScript = pkgs.callPackage ./scripts/runner-prebuild-script.nix { };
+
+  # Bootstrap packages which should always be in the `/nix/store`.
+  bootstrapPkgs = [
+    pkgs.nix
+    pkgs.cacert
+    (lib.hiPrio pkgs.coreutils)
+    pkgs.findutils
+    (lib.hiPrio pkgs.git)
+    pkgs.openssh
+    pkgs.bash
+  ];
+
+  toEnvList = envs: lib.mapAttrsToList (k: v: "${k}=${v}") envs;
+
+  # This is the Nix base image.
+  nixImageBase = pkgs.callPackage (import (nix.outPath + "/docker.nix")) {
+    name = "local/nix-base";
+    tag = "latest";
+
+    bundleNixpkgs = false;
+    maxLayers = 2;
+
+    # You can add here a user with uid,gid,uname,gname etc.
+    # We are using root.
+
+    # The Nix store needs all packages which we have as content
+    # packages in the base images.
+    # The Nix store is mounted into the base image.
+    extraPkgs = bootstrapPkgs;
+
+    nixConf = {
+      cores = "0";
+      experimental-features = [
+        "nix-command"
+        "flakes"
+      ];
+    };
+  };
+
+  # This is the daemon image which provides the store as volumes.
+  nixDaemonImage = pkgs.dockerTools.buildLayeredImage {
+    fromImage = nixImageBase;
+    name = "local/nix-daemon";
+    tag = "latest";
+
+    contents = [ auxRootFiles ];
+
+    config = {
+      Volumes = {
+        "/nix/store" = { };
+        "/nix/var/nix/db" = { };
+        "/nix/var/nix/daemon-socket" = { };
+      };
+      Labels = noPruneLabels;
+    };
+    maxLayers = 5;
+  };
+
+  jobImages = {
+    # The Nix base image for jobs.
+    nix = pkgs.dockerTools.buildLayeredImage {
+      fromImage = nixImageBase;
+      name = jobImageNames.nix;
+      tag = "latest";
+
+      contents = bootstrapPkgs ++ [ auxRootFiles ];
+
+      config = {
+        Labels = noPruneLabels;
+        Env = toEnvList envs.nix;
+      };
+      maxLayers = 4;
+    };
+
+    # The Alpine base image for jobs.
+    # This is the analog image to `local/nix` but alpine based.
+    alpine = (
+      let
+        # Update with:
+        # `shell
+        # nix run "github:nixos/nixpkgs/nixos-unstable#nix-prefetch-docker" -- \
+        #   --image-name alpine --image-tag latest
+        # `
+        alpineBase = pkgs.dockerTools.pullImage {
+          imageName = "alpine";
+          imageDigest = "sha256:4bcff63911fcb4448bd4fdacec207030997caf25e9bea4045fa6c8c44de311d1";
+          hash = "sha256-1Af8p6cYQs8sxlowz4BC6lC9eAOpNWYnIhCN7BSDKL0=";
+          finalImageName = "alpine";
+          finalImageTag = "latest";
+        };
+      in
+      pkgs.dockerTools.buildLayeredImage {
+        fromImage = alpineBase;
+        name = jobImageNames.alpine;
+        tag = "latest";
+
+        # We need these packages in the container, to create the symlinks
+        # TODO: How to only keep the symlink and strip everything from /nix/store
+        # because it anyway gets overmounted.
+        contents = bootstrapPkgs ++ [ auxRootFiles ];
+
+        config = {
+          Labels = noPruneLabels;
+          Env = toEnvList envs.alpine;
+        };
+
+        # Only if `build buildLayeredImage`.
+        maxLayers = 15;
+      }
+    );
+
+    # This is the analog image to `local/nix` but ubuntu based.
+    ubuntu =
+      let
+        # Update with:
+        # ```shell
+        # nix run "github:nixos/nixpkgs/nixos-unstable#nix-prefetch-docker" -- \
+        #   --image-name ubuntu --image-tag latest
+        # ```
+        ubuntuBase = pkgs.dockerTools.pullImage {
+          imageName = "ubuntu";
+          imageDigest = "sha256:9cbed754112939e914291337b5e554b07ad7c392491dba6daf25eef1332a22e8";
+          hash = "sha256-h9nSeiUrM6quWG0fpl1gH2vw2Jvh7k0yfapvcoIQ4rc=";
+          finalImageName = "ubuntu";
+          finalImageTag = "latest";
+        };
+      in
+      (pkgs.dockerTools.buildLayeredImage {
+        fromImage = ubuntuBase;
+        name = jobImageNames.ubuntu;
+        tag = "latest";
+
+        # We need these packages in the container, to create the symlinks in `/bin/...`.
+        # TODO: How to only keep the symlink and strip everything from /nix/store
+        # because it anyway gets overmounted.
+        contents = bootstrapPkgs ++ [ auxRootFiles ];
+
+        config = {
+          Labels = noPruneLabels;
+          Env = toEnvList envs.ubuntu;
+        };
+
+        # Only if `build buildLayeredImage`.
+        maxLayers = 15;
+      });
+  };
+
+  # The daemon container.
+  nixDaemonContainer = {
+    imageFile = nixDaemonImage;
+    image = "local/nix-daemon:latest";
+    # I cannot denote these volumes because they overmount the
+    # shit which is in the image.
+    # TODO: make a systemd service which starts before
+    # that and creates some volumes and inits these from the image.
+    # volumes = [
+    #   "nix-daemon-store:/nix/store"
+    #   "nix-daemon-db:/nix/var/nix/db"
+    #   "nix-daemon-socket:/nix/var/nix/daemon-socket"
+    # ];
+    cmd = [
+      "nix"
+      "daemon"
+    ];
+  };
+
+  # Environment variables for the containers.
+  envs = rec {
+    nix = {
+      IMAGE_OS_DIST = "nixos";
+      NIX_REMOTE = "daemon";
+    };
+
+    alpine = {
+      IMAGE_OS_DIST = "alpine";
+
+      NIX_REMOTE = "daemon";
+      USER = "root";
+      PATH = "/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/bin:/sbin:/usr/bin:/usr/sbin";
+      SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
+      NIX_SSL_CERT_FILE = "${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt";
+    };
+
+    ubuntu = alpine // {
+      IMAGE_OS_DIST = "ubuntu";
+    };
+  };
+
+  registrationFlags = [
+    "--docker-volumes"
+    "gitlab-runner-cache:/scratch"
+    "--docker-volumes-from"
+    "nix-daemon-container:ro"
+
+    "--docker-pull-policy"
+    "if-not-present"
+
+    "--docker-allowed-pull-policies"
+    "if-not-present"
+
+    "--docker-host"
+    "unix:///var/run/podman/podman.sock"
+
+    "--docker-network-mode"
+    "host"
+  ];
+
+in
+{
+  # Common containers settings.
+  virtualisation.containers.storage.settings = {
+    storage = {
+      driver = "overlay";
+      graphroot = "/var/lib/containers/storage";
+      runroot = "/run/containers/storage";
+
+      options.overlay = {
+        mountopt = "nodev,metacopy=on";
+      };
+    };
+  };
+
+  # Common OCI container which should run.
+  virtualisation.oci-containers = {
+    backend = "podman";
+    containers =
+      {
+        nix-daemon-container = nixDaemonContainer;
+      }
+      //
+      # Workaround to add the job images to the registry.
+      lib.concatMapAttrs (name: image: {
+        "${name}-container" = {
+          imageFile = jobImages.${name};
+          image = "${jobImageNames.${name}}:latest";
+          cmd = [ "true" ];
+        };
+      }) jobImages;
+  };
+
+  # Define the Gitlab Runner.
+  services.gitlab-runner = {
+    enable = true;
+
+    settings = {
+      log_level = "info";
+      concurrent = 32;
+      check_interval = 2;
+    };
+
+    gracefulTermination = false;
+
+    services.nix-runner = {
+      description = "Nix Runner (NixOS)";
+      inherit registrationFlags;
+      authenticationTokenConfigFile = "/run/secrets/gitlab-runner/nix-runner-token.env";
+
+      executor = "docker";
+      dockerImage = jobImageNames.default;
+      dockerAllowedImages = [ ];
+      dockerPrivileged = false;
+      requestConcurrency = 4;
+
+      preBuildScript = "${preBuildScript}/bin/gitlab-runner-pre-build-script";
+    };
+  };
+}
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/runner.md b/nixos/modules/services/continuous-integration/gitlab-runner/runner.md
new file mode 100644
index 000000000000..01e0fbb522e6
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/gitlab-runner/runner.md
@@ -0,0 +1,72 @@
+# GitLab Runner {#module-services-gitlab-runner}
+
+GitLab Runner is a CI runner which is an executable which you can host yourself.
+A Gitlab pipeline runs operations over a Gitlab Runner. These can include
+building an executable, running a test suite, pushing a docker image, etc. The
+Gitlab Runner receives jobs from Gitlab which it then dispatches to the
+configured executors
+([`docker` (`podman`), or `shell` or `kubernetes`](https://docs.gitlab.com/runner/executors)).
+
+The
+[services.gitlab-runner.services](https://search.nixos.org/options?query=services.gitlab-runner.services)
+documents a number of typical setups to configure multiple runners with
+different executors. The [below example](#ex-gitlab-runner-podman) gives a **more elaborate** example how to
+configure a Gitlab Runner with caching and reasonably good security practices.
+
+::: {#ex-gitlab-runner-podman .example}
+
+## Example Gitlab Runner with `podman` and Nix Store Caching
+
+The [example](./runner.nix) configures a Gitlab Runner with the following
+features:
+
+- The executor is `podman` which gives you better additional safety than
+  `docker`. That means every job is run in a `podman` container.
+
+- The following container **images** are built with Nix:
+
+  **For Gitlab Jobs**:
+
+  - an image based on Ubuntu (name: `local/alpine`) with a Nix installation used
+    for job execution (variable `alpineImage`).
+  - an image based on Alpine (name: `local/ubuntu`) with a Nix installation used
+    for job execution (variable `ubuntuImage`).
+  - an image based on Nix (name: `local/nix`) which only comes with `nix`
+    installed. used for job execution (variable `nixImage`).
+
+  **For Setup**
+
+  - an image with (name: `local/nix-daemon-image`) with a Nix daemon which is
+    used to share the `/nix/store` across jobs (variable `nixDaemonImage`).
+
+- Every job container runs in a `podman` container instance based by default on
+  `ubuntuImage`. A pipeline job can override this with `image: local/alpine`.
+
+  - Each job containers will have the `/nix/store` mounted from a container
+    `nix-daemon-container` (see registration flags
+    `--docker-volumes-from "nix-daemon-container:ro"`).
+
+    The `nix-daemon-container` is a single container instance of a
+    `nixDaemonImage`. This enables caching of `/nix/store` paths across all jobs
+    in all runners. This makes **the host VM's `/nix/store` independent of the
+    Nix store used in the jobs**, which is good.
+
+    **Security:** If you don't want this you need multiple `nixDaemonImage`
+    containers for each runner.
+
+  - The job containers do **not** mount the `podman` socket from the host (NixOS
+    VM) mounted for security reasons.
+
+    **Note:**: One can still build container images with `buildah` (stripped
+    `podman` for building images) inside a job which runs `alpineImage`.
+
+### Prerequisites
+
+To make `buildah` (and also `podman`) work inside `local/alpine` and
+`local/unbuntu` one needs some `podman` configuration files to place in `/etc`
+folders in the container images. Get the files with
+`nix run -f ./example/get-podman-config-files.nix` (see
+[script](./example/get-podman-config-files.nix)). which will create a `root`
+folder which is copied in the example into the images.
+
+:::
diff --git a/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix
new file mode 100644
index 000000000000..8361ce7f71d4
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/gitlab-runner/runner.nix
@@ -0,0 +1,897 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (builtins)
+    hashString
+    map
+    substring
+    toJSON
+    toString
+    unsafeDiscardStringContext
+    ;
+
+  inherit (lib)
+    any
+    assertMsg
+    attrValues
+    concatStringsSep
+    escapeShellArg
+    filterAttrs
+    hasPrefix
+    isStorePath
+    literalExpression
+    mapAttrs'
+    mapAttrsToList
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    mkRemovedOptionModule
+    mkRenamedOptionModule
+    nameValuePair
+    optional
+    optionalAttrs
+    optionals
+    teams
+    toShellVar
+    types
+    ;
+
+  cfg = config.services.gitlab-runner;
+  hasDocker = config.virtualisation.docker.enable;
+  hasPodman = config.virtualisation.podman.enable && config.virtualisation.podman.dockerSocket.enable;
+
+  /*
+    The whole logic of this module is to diff the hashes of the desired vs existing runners
+    The hash is recorded in the runner's name because we can't do better yet
+    See https://gitlab.com/gitlab-org/gitlab-runner/-/issues/29350 for more details
+  */
+  genRunnerName =
+    name: service:
+    let
+      hash = substring 0 12 (hashString "md5" (unsafeDiscardStringContext (toJSON service)));
+    in
+    if service ? description && service.description != null then
+      "${hash} ${service.description}"
+    else
+      "${name}_${config.networking.hostName}_${hash}";
+
+  hashedServices = mapAttrs' (
+    name: service: nameValuePair (genRunnerName name service) service
+  ) cfg.services;
+  configPath = ''"$HOME"/.gitlab-runner/config.toml'';
+  configureScript = pkgs.writeShellApplication {
+    name = "gitlab-runner-configure";
+    runtimeInputs = [
+      cfg.package
+    ]
+    ++ (with pkgs; [
+      bash
+      gawk
+      jq
+      moreutils
+      remarshal
+      util-linux
+      perl
+      python3
+    ]);
+    text =
+      if (cfg.configFile != null) then
+        ''
+          cp ${cfg.configFile} ${configPath}
+          # make config file readable by service
+          chown -R --reference="$HOME" "$(dirname ${configPath})"
+        ''
+      else
+        ''
+          export CONFIG_FILE=${configPath}
+
+          mkdir -p "$(dirname ${configPath})"
+          touch ${configPath}
+
+          # update global options
+          remarshal --if toml --of json --stringify ${configPath} \
+            | jq -cM 'with_entries(select([.key] | inside(["runners"])))' \
+            | jq -scM '.[0] + .[1]' - <(echo ${escapeShellArg (toJSON cfg.settings)}) \
+            | remarshal --if json --of toml \
+            | sponge ${configPath}
+
+          # remove no longer existing services
+          gitlab-runner verify --delete
+
+          ${toShellVar "NEEDED_SERVICES" (lib.mapAttrs (name: value: 1) hashedServices)}
+
+          declare -A REGISTERED_SERVICES
+
+          while IFS="," read -r name token;
+          do
+            REGISTERED_SERVICES["$name"]="$token"
+          done < <(gitlab-runner --log-format json list 2>&1 | grep Token  | jq -r '.msg +"," + .Token')
+
+          echo "NEEDED_SERVICES: " "''${!NEEDED_SERVICES[@]}"
+          echo "REGISTERED_SERVICES:" "''${!REGISTERED_SERVICES[@]}"
+
+          # difference between current and desired state
+          declare -A NEW_SERVICES
+          for name in "''${!NEEDED_SERVICES[@]}"; do
+            if [ ! -v 'REGISTERED_SERVICES[$name]' ]; then
+              NEW_SERVICES[$name]=1
+            fi
+          done
+
+          declare -A OLD_SERVICES
+          # shellcheck disable=SC2034
+          for name in "''${!REGISTERED_SERVICES[@]}"; do
+            if [ ! -v 'NEEDED_SERVICES[$name]' ]; then
+              OLD_SERVICES[$name]=1
+            fi
+          done
+
+          # register new services
+          ${concatStringsSep "\n" (
+            mapAttrsToList (name: service: ''
+              # TODO so here we should mention NEW_SERVICES
+              if [ -v 'NEW_SERVICES["${name}"]' ] ; then
+                bash -c ${
+                  escapeShellArg (
+                    concatStringsSep " \\\n " (
+                      [
+                        "set -a && source ${
+                          if service.registrationConfigFile != null then
+                            service.registrationConfigFile
+                          else
+                            service.authenticationTokenConfigFile
+                        } &&"
+                        "gitlab-runner register"
+                        "--non-interactive"
+                        "--name '${name}'"
+                        "--executor ${service.executor}"
+                        "--limit ${toString service.limit}"
+                        "--request-concurrency ${toString service.requestConcurrency}"
+                      ]
+                      ++ optional (
+                        service.authenticationTokenConfigFile == null
+                      ) "--maximum-timeout ${toString service.maximumTimeout}"
+                      ++ service.registrationFlags
+                      ++ optional (service.buildsDir != null) "--builds-dir ${service.buildsDir}"
+                      ++ optional (service.cloneUrl != null) "--clone-url ${service.cloneUrl}"
+                      ++ optional (
+                        service.preGetSourcesScript != null
+                      ) "--pre-get-sources-script ${service.preGetSourcesScript}"
+                      ++ optional (
+                        service.postGetSourcesScript != null
+                      ) "--post-get-sources-script ${service.postGetSourcesScript}"
+                      ++ optional (service.preBuildScript != null) "--pre-build-script ${service.preBuildScript}"
+                      ++ optional (service.postBuildScript != null) "--post-build-script ${service.postBuildScript}"
+                      ++ optional (
+                        service.authenticationTokenConfigFile == null && service.tagList != [ ]
+                      ) "--tag-list ${concatStringsSep "," service.tagList}"
+                      ++ optional (service.authenticationTokenConfigFile == null && service.runUntagged) "--run-untagged"
+                      ++ optional (
+                        service.authenticationTokenConfigFile == null && service.protected
+                      ) "--access-level ref_protected"
+                      ++ optional service.debugTraceDisabled "--debug-trace-disabled"
+                      ++ map (e: "--env ${escapeShellArg e}") (
+                        mapAttrsToList (name: value: "${name}=${value}") service.environmentVariables
+                      )
+                      ++ optionals (hasPrefix "docker" service.executor) (
+                        assert (
+                          assertMsg (
+                            service.dockerImage != null
+                          ) "dockerImage option is required for ${service.executor} executor (${name})"
+                        );
+                        [ "--docker-image ${service.dockerImage}" ]
+                        ++ optional service.dockerDisableCache "--docker-disable-cache"
+                        ++ optional service.dockerPrivileged "--docker-privileged"
+                        ++ optional (service.dockerPullPolicy != null) "--docker-pull-policy ${service.dockerPullPolicy}"
+                        ++ map (v: "--docker-volumes ${escapeShellArg v}") service.dockerVolumes
+                        ++ map (v: "--docker-extra-hosts ${escapeShellArg v}") service.dockerExtraHosts
+                        ++ map (v: "--docker-allowed-images ${escapeShellArg v}") service.dockerAllowedImages
+                        ++ map (v: "--docker-allowed-services ${escapeShellArg v}") service.dockerAllowedServices
+                      )
+                    )
+                  )
+                } && sleep 1 || exit 1
+              fi
+            '') hashedServices
+          )}
+
+          # check key is in array https://stackoverflow.com/questions/30353951/how-to-check-if-dictionary-contains-a-key-in-bash
+
+          echo "NEW_SERVICES: ''${NEW_SERVICES[*]}"
+          echo "OLD_SERVICES: ''${OLD_SERVICES[*]}"
+          # unregister old services
+          for NAME in "''${!OLD_SERVICES[@]}"
+          do
+            [ -n "$NAME" ] && gitlab-runner unregister \
+              --name "$NAME" && sleep 1
+          done
+
+          # make config file readable by service
+          chown -R --reference="$HOME" "$(dirname ${configPath})"
+        '';
+  };
+  startScript = pkgs.writeShellScriptBin "gitlab-runner-start" ''
+    export CONFIG_FILE=${configPath}
+    exec gitlab-runner run --working-directory $HOME
+  '';
+in
+{
+  options.services.gitlab-runner = {
+    enable = mkEnableOption "Gitlab Runner";
+    configFile = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Configuration file for gitlab-runner.
+
+        {option}`configFile` takes precedence over {option}`services`.
+        {option}`checkInterval` and {option}`concurrent` will be ignored too.
+
+        This option is deprecated, please use {option}`services` instead.
+        You can use {option}`registrationConfigFile` and
+        {option}`registrationFlags`
+        for settings not covered by this module.
+      '';
+    };
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = (pkgs.formats.json { }).type;
+      };
+      default = { };
+      description = ''
+        Global gitlab-runner configuration. See
+        <https://docs.gitlab.com/runner/configuration/advanced-configuration.html#the-global-section>
+        for supported values.
+      '';
+    };
+    gracefulTermination = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Finish all remaining jobs before stopping.
+        If not set gitlab-runner will stop immediately without waiting
+        for jobs to finish, which will lead to failed builds.
+      '';
+    };
+    gracefulTimeout = mkOption {
+      type = types.str;
+      default = "infinity";
+      example = "5min 20s";
+      description = ''
+        Time to wait until a graceful shutdown is turned into a forceful one.
+      '';
+    };
+    package = mkPackageOption pkgs "gitlab-runner" {
+      example = "gitlab-runner_1_11";
+    };
+    extraPackages = mkOption {
+      type = types.listOf types.package;
+      default = [ ];
+      description = ''
+        Extra packages to add to `PATH` for the `gitlab-runner` process.
+        These packages won't be added to the system, use `environment.systemPackages` for that.
+      '';
+    };
+    services = mkOption {
+      description = "GitLab Runner services.";
+      default = { };
+      example = literalExpression ''
+        {
+          # runner for building in docker via host's nix-daemon
+          # nix store will be readable in runner, might be insecure
+          nix = {
+            # File should contain at least these two variables:
+            # - `CI_SERVER_URL`
+            # - `REGISTRATION_TOKEN`
+            #
+            # NOTE: Support for runner registration tokens will be removed in GitLab 18.0.
+            # Please migrate to runner authentication tokens soon. For reference, the example
+            # runners below this one are configured with authentication tokens instead.
+            registrationConfigFile = "/run/secrets/gitlab-runner-registration";
+
+            dockerImage = "alpine";
+            dockerVolumes = [
+              "/nix/store:/nix/store:ro"
+              "/nix/var/nix/db:/nix/var/nix/db:ro"
+              "/nix/var/nix/daemon-socket:/nix/var/nix/daemon-socket:ro"
+            ];
+            dockerDisableCache = true;
+            preBuildScript = pkgs.writeScript "setup-container" '''
+              mkdir -p -m 0755 /nix/var/log/nix/drvs
+              mkdir -p -m 0755 /nix/var/nix/gcroots
+              mkdir -p -m 0755 /nix/var/nix/profiles
+              mkdir -p -m 0755 /nix/var/nix/temproots
+              mkdir -p -m 0755 /nix/var/nix/userpool
+              mkdir -p -m 1777 /nix/var/nix/gcroots/per-user
+              mkdir -p -m 1777 /nix/var/nix/profiles/per-user
+              mkdir -p -m 0755 /nix/var/nix/profiles/per-user/root
+              mkdir -p -m 0700 "$HOME/.nix-defexpr"
+
+              . ''${pkgs.nix}/etc/profile.d/nix.sh
+
+              ''${pkgs.nix}/bin/nix-env -i ''${concatStringsSep " " (with pkgs; [ nix cacert git openssh ])}
+
+              ''${pkgs.nix}/bin/nix-channel --add https://channels.nixos.org/nixpkgs-unstable
+              ''${pkgs.nix}/bin/nix-channel --update nixpkgs
+            ''';
+            environmentVariables = {
+              ENV = "/etc/profile";
+              USER = "root";
+              NIX_REMOTE = "daemon";
+              PATH = "/nix/var/nix/profiles/default/bin:/nix/var/nix/profiles/default/sbin:/bin:/sbin:/usr/bin:/usr/sbin";
+              NIX_SSL_CERT_FILE = "/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt";
+            };
+            tagList = [ "nix" ];
+          };
+          # runner for building docker images
+          docker-images = {
+            # File should contain at least these two variables:
+            # `CI_SERVER_URL`
+            # `CI_SERVER_TOKEN`
+            authenticationTokenConfigFile = "/run/secrets/gitlab-runner-docker-images-token-env";
+
+            dockerImage = "docker:stable";
+            dockerVolumes = [
+              "/var/run/docker.sock:/var/run/docker.sock"
+            ];
+            tagList = [ "docker-images" ];
+          };
+          # runner for executing stuff on host system (very insecure!)
+          # make sure to add required packages (including git!)
+          # to `environment.systemPackages`
+          shell = {
+            # File should contain at least these two variables:
+            # `CI_SERVER_URL`
+            # `CI_SERVER_TOKEN`
+            authenticationTokenConfigFile = "/run/secrets/gitlab-runner-shell-token-env";
+
+            executor = "shell";
+            tagList = [ "shell" ];
+          };
+          # runner for everything else
+          default = {
+            # File should contain at least these two variables:
+            # `CI_SERVER_URL`
+            # `CI_SERVER_TOKEN`
+            authenticationTokenConfigFile = "/run/secrets/gitlab-runner-default-token-env";
+            dockerImage = "debian:stable";
+          };
+        }
+      '';
+      type = types.attrsOf (
+        types.submodule {
+          options = {
+            authenticationTokenConfigFile = mkOption {
+              type = with types; nullOr path;
+              default = null;
+              description = ''
+                Absolute path to a file containing environment variables used for
+                gitlab-runner registrations with *runner authentication tokens*.
+                They replace the deprecated *runner registration tokens*, as
+                outlined in the [GitLab documentation].
+
+                A list of all supported environment variables can be found with
+                `gitlab-runner register --help`.
+
+                The ones you probably want to set are:
+                - `CI_SERVER_URL=<CI server URL>`
+                - `CI_SERVER_TOKEN=<runner authentication token secret>`
+
+                ::: {.warning}
+                Make sure to use a quoted absolute path,
+                or it is going to be copied to Nix Store.
+                :::
+
+                [GitLab documentation]: https://docs.gitlab.com/17.0/ee/ci/runners/new_creation_workflow.html#estimated-time-frame-for-planned-changes
+              '';
+            };
+            registrationConfigFile = mkOption {
+              type = with types; nullOr path;
+              default = null;
+              description = ''
+                Absolute path to a file with environment variables
+                used for gitlab-runner registration with *runner registration
+                tokens*.
+
+                A list of all supported environment variables can be found in
+                `gitlab-runner register --help`.
+
+                The ones you probably want to set are:
+                - `CI_SERVER_URL=<CI server URL>`
+                - `REGISTRATION_TOKEN=<registration secret>`
+
+                Support for *runner registration tokens* is deprecated since
+                GitLab 16.0, has been disabled by default in GitLab 17.0 and
+                will be removed in GitLab 18.0, as outlined in the
+                [GitLab documentation]. Please consider migrating to
+                [runner authentication tokens] and check the documentation on
+                {option}`services.gitlab-runner.services.<name>.authenticationTokenConfigFile`.
+
+                ::: {.warning}
+                Make sure to use a quoted absolute path,
+                or it is going to be copied to Nix Store.
+                :::
+
+                [GitLab documentation]: https://docs.gitlab.com/17.0/ee/ci/runners/new_creation_workflow.html#estimated-time-frame-for-planned-changes
+                [runner authentication tokens]: https://docs.gitlab.com/17.0/ee/ci/runners/new_creation_workflow.html#the-new-runner-registration-workflow
+              '';
+            };
+            registrationFlags = mkOption {
+              type = types.listOf types.str;
+              default = [ ];
+              example = [ "--docker-helper-image my/gitlab-runner-helper" ];
+              description = ''
+                Extra command-line flags passed to
+                `gitlab-runner register`.
+                Execute `gitlab-runner register --help`
+                for a list of supported flags.
+              '';
+            };
+            environmentVariables = mkOption {
+              type = types.attrsOf types.str;
+              default = { };
+              example = {
+                NAME = "value";
+              };
+              description = ''
+                Custom environment variables injected to build environment.
+                For secrets you can use {option}`registrationConfigFile`
+                with `RUNNER_ENV` variable set.
+              '';
+            };
+            description = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = ''
+                Name/description of the runner.
+              '';
+            };
+            executor = mkOption {
+              type = types.str;
+              default = "docker";
+              description = ''
+                Select executor, eg. shell, docker, etc.
+                See [runner executor documentation](https://docs.gitlab.com/runner/executors/) for more information.
+              '';
+            };
+            buildsDir = mkOption {
+              type = types.nullOr types.path;
+              default = null;
+              example = "/var/lib/gitlab-runner/builds";
+              description = ''
+                Absolute path to a directory where builds will be stored
+                in context of selected executor (Locally, Docker, SSH).
+              '';
+            };
+            cloneUrl = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              example = "http://gitlab.example.local";
+              description = ''
+                Overwrite the URL for the GitLab instance. Used if the Runner can’t connect to GitLab on the URL GitLab exposes itself.
+              '';
+            };
+            dockerImage = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              description = ''
+                Docker image to be used.
+              '';
+            };
+            dockerPullPolicy = mkOption {
+              type = types.nullOr (
+                types.enum [
+                  "always"
+                  "never"
+                  "if-not-present"
+                ]
+              );
+              default = null;
+              description = ''
+                Default pull-policy for Docker images
+              '';
+            };
+            dockerVolumes = mkOption {
+              type = types.listOf types.str;
+              default = [ ];
+              example = [ "/var/run/docker.sock:/var/run/docker.sock" ];
+              description = ''
+                Bind-mount a volume and create it
+                if it doesn't exist prior to mounting.
+              '';
+            };
+            dockerDisableCache = mkOption {
+              type = types.bool;
+              default = false;
+              description = ''
+                Disable all container caching.
+              '';
+            };
+            dockerPrivileged = mkOption {
+              type = types.bool;
+              default = false;
+              description = ''
+                Give extended privileges to container.
+              '';
+            };
+            dockerExtraHosts = mkOption {
+              type = types.listOf types.str;
+              default = [ ];
+              example = [ "other-host:127.0.0.1" ];
+              description = ''
+                Add a custom host-to-IP mapping.
+              '';
+            };
+            dockerAllowedImages = mkOption {
+              type = types.listOf types.str;
+              default = [ ];
+              example = [
+                "ruby:*"
+                "python:*"
+                "php:*"
+                "my.registry.tld:5000/*:*"
+              ];
+              description = ''
+                Whitelist allowed images.
+              '';
+            };
+            dockerAllowedServices = mkOption {
+              type = types.listOf types.str;
+              default = [ ];
+              example = [
+                "postgres:9"
+                "redis:*"
+                "mysql:*"
+              ];
+              description = ''
+                Whitelist allowed services.
+              '';
+            };
+            preGetSourcesScript = mkOption {
+              type = types.nullOr (types.either types.str types.path);
+              default = null;
+              description = ''
+                Runner-specific command script executed before code is pulled.
+              '';
+            };
+            postGetSourcesScript = mkOption {
+              type = types.nullOr (types.either types.str types.path);
+              default = null;
+              description = ''
+                Runner-specific command script executed after code is pulled.
+              '';
+            };
+            preBuildScript = mkOption {
+              type = types.nullOr (types.either types.str types.path);
+              default = null;
+              description = ''
+                Runner-specific command script executed after code is pulled,
+                just before build executes.
+              '';
+            };
+            postBuildScript = mkOption {
+              type = types.nullOr (types.either types.str types.path);
+              default = null;
+              description = ''
+                Runner-specific command script executed after code is pulled
+                and just after build executes.
+              '';
+            };
+            tagList = mkOption {
+              type = types.listOf types.str;
+              default = [ ];
+              description = ''
+                Tag list.
+
+                This option has no effect for runners registered with an runner
+                authentication tokens and will be ignored.
+              '';
+            };
+            runUntagged = mkOption {
+              type = types.bool;
+              default = false;
+              description = ''
+                Register to run untagged builds; defaults to
+                `true` when {option}`tagList` is empty.
+
+                This option has no effect for runners registered with an runner
+                authentication tokens and will be ignored.
+              '';
+            };
+            limit = mkOption {
+              type = types.int;
+              default = 0;
+              description = ''
+                Limit how many jobs can be handled concurrently by this service.
+                0 (default) simply means don't limit.
+              '';
+            };
+            requestConcurrency = mkOption {
+              type = types.int;
+              default = 0;
+              description = ''
+                Limit number of concurrent requests for new jobs from GitLab.
+              '';
+            };
+            maximumTimeout = mkOption {
+              type = types.int;
+              default = 0;
+              description = ''
+                What is the maximum timeout (in seconds) that will be set for
+                job when using this Runner. 0 (default) simply means don't limit.
+
+                This option has no effect for runners registered with an runner
+                authentication tokens and will be ignored.
+              '';
+            };
+            protected = mkOption {
+              type = types.bool;
+              default = false;
+              description = ''
+                When set to true Runner will only run on pipelines
+                triggered on protected branches.
+
+                This option has no effect for runners registered with an runner
+                authentication tokens and will be ignored.
+              '';
+            };
+            debugTraceDisabled = mkOption {
+              type = types.bool;
+              default = false;
+              description = ''
+                When set to true Runner will disable the possibility of
+                using the `CI_DEBUG_TRACE` feature.
+              '';
+            };
+          };
+        }
+      );
+    };
+    clear-docker-cache = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to periodically prune gitlab runner's Docker resources. If
+          enabled, a systemd timer will run {command}`clear-docker-cache` as
+          specified by the `dates` option.
+        '';
+      };
+
+      flags = mkOption {
+        type = types.listOf types.str;
+        default = [ ];
+        example = [ "prune" ];
+        description = ''
+          Any additional flags passed to {command}`clear-docker-cache`.
+        '';
+      };
+
+      dates = mkOption {
+        default = "weekly";
+        type = types.str;
+        description = ''
+          Specification (in the format described by
+          {manpage}`systemd.time(7)`) of the time at
+          which the prune will occur.
+        '';
+      };
+
+      package = mkOption {
+        default = config.virtualisation.docker.package;
+        defaultText = literalExpression "config.virtualisation.docker.package";
+        example = literalExpression "pkgs.docker";
+        description = "Docker package to use for clearing up docker cache.";
+      };
+    };
+  };
+  config = mkIf cfg.enable {
+    assertions = mapAttrsToList (name: serviceConfig: {
+      assertion =
+        serviceConfig.registrationConfigFile == null || serviceConfig.authenticationTokenConfigFile == null;
+      message = "`services.gitlab-runner.${name}.registrationConfigFile` and `services.gitlab-runner.services.${name}.authenticationTokenConfigFile` are mutually exclusive.";
+    }) cfg.services;
+
+    warnings =
+      mapAttrsToList (
+        name: serviceConfig:
+        "services.gitlab-runner.services.${name}.`registrationConfigFile` points to a file in Nix Store. You should use quoted absolute path to prevent this."
+      ) (filterAttrs (name: serviceConfig: isStorePath serviceConfig.registrationConfigFile) cfg.services)
+      ++
+        mapAttrsToList
+          (
+            name: serviceConfig:
+            "services.gitlab-runner.services.${name}.`authenticationTokenConfigFile` points to a file in Nix Store. You should use quoted absolute path to prevent this."
+          )
+          (
+            filterAttrs (
+              name: serviceConfig: isStorePath serviceConfig.authenticationTokenConfigFile
+            ) cfg.services
+          )
+      ++
+        mapAttrsToList
+          (name: serviceConfig: ''
+            Runner registration tokens have been deprecated and disabled by default in GitLab >= 17.0.
+            Consider migrating to runner authentication tokens by setting `services.gitlab-runner.services.${name}.authenticationTokenConfigFile`.
+            https://docs.gitlab.com/17.0/ee/ci/runners/new_creation_workflow.html'')
+          (
+            filterAttrs (name: serviceConfig: serviceConfig.authenticationTokenConfigFile == null) cfg.services
+          )
+      ++
+        mapAttrsToList
+          (
+            name: serviceConfig:
+            ''`services.gitlab-runner.services.${name}.protected` with runner authentication tokens has no effect and will be ignored. Please remove it from your configuration.''
+          )
+          (
+            filterAttrs (
+              name: serviceConfig:
+              serviceConfig.authenticationTokenConfigFile != null && serviceConfig.protected == true
+            ) cfg.services
+          )
+      ++
+        mapAttrsToList
+          (
+            name: serviceConfig:
+            ''`services.gitlab-runner.services.${name}.runUntagged` with runner authentication tokens has no effect and will be ignored. Please remove it from your configuration.''
+          )
+          (
+            filterAttrs (
+              name: serviceConfig:
+              serviceConfig.authenticationTokenConfigFile != null && serviceConfig.runUntagged == true
+            ) cfg.services
+          )
+      ++
+        mapAttrsToList
+          (
+            name: v:
+            ''`services.gitlab-runner.services.${name}.maximumTimeout` with runner authentication tokens has no effect and will be ignored. Please remove it from your configuration.''
+          )
+          (
+            filterAttrs (
+              name: serviceConfig:
+              serviceConfig.authenticationTokenConfigFile != null && serviceConfig.maximumTimeout != 0
+            ) cfg.services
+          )
+      ++
+        mapAttrsToList
+          (
+            name: v:
+            ''`services.gitlab-runner.services.${name}.tagList` with runner authentication tokens has no effect and will be ignored. Please remove it from your configuration.''
+          )
+          (
+            filterAttrs (
+              serviceName: serviceConfig:
+              serviceConfig.authenticationTokenConfigFile != null && serviceConfig.tagList != [ ]
+            ) cfg.services
+          );
+
+    environment.systemPackages = [ cfg.package ];
+    systemd.services.gitlab-runner = {
+      description = "Gitlab Runner";
+      documentation = [ "https://docs.gitlab.com/runner/" ];
+      after = [
+        "network.target"
+      ]
+      ++ optional hasDocker "docker.service"
+      ++ optional hasPodman "podman.service";
+
+      requires = optional hasDocker "docker.service" ++ optional hasPodman "podman.service";
+      wantedBy = [ "multi-user.target" ];
+      environment = config.networking.proxy.envVars // {
+        HOME = "/var/lib/gitlab-runner";
+      };
+
+      path =
+        (with pkgs; [
+          bash
+          gawk
+          jq
+          moreutils
+          remarshal
+          util-linux
+        ])
+        ++ [ cfg.package ]
+        ++ cfg.extraPackages;
+
+      reloadIfChanged = true;
+      serviceConfig = {
+        # Set `DynamicUser` under `systemd.services.gitlab-runner.serviceConfig`
+        # to `lib.mkForce false` in your configuration to run this service as root.
+        # You can also set `User` and `Group` options to run this service as desired user.
+        # Make sure to restart service or changes won't apply.
+        DynamicUser = true;
+        StateDirectory = "gitlab-runner";
+        SupplementaryGroups = optional hasDocker "docker" ++ optional hasPodman "podman";
+        ExecStartPre = "!${configureScript}/bin/gitlab-runner-configure";
+        ExecStart = "${startScript}/bin/gitlab-runner-start";
+        ExecReload = "!${configureScript}/bin/gitlab-runner-configure";
+      }
+      // optionalAttrs cfg.gracefulTermination {
+        TimeoutStopSec = "${cfg.gracefulTimeout}";
+        KillSignal = "SIGQUIT";
+        KillMode = "process";
+      };
+    };
+    # Enable periodic clear-docker-cache script
+    systemd.services.gitlab-runner-clear-docker-cache =
+      mkIf (cfg.clear-docker-cache.enable && (any (s: s.executor == "docker") (attrValues cfg.services)))
+        {
+          description = "Prune gitlab-runner docker resources";
+          restartIfChanged = false;
+          unitConfig.X-StopOnRemoval = false;
+
+          serviceConfig.Type = "oneshot";
+
+          path = [
+            cfg.clear-docker-cache.package
+            pkgs.gawk
+          ];
+
+          script = ''
+            ${pkgs.gitlab-runner}/bin/clear-docker-cache ${toString cfg.clear-docker-cache.flags}
+          '';
+
+          startAt = cfg.clear-docker-cache.dates;
+        };
+    # Enable docker if `docker` executor is used in any service
+    virtualisation.docker.enable = mkIf (any (s: s.executor == "docker") (attrValues cfg.services)) (
+      mkDefault true
+    );
+  };
+  imports = [
+    (mkRenamedOptionModule
+      [ "services" "gitlab-runner" "packages" ]
+      [ "services" "gitlab-runner" "extraPackages" ]
+    )
+    (mkRemovedOptionModule [
+      "services"
+      "gitlab-runner"
+      "configOptions"
+    ] "Use services.gitlab-runner.services option instead")
+    (mkRemovedOptionModule [
+      "services"
+      "gitlab-runner"
+      "workDir"
+    ] "You should move contents of workDir (if any) to /var/lib/gitlab-runner")
+
+    (mkRenamedOptionModule
+      [ "services" "gitlab-runner" "checkInterval" ]
+      [ "services" "gitlab-runner" "settings" "check_interval" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "gitlab-runner" "concurrent" ]
+      [ "services" "gitlab-runner" "settings" "concurrent" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "gitlab-runner" "sentryDSN" ]
+      [ "services" "gitlab-runner" "settings" "sentry_dsn" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "gitlab-runner" "prometheusListenAddress" ]
+      [ "services" "gitlab-runner" "settings" "listen_address" ]
+    )
+
+    (mkRenamedOptionModule
+      [ "services" "gitlab-runner" "sessionServer" "listenAddress" ]
+      [ "services" "gitlab-runner" "settings" "session_server" "listen_address" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "gitlab-runner" "sessionServer" "advertiseAddress" ]
+      [ "services" "gitlab-runner" "settings" "session_server" "advertise_address" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "gitlab-runner" "sessionServer" "sessionTimeout" ]
+      [ "services" "gitlab-runner" "settings" "session_server" "session_timeout" ]
+    )
+  ];
+
+  meta.maintainers = teams.gitlab.members;
+}
diff --git a/nixos/modules/services/misc/gitlab.md b/nixos/modules/services/misc/gitlab.md
index 60c0e9310acd..5fbb66cf100b 100644
--- a/nixos/modules/services/misc/gitlab.md
+++ b/nixos/modules/services/misc/gitlab.md
@@ -10,6 +10,7 @@ configure a webserver to proxy HTTP requests to the socket.
 
 For instance, the following configuration could be used to use nginx as
 frontend proxy:
+
 ```nix
 {
   services.nginx = {
@@ -40,6 +41,7 @@ The default state dir is `/var/gitlab/state`. This is where
 all data like the repositories and uploads will be stored.
 
 A basic configuration with some custom settings could look like this:
+
 ```nix
 {
   services.gitlab = {
@@ -104,6 +106,7 @@ the [services.gitlab.backup.startAt](#opt-services.gitlab.backup.startAt)
 option to configure regular backups.
 
 To run a manual backup, start the `gitlab-backup` service:
+
 ```ShellSession
 $ systemctl start gitlab-backup.service
 ```
@@ -116,6 +119,11 @@ will have to run the command as the user that you configured to run
 GitLab with.
 
 A list of all available rake tasks can be obtained by running:
+
 ```ShellSession
 $ sudo -u git -H gitlab-rake -T
 ```
+
+## Runner {#module-service-gitlab-runner}
+
+See [section](#module-services-gitlab-runner).
