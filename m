From: "Jack Rosenberg" <github@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] Revert "[Revert]: "nixos/traefik: refactor" due to issues with complex configurations and failing testcases."
Date: Mon, 16 Feb 2026 10:01:35 +0000
Message-ID: <490985.patch.8414c6720c90@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985/commits/8414c6720c906658e5c28c1b121bf13456acf00f
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Fernando Rodrigues <alpha@sigmasquadron.net>
Co-Authored-By: TheRealGramdalf <gramdalftech@gmail.com>
Co-Authored-By: Florian Schubert <30634234+JamesofScout@users.noreply.github.com>
---
 .../manual/release-notes/rl-2611.section.md   |   3 +
 .../modules/services/networking/pangolin.nix  |  17 +-
 .../modules/services/web-servers/traefik.nix  | 545 +++++++++++++++---
 3 files changed, 468 insertions(+), 97 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e84c3bfbbd63..6cb87a792d9b 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -168,6 +168,9 @@
 
 - [firefox-syncserver.database.type](#opt-services.firefox-syncserver.database.type) no longer defaults to `"mysql"`. You must now explicitly choose between `"mysql"` and `"postgresql"`. New deployments should prefer PostgreSQL.
 
++ The Traefik module has been refactored to allow new ways to deploy the install and routing configuration files, as well as nixpkgs packaged plugins. See [Migrating traefik for pre 26.11 configurations](#module-services-traefik-migrating-to-26.11).
++
+>>>>>>> conflict 1 of 1 ends
 ## Other Notable Changes {#sec-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
index 37fb0935be87..08dad4ed6422 100644
--- a/nixos/modules/services/networking/pangolin.nix
+++ b/nixos/modules/services/networking/pangolin.nix
@@ -225,13 +225,10 @@ in
           isSystemUser = true;
         };
       };
-      groups.fossorial = {
-        members = [
-          "pangolin"
-          "gerbil"
-          "traefik"
-        ];
-      };
+      groups.fossorial.members = [
+        "pangolin"
+        "gerbil"
+      ];
     };
     # order is as follows
     # "pangolin.service"
@@ -455,9 +452,9 @@ in
 
     services.traefik = {
       enable = true;
-      group = "fossorial";
+      supplementaryGroups = [ "fossorial" ];
       dataDir = "${cfg.dataDir}/config/traefik";
-      staticConfigOptions = {
+      install.settings = {
         providers.http = {
           endpoint = "http://localhost:${toString finalSettings.server.internal_port}/api/v1/traefik-config";
           pollInterval = "5s";
@@ -495,7 +492,7 @@ in
           };
         };
       };
-      dynamicConfigOptions = {
+      routing.files."pangolin".settings = {
         http = {
           middlewares.redirect-to-https.redirectScheme.scheme = "https";
           routers = {
diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index e1f1f73a15e8..d49f187de3a6 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -1,166 +1,537 @@
 {
+  options,
   config,
   lib,
   pkgs,
   ...
 }:
 
-with lib;
-
 let
+  inherit (lib.types)
+    attrsOf
+    bool
+    listOf
+    nullOr
+    path
+    str
+    submodule
+    ;
+  inherit (lib)
+    attrByPath
+    concatMapStringsSep
+    concatStringsSep
+    filter
+    getExe
+    literalExpression
+    maintainers
+    mapAttrs'
+    mkDefault
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    mkPackageOption
+    mkRenamedOptionModule
+    nameValuePair
+    optional
+    optionalAttrs
+    remove
+    splitStringBy
+    ;
+
   cfg = config.services.traefik;
+  opt = options.services.traefik;
 
-  format = pkgs.formats.toml { };
+  # check if the option has been changed
+  ## isDefault :: String -> bool
+  ## eg. isDefault "install.settings" == (cfg.install.settings == opt.install.settings.default)
+  isDefault =
+    attrPathStr:
+    let
+      sepPath = splitStringBy (prev: curr: builtins.elem curr [ "." ]) false attrPathStr;
+    in
+    attrByPath (sepPath ++ [ "default" ]) (throw "isDefault failed") opt
+    == attrByPath sepPath (throw "isDefault failed") cfg;
 
-  dynamicConfigFile =
-    if cfg.dynamicConfigFile == null then
-      format.generate "config.toml" cfg.dynamicConfigOptions
-    else
-      cfg.dynamicConfigFile;
+  # JSON is considered valid YAML by Traefik.
+  format = pkgs.formats.json { };
 
-  staticConfigFile =
-    if cfg.staticConfigFile == null then
-      format.generate "config.toml" (
-        recursiveUpdate cfg.staticConfigOptions {
-          providers.file.filename = "${dynamicConfigFile}";
-        }
-      )
+  installFile =
+    if cfg.install.file == null then
+      format.generate "install_config.json" cfg.install.settings
     else
-      cfg.staticConfigFile;
+      cfg.install.file;
 
-  finalStaticConfigFile =
-    if cfg.environmentFiles == [ ] then staticConfigFile else "/run/traefik/config.toml";
+  finalInstallFile = if cfg.useEnvSubst then "/run/traefik/config.json" else installFile;
 in
 {
+  imports = [
+    (mkRenamedOptionModule
+      [
+        "services"
+        "traefik"
+        "staticConfigFile"
+      ]
+      [
+        "services"
+        "traefik"
+        "install"
+        "file"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "services"
+        "traefik"
+        "staticConfigOptions"
+      ]
+      [
+        "services"
+        "traefik"
+        "install"
+        "settings"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "services"
+        "traefik"
+        "dynamicConfigFile"
+      ]
+      [
+        "services"
+        "traefik"
+        "routing"
+        "file"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "services"
+        "traefik"
+        "dynamicConfigOptions"
+      ]
+      [
+        "services"
+        "traefik"
+        "routing"
+        "settings"
+      ]
+    )
+  ];
   options.services.traefik = {
     enable = mkEnableOption "Traefik web server";
+    package = mkPackageOption pkgs "traefik" { };
 
-    staticConfigFile = mkOption {
-      default = null;
-      example = literalExpression "/path/to/static_config.toml";
-      type = types.nullOr types.path;
-      description = ''
-        Path to traefik's static configuration to use.
-        (Using that option has precedence over `staticConfigOptions` and `dynamicConfigOptions`)
-      '';
-    };
+    install = {
+      file = mkOption {
+        default = null;
+        example = literalExpression "/path/to/install_config.toml";
+        type = nullOr path;
+        description = ''
+          Path to Traefik's install configuration file.
 
-    staticConfigOptions = mkOption {
-      description = ''
-        Static configuration for Traefik.
-      '';
-      type = format.type;
-      default = {
-        entryPoints.http.address = ":80";
+          ::: {.note}
+          Using this option has precedence over {option}`services.traefik.install.settings`.
+          :::
+        '';
       };
-      example = {
-        entryPoints.web.address = ":8080";
-        entryPoints.http.address = ":80";
+      settings = mkOption {
+        description = ''
+          Install configuration for Traefik, written in Nix.
 
-        api = { };
+          ::: {.note}
+          This will be serialized to JSON (which is considered valid YAML) at build, and passed to Traefik as `--configfile`.
+          :::
+        '';
+        type = format.type;
+        default = {
+          entryPoints.http.address = ":80";
+        };
+        example = {
+          entryPoints = {
+            "web" = {
+              address = ":80";
+              http.redirections.entryPoint = {
+                permanent = true;
+                scheme = "https";
+                to = "websecure";
+              };
+            };
+            "websecure" = {
+              address = ":443";
+              asDefault = true;
+            };
+          };
+        };
       };
     };
 
-    dynamicConfigFile = mkOption {
-      default = null;
-      example = literalExpression "/path/to/dynamic_config.toml";
-      type = types.nullOr types.path;
-      description = ''
-        Path to traefik's dynamic configuration to use.
-        (Using that option has precedence over `dynamicConfigOptions`)
-      '';
-    };
+    routing = {
+      file = mkOption {
+        default = null;
+        example = literalExpression "/path/to/routing_config.toml";
+        type = nullOr path;
+        description = ''
+          Path to Traefik's routing configuration file.
 
-    dynamicConfigOptions = mkOption {
-      description = ''
-        Dynamic configuration for Traefik.
-      '';
-      type = format.type;
-      default = { };
-      example = {
-        http.routers.router1 = {
-          rule = "Host(`localhost`)";
-          service = "service1";
+          ::: {.note}
+          You cannot use this option alongside the declarative configuration options.
+          :::
+        '';
+      };
+      dir = mkOption {
+        default = null;
+        example = literalExpression "/var/lib/traefik/routing";
+        type = nullOr path;
+        description = ''
+          Path to the directory Traefik should watch for configuration files.
+
+          ::: {.warning}
+          Files in this directory matching the glob `_nixos-*` (reserved for Nix-managed routing configurations) will be deleted as part of
+          `systemd-tmpfiles-resetup.service`, _**regardless of their origin.**_.
+          :::
+        '';
+      };
+      files = mkOption {
+        type = attrsOf (submodule {
+          options.settings = mkOption {
+            type = format.type;
+            description = ''
+              Routing configuration for Traefik, written in Nix.
+
+              ::: {.note}
+              This will be serialized to JSON (which is considered valid YAML) at build, and passed as part of the install file.
+              :::
+            '';
+            example = {
+              http.routers."api" = {
+                service = "api@internal";
+                rule = "Host(`localhost`)";
+              };
+            };
+          };
+        });
+        default = { };
+        example = {
+          "dashboard".settings = {
+            http.routers."api" = {
+              service = "api@internal";
+              rule = "Host(`198.51.100.1`)";
+            };
+          };
         };
+        description = ''
+          Routing configuration files to write. These are symlinked in `services.traefik.routing.dir` upon activation,
+          allowing configuration to be upated without restarting the primary daemon.
 
-        http.services.service1.loadBalancer.servers = [ { url = "http://localhost:8080"; } ];
+          ::: {.note}
+          Due to [a limitation in Traefik](https://github.com/traefik/traefik/issues/10890); any syntax error in a routing configuration will cause the _**entire file provider**_ to be ignored.
+          This may cause interuption in service, which may include access to the Traefik dashboard, if [enabled and configured](https://doc.traefik.io/traefik/reference/install-configuration/api-dashboard/).
+          :::
+        '';
+      };
+      # TODO: Drop in 27.05.
+      settings = mkOption {
+        type = format.type;
+        description = ''
+          Routing configuration for Traefik, written in Nix.
+          This option is intended for easily migrating pre-26.11 Traefik configurations, and will be removed in NixOS 27.05.
+
+          ::: {.note}
+          Configurations added here will be translated into a file for {option}`services.traefik.routing.files`, named `custom-migrated`.
+          :::
+        '';
+        default = { };
+        example = {
+          http.routers."api" = {
+            service = "api@internal";
+            rule = "Host(`localhost`)";
+          };
+        };
       };
     };
 
     dataDir = mkOption {
       default = "/var/lib/traefik";
-      type = types.path;
+      type = path;
+      description = ''
+        Location for any persistent data Traefik creates, such as the ACME certificate store.
+
+        ::: {.note}
+        If left as the default value, this directory will automatically be created
+        before the Traefik server starts, otherwise you are responsible for ensuring
+        the directory exists with appropriate ownership and permissions.
+        :::
+      '';
+    };
+
+    user = mkOption {
+      default = "traefik";
+      type = str;
       description = ''
-        Location for any persistent data traefik creates, ie. acme
+        User under which Traefik runs.
+
+        ::: {.note}
+        If left as the default value this user will automatically be created
+        on system activation, otherwise you are responsible for
+        ensuring the user exists before the Traefik service starts.
+        :::
       '';
     };
 
     group = mkOption {
       default = "traefik";
-      type = types.str;
-      example = "docker";
+      type = str;
       description = ''
-        Set the group that traefik runs under.
-        For the docker backend this needs to be set to `docker` instead.
+        Primary group under which Traefik runs.
+        For the Docker backend, use {option}`services.traefik.supplementaryGroups` instead of overriding this option.
+
+        ::: {.note}
+        If left as the default value this group will automatically be created
+        on system activation, otherwise you are responsible for
+        ensuring the group exists before the Traefik service starts.
+        :::
       '';
     };
 
-    package = mkPackageOption pkgs "traefik" { };
+    supplementaryGroups = mkOption {
+      default = [ ];
+      type = listOf str;
+      example = [ "docker" ];
+      description = ''
+        Additional groups under which Traefik runs.
+        This can be used to give additional permissions, such as the group required by the `docker` provider.
+
+        ::: {.note}
+        With the `docker` provider, Traefik manages connection to containers via the Docker socket,
+        which requires membership of the `docker` group for write access.
+        :::
+      '';
+    };
 
     environmentFiles = mkOption {
       default = [ ];
-      type = types.listOf types.path;
+      type = listOf path;
       example = [ "/run/secrets/traefik.env" ];
       description = ''
-        Files to load as environment file. Environment variables from this file
-        will be substituted into the static configuration file using envsubst.
+        Files to load as an environment file just before Traefik starts.
+        This can be used to pass secrets such as [DNS challenge API tokens](https://doc.traefik.io/traefik/reference/install-configuration/tls/certificate-resolvers/acme/#providers) or [ENV variables](https://doc.traefik.io/traefik/reference/install-configuration/boot-environment/#environment-variables).
+        ```
+        DESEC_TOKEN=
+        TRAEFIK_CERTIFICATESRESOLVERS_<NAME>_ACME_EAB_HMACENCODED=
+        TRAEFIK_CERTIFICATESRESOLVERS_<NAME>_ACME_EAB_KID=
+        ```
+        ::: {.warn}
+        The traefik install configuration methods (env, CLI, and file) are mutually exclusive.
+        :::
+
+        Rather than setting secret values with the traefik environment variable syntax,
+        it is recommended to set arbitrary environment variables, then reference them with `$VARNAME` in e.g.
+        {option}`services.traefik.install.settings`, like so:
+        ```nix
+        {
+          services.traefik = {
+            install.settings.somesecretvalue = "$SECRETNAME";
+            useEnvSubst = true; # Necessary in order to use environment variables in the Traefik config.
+            environmentFiles = [ /path/to/file/that/defines/SECRETNAME ];
+          };
+        }
+        ```
+      '';
+    };
+
+    useEnvSubst = mkOption {
+      default = cfg.environmentFiles != [ ];
+      defaultText = "config.services.traefik.environmentFiles != [ ]";
+      type = bool;
+      example = true;
+      description = ''
+        Whether to use `envSubst` in the `ExecStartPre` phase to augment the generated install config. See {option}`services.traefik.environmentFiles`.
+
+        ::: {.note}
+        If you use environment files with Traefik but *do not* utilise environment variables in the install config, this can safely be disabled to reduce startup time.
+        :::
       '';
     };
   };
 
   config = mkIf cfg.enable {
-    systemd.tmpfiles.rules = [ "d '${cfg.dataDir}' 0700 traefik traefik - -" ];
+    assertions = [
+      {
+        assertion = (!(isDefault "install.file")) -> isDefault "install.settings";
+        message = ''
+          The 'services.traefik.install.file' and 'services.traefik.install.settings'
+          options are mutually exclusive for the Traefik install config.
+          It is recommended to use 'settings'.
+        '';
+      }
+      # {
+      #   assertion =
+      #     (!(isDefault "install.file"))
+      #     -> (
+      #       builtins.all (map isDefault [
+      #       "routing.files"
+      #       "routing.dir"
+      #       "routing.file"
+      #       ])
+      #     );
+      #   message = ''
+      #     None of the routing configuration options may be used if Traefik is being managed imperatively.
+      #     The following options have non-default values:
+      #       - ${
+      #         concatMapStringsSep "\n  - " (str: "'services.traefik.routing.${str}'") (
+      #           filter (attr: !(isDefault "routing.${attr}")) [
+      #             "files"
+      #             "dir"
+      #             "file"
+      #             "settings" # TODO: Drop in 26.11.
+      #           ]
+      #         )
+      #       }
+      #   '';
+      # }
+      {
+        assertion = !(isDefault "routing.file") -> isDefault "routing.dir";
+        message = ''
+          The 'services.traefik.routing.file' and 'services.traefik.routing.dir' options
+          are mutually exclusive for the Traefik routing config. It is recommended to use
+          'services.traefik.routing.dir' with 'services.traefik.routing.files'.
+        '';
+      }
+      {
+        assertion = !(isDefault "routing.files") -> !(isDefault "routing.dir");
+        message = ''
+          'services.traefik.routing.files' requires the routing file provider to be set
+          to a directory. Please set a path for 'services.traefik.routing.dir'.
+        '';
+      }
+      {
+        assertion = cfg.group != "docker";
+        message = ''
+          Setting the primary group to 'docker' will cause files, such as those generated
+          by 'services.traefik.routing.files', to be owned by the group 'docker', which
+          may be a security risk. Use 'services.traefik.supplementaryGroups' instead.
+        '';
+      }
+    ];
+
+    warnings =
+      optional (!(builtins.elem "docker" cfg.supplementaryGroups -> config.virtualisation.docker.enable))
+        "'services.traefik.supplementaryGroups' contains the 'docker' group, but 'services.docker' is not enabled."
+      ++ optional (!(isDefault "routing.settings")) ''
+        'services.traefik.routing.settings' is in use, but that option is deprecated.
+        Please migrate your configuration to an explicit file instead.
+
+        You may do so by moving the value of 'services.traefik.routing.settings' to
+        'services.traefik.routing.files.<name>.settings', where <name> is an arbitrary
+        string that ideally identifies the configuration's purpose.
+
+        The following files define 'services.traefik.routing.settings' and should be migrated:
+          - ${
+            concatStringsSep "\n  - " (
+              remove ./traefik.nix (map (attr: attr.file) opt.routing.settings.definitionsWithLocations)
+            )
+          }
+      '';
+
+    # https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes
+    boot.kernel.sysctl = {
+      "net.core.rmem_max" = 2500000;
+      "net.core.wmem_max" = 2500000;
+    };
+
+    # If a routing file or directory has been set, add it as a provider in the install configuration
+    services.traefik = mkIf (isDefault "install.file") {
+      routing.files = mkIf (!(isDefault "install.file")) {
+        "custom-migrated".settings = cfg.routing.settings;
+      };
+      install.settings = mkIf (!(isDefault "routing.dir") || !(isDefault "routing.file")) {
+        providers.file = {
+          directory = mkIf (!(isDefault "routing.dir")) cfg.routing.dir;
+          filename = mkIf (!(isDefault "routing.file")) cfg.routing.file;
+          watch = mkDefault true;
+        };
+      };
+    };
 
     systemd.services.traefik = {
-      description = "Traefik web server";
+      description = "Traefik reverse proxy";
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
       startLimitIntervalSec = 86400;
       startLimitBurst = 5;
       serviceConfig = {
+        Documentation = "https://doc.traefik.io/traefik/";
         EnvironmentFile = cfg.environmentFiles;
-        ExecStartPre = lib.optional (
-          cfg.environmentFiles != [ ]
-        ) "${pkgs.envsubst}/bin/envsubst -i '${staticConfigFile}' -o '${finalStaticConfigFile}'";
-        ExecStart = "${cfg.package}/bin/traefik --configfile=${finalStaticConfigFile}";
-        Type = "simple";
-        User = "traefik";
+        ExecStartPre = optional cfg.useEnvSubst "${getExe pkgs.envsubst} -i '${installFile}' > '${finalInstallFile}'";
+        ExecStart = "${getExe cfg.package} --configfile=${finalInstallFile}";
+        Type = "notify";
+        User = cfg.user;
         Group = cfg.group;
-        Restart = "on-failure";
+        SupplementaryGroups = mkIf (cfg.supplementaryGroups != [ ]) cfg.supplementaryGroups;
+        Restart = "always";
         AmbientCapabilities = "cap_net_bind_service";
         CapabilityBoundingSet = "cap_net_bind_service";
         NoNewPrivileges = true;
-        LimitNPROC = 64;
+        TasksMax = 64;
         LimitNOFILE = 1048576;
         PrivateTmp = true;
         PrivateDevices = true;
         ProtectHome = true;
-        ProtectSystem = "full";
+        ProtectSystem = "strict";
+        ProtectKernelTunables = true;
+        ProtectControlGroups = true;
         ReadWritePaths = [ cfg.dataDir ];
-        RuntimeDirectory = "traefik";
+        ReadOnlyPaths = optional (cfg.routing.dir != null) cfg.routing.dir;
         RuntimeDirectoryMode = "0700";
+        RuntimeDirectory = "traefik";
         WorkingDirectory = cfg.dataDir;
+        WatchdogSec = "1s";
       };
     };
 
-    users.users.traefik = {
-      group = "traefik";
-      home = cfg.dataDir;
-      createHome = true;
-      isSystemUser = true;
-    };
+    systemd.tmpfiles.settings."10-traefik" = mkMerge [
+      (mkIf (cfg.user == "traefik") {
+        ${cfg.dataDir}.d = {
+          inherit (cfg) user group;
+          mode = "0700";
+        };
+      })
+      (mkIf (cfg.routing.dir != null) (
+        {
+          ${cfg.routing.dir}.d = {
+            inherit (cfg) user group;
+            mode = "0700";
+          };
+          "${cfg.routing.dir}/_nixos-*".r = { };
+        }
+        // (mapAttrs' (
+          name: value:
+          nameValuePair "${cfg.routing.dir}/_nixos-${name}.yml" {
+            "L+" = {
+              mode = "0444";
+              argument = toString (format.generate name value.settings);
+            };
+          }
+        ) cfg.routing.files)
+      ))
+    ];
 
-    users.groups.traefik = { };
+    users = {
+      users = optionalAttrs (cfg.user == "traefik") {
+        traefik = {
+          inherit (cfg) group;
+          isSystemUser = true;
+        };
+      };
+      groups = optionalAttrs (cfg.group == "traefik") { traefik = { }; };
+    };
   };
+
+  meta.maintainers = with maintainers; [
+    jackr
+    therealgramdalf
+  ];
 }
