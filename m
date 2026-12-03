From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/modular-services: add openRC consumer
Date: Thu, 03 Dec 2026 10:34:15 +0000
Message-ID: <597017.patch.9d0a74b1bf76@nixpkgs.nixlore.dev>
In-Reply-To: <597017@nixpkgs.nixlore.dev>
References: <597017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597017/commits/9d0a74b1bf768b166bee65dc1d79f91ec53754f2
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../service/openrc/config-data-path.nix       |  38 +++
 .../modules/system/service/openrc/default.nix |  29 +++
 .../modules/system/service/openrc/service.nix | 208 +++++++++++++++
 .../modules/system/service/openrc/system.nix  | 243 ++++++++++++++++++
 5 files changed, 519 insertions(+)
 create mode 100644 nixos/modules/system/service/openrc/config-data-path.nix
 create mode 100644 nixos/modules/system/service/openrc/default.nix
 create mode 100644 nixos/modules/system/service/openrc/service.nix
 create mode 100644 nixos/modules/system/service/openrc/system.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f94da27e010a..286db7f79553 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2071,6 +2071,7 @@
   ./system/boot/zram-as-tmp.nix
   ./system/boot/zswap.nix
   ./system/etc/etc-activation.nix
+  ./system/service/openrc/system.nix
   ./system/service/systemd/system.nix
   ./system/service/systemd/user.nix
   ./tasks/auto-upgrade.nix
diff --git a/nixos/modules/system/service/openrc/config-data-path.nix b/nixos/modules/system/service/openrc/config-data-path.nix
new file mode 100644
index 000000000000..5321ee8dbf44
--- /dev/null
+++ b/nixos/modules/system/service/openrc/config-data-path.nix
@@ -0,0 +1,38 @@
+# This module sets the path for configData entries in openrc services
+let
+  setPathsModule =
+    prefix:
+    { lib, name, ... }:
+    let
+      inherit (lib) mkOption types;
+      servicePrefix = "${prefix}${name}";
+    in
+    {
+      _class = "service";
+      options = {
+        # Extend portable configData option
+        configData = mkOption {
+          type = types.lazyAttrsOf (
+            types.submodule (
+              { config, ... }:
+              {
+                config = {
+                  path = lib.mkDefault "/etc/system-services/${servicePrefix}/${config.name}";
+                };
+              }
+            )
+          );
+        };
+        services = mkOption {
+          type = types.attrsOf (
+            types.submoduleWith {
+              modules = [
+                (setPathsModule "${servicePrefix}-")
+              ];
+            }
+          );
+        };
+      };
+    };
+in
+setPathsModule ""
diff --git a/nixos/modules/system/service/openrc/default.nix b/nixos/modules/system/service/openrc/default.nix
new file mode 100644
index 000000000000..84f1eb37b00f
--- /dev/null
+++ b/nixos/modules/system/service/openrc/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) types;
+in
+{
+  _class = "nixos";
+
+  name = pkgs.openrc.pname;
+
+  options.modularServices = lib.mkOption {
+    type = types.attrsOf (types.attrsOf types.deferredModule);
+    description = ''
+      Environment-specific variant of the [modular
+      services](https://nixos.org/manual/nixos/unstable/#modular-services),
+      keyed by `<pkg>.<service>`.
+
+      Import the variant matching the target environment, e.g.:
+
+      ```nix
+      imports = [ config.modularServices.ghostunnel.default ];
+      ```
+    '';
+    default = (import ../modular).system;
+  };
+}
diff --git a/nixos/modules/system/service/openrc/service.nix b/nixos/modules/system/service/openrc/service.nix
new file mode 100644
index 000000000000..6df966401c4d
--- /dev/null
+++ b/nixos/modules/system/service/openrc/service.nix
@@ -0,0 +1,208 @@
+{
+  lib,
+  config,
+  ...
+}:
+let
+  inherit (lib)
+    mkOption
+    types
+    ;
+
+  dependencyType = types.listOf types.str;
+in
+{
+  _class = "service";
+  options = {
+    openrc.mainCommand = mkOption {
+      description = ''
+        Main command for the OpenRC init script `command` variable.
+
+        By default, this is set to the first element of {option}`process.argv`.
+      '';
+      type = types.str;
+      default = builtins.head config.process.argv;
+      defaultText = lib.literalExpression "builtins.head config.process.argv";
+    };
+
+    openrc.mainCommandArgs = mkOption {
+      description = ''
+        Arguments for the OpenRC init script `command_args` variable.
+
+        By default, this is set to the remaining elements of {option}`process.argv`.
+      '';
+      type = types.listOf types.str;
+      default = builtins.tail config.process.argv;
+      defaultText = lib.literalExpression "builtins.tail config.process.argv";
+    };
+
+    openrc.service = mkOption {
+      description = ''
+        OpenRC init script configuration for this modular service.
+
+        This option defines the content of the generated OpenRC init script.
+      '';
+      type = types.submodule {
+        options = {
+          description = mkOption {
+            type = types.str;
+            default = "";
+            description = "Description written as `description=` in the init script.";
+          };
+
+          commandBackground = mkOption {
+            type = types.bool;
+            default = true;
+            description = "Whether to run the command in the background (`command_background`).";
+          };
+
+          pidfile = mkOption {
+            type = types.nullOr types.str;
+            default = "/run/\${RC_SVCNAME}.pid";
+            description = "Path to the pidfile used by OpenRC (`pidfile`).";
+          };
+
+          commandUser = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            example = "user:group";
+            description = "User (and optionally group) to run the command as (`command_user`).";
+          };
+
+          directory = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            description = "Working directory for the service (`directory`).";
+          };
+
+          umask = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            example = "027";
+            description = "Umask for the service process (`umask`).";
+          };
+
+          supervisor = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            example = "supervise-daemon";
+            description = "Supervisor to use for the service (`supervisor`).";
+          };
+
+          startStopDaemonArgs = mkOption {
+            type = types.listOf types.str;
+            default = [ ];
+            description = "Extra arguments passed to start-stop-daemon (`start_stop_daemon_args`).";
+          };
+
+          outputLog = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            description = "Path to redirect standard output to (`output_log`).";
+          };
+
+          errorLog = mkOption {
+            type = types.nullOr types.str;
+            default = null;
+            description = "Path to redirect standard error to (`error_log`).";
+          };
+
+          requiredFiles = mkOption {
+            type = dependencyType;
+            default = [ ];
+            description = "Files that must exist for the service to start (`required_files`).";
+          };
+
+          requiredDirs = mkOption {
+            type = dependencyType;
+            default = [ ];
+            description = "Directories that must exist for the service to start (`required_dirs`).";
+          };
+
+          runlevels = mkOption {
+            type = types.listOf types.str;
+            default = [ "default" ];
+            description = "OpenRC runlevels this service should be added to.";
+          };
+
+          depend = mkOption {
+            description = ''
+              OpenRC service dependencies, rendered into a `depend()` function.
+
+              Each entry is an OpenRC service name or dependency atom as accepted by
+              the corresponding `need`, `want`, `after`, `before`, `use`, `provide`,
+              `keyword`, or `config` directive.
+            '';
+            default = { };
+            type = types.submodule {
+              options = {
+                need = mkOption {
+                  type = dependencyType;
+                  default = [ ];
+                  description = "Hard dependencies (`need`).";
+                };
+                want = mkOption {
+                  type = dependencyType;
+                  default = [ ];
+                  description = "Soft dependencies (`want`).";
+                };
+                after = mkOption {
+                  type = dependencyType;
+                  default = [ ];
+                  description = "Order-only dependencies (`after`).";
+                };
+                before = mkOption {
+                  type = dependencyType;
+                  default = [ ];
+                  description = "Services that should start after this one (`before`).";
+                };
+                use = mkOption {
+                  type = dependencyType;
+                  default = [ ];
+                  description = "Dependencies that are used when started (`use`).";
+                };
+                provide = mkOption {
+                  type = dependencyType;
+                  default = [ ];
+                  description = "Virtual dependency names provided by this service (`provide`).";
+                };
+                keyword = mkOption {
+                  type = dependencyType;
+                  default = [ ];
+                  description = "OpenRC keywords (`keyword`), e.g. `-shutdown`.";
+                };
+                config = mkOption {
+                  type = dependencyType;
+                  default = [ ];
+                  description = "Configuration files tracked for restarts (`config`).";
+                };
+              };
+            };
+          };
+
+          extraCommands = mkOption {
+            type = types.lines;
+            default = "";
+            description = "Extra shell commands to include in the init script.";
+          };
+        };
+      };
+      default = { };
+    };
+
+    # Also import openrc logic into sub-services
+    # extends the portable `services` option
+    services = mkOption {
+      type = types.attrsOf (
+        types.submoduleWith {
+          class = "service";
+          modules = [
+            ./service.nix
+          ];
+        }
+      );
+      # Rendered by the portable docs instead.
+      visible = false;
+    };
+  };
+}
diff --git a/nixos/modules/system/service/openrc/system.nix b/nixos/modules/system/service/openrc/system.nix
new file mode 100644
index 000000000000..970da3a3a0fa
--- /dev/null
+++ b/nixos/modules/system/service/openrc/system.nix
@@ -0,0 +1,243 @@
+{
+  lib,
+  config,
+  options,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    concatMapAttrs
+    mkIf
+    mkOption
+    types
+    concatLists
+    mapAttrsToList
+    escapeShellArg
+    escapeShellArgs
+    optionalString
+    concatStringsSep
+    filterAttrs
+    ;
+
+  portable-lib = lib.services;
+
+  dash =
+    before: after:
+    if after == "" then
+      before
+    else if before == "" then
+      after
+    else
+      "${before}-${after}";
+
+  makeNixosEtcFiles =
+    prefix: service:
+    let
+      serviceConfigData = lib.mapAttrs' (name: cfg: {
+        name =
+          assert lib.hasPrefix "/etc/system-services" cfg.path;
+          lib.removePrefix "/etc/" cfg.path;
+        value = {
+          inherit (cfg) enable source;
+        };
+      }) (service.configData or { });
+
+      subServiceConfigData = concatMapAttrs (
+        subServiceName: subService: makeNixosEtcFiles (dash prefix subServiceName) subService
+      ) service.services;
+    in
+    serviceConfigData // subServiceConfigData;
+
+  renderLine = name: value: "${name}=${escapeShellArg value}";
+
+  renderListLine =
+    name: values: optionalString (values != [ ]) "${name}=${escapeShellArg (escapeShellArgs values)}";
+
+  renderDepend =
+    depend:
+    let
+      directives = filterAttrs (_: v: v != [ ]) {
+        inherit (depend)
+          need
+          want
+          after
+          before
+          use
+          provide
+          keyword
+          config
+          ;
+      };
+    in
+    optionalString (directives != { }) ''
+      depend() {
+      ${concatStringsSep "\n" (
+        mapAttrsToList (kind: values: "  ${kind} ${escapeShellArgs values}") directives
+      )}
+      }
+    '';
+
+  makeScripts =
+    prefix: service:
+    let
+      name = prefix;
+      svc = service.openrc.service;
+      command = service.openrc.mainCommand;
+      commandArgs = service.openrc.mainCommandArgs;
+      pidfile = if svc.pidfile == "/run/\${RC_SVCNAME}.pid" then "/run/${name}.pid" else svc.pidfile;
+      reloadCommand =
+        if service.process.reloadSignal != null then
+          if pidfile == null then
+            null
+          else
+            "${pkgs.coreutils}/bin/kill -s ${service.process.reloadSignal} \"$(${pkgs.coreutils}/bin/cat ${escapeShellArg pidfile})\""
+        else
+          service.process.reloadCommand;
+
+      defaultPath = lib.makeBinPath [
+        pkgs.openrc
+        pkgs.coreutils
+        pkgs.gnugrep
+        pkgs.gnused
+        pkgs.procps
+      ];
+
+      script = pkgs.writeScript "openrc-${name}" ''
+        #!${pkgs.openrc}/bin/openrc-run
+        export PATH=${defaultPath}''${PATH:+:$PATH}
+        ${optionalString (svc.description != "") (renderLine "description" svc.description)}
+
+        command=${escapeShellArg command}
+        ${optionalString (
+          commandArgs != [ ]
+        ) "command_args=${escapeShellArg (escapeShellArgs commandArgs)}"}
+        ${optionalString svc.commandBackground "command_background=true"}
+        ${optionalString (pidfile != null) (renderLine "pidfile" pidfile)}
+        ${optionalString (svc.commandUser != null) (renderLine "command_user" svc.commandUser)}
+        ${optionalString (svc.directory != null) (renderLine "directory" svc.directory)}
+        ${optionalString (svc.umask != null) (renderLine "umask" svc.umask)}
+        ${optionalString (svc.supervisor != null) (renderLine "supervisor" svc.supervisor)}
+        ${renderListLine "start_stop_daemon_args" svc.startStopDaemonArgs}
+        ${optionalString (svc.outputLog != null) (renderLine "output_log" svc.outputLog)}
+        ${optionalString (svc.errorLog != null) (renderLine "error_log" svc.errorLog)}
+        ${renderListLine "required_files" svc.requiredFiles}
+        ${renderListLine "required_dirs" svc.requiredDirs}
+
+        ${renderDepend svc.depend}
+
+        ${optionalString (reloadCommand != null) ''
+          extra_started_commands="reload"
+
+          reload() {
+            ebegin "Reloading ${name}"
+            ${reloadCommand}
+            eend $?
+          }
+        ''}
+
+        ${svc.extraCommands}
+      '';
+    in
+    {
+      "init.d/${name}".source = script;
+    }
+    // lib.genAttrs (map (runlevel: "runlevels/${runlevel}/${name}") svc.runlevels) (_: {
+      source = script;
+    })
+    // concatMapAttrs (
+      subServiceName: subService: makeScripts (dash prefix subServiceName) subService
+    ) service.services;
+
+  collectNames =
+    prefix: service:
+    [ prefix ]
+    ++ concatLists (
+      mapAttrsToList (
+        subServiceName: subService: collectNames (dash prefix subServiceName) subService
+      ) service.services
+    );
+
+  modularServiceConfiguration = portable-lib.configure {
+    serviceManagerPkgs = pkgs;
+    baseModules = [ ];
+    extraRootModules = [
+      ./service.nix
+      ./config-data-path.nix
+    ];
+  };
+in
+{
+  _class = "nixos";
+
+  options = {
+    system.modularServices.openrc.enable = lib.mkEnableOption "the OpenRC backend for modular services (`system.services`)";
+
+    system.services = mkOption {
+      type = types.attrsOf modularServiceConfiguration.serviceSubmodule;
+    };
+  };
+
+  config = mkIf config.system.modularServices.openrc.enable {
+    assertions = concatLists (
+      mapAttrsToList (
+        name: cfg: portable-lib.getAssertions (options.system.services.loc ++ [ name ]) cfg
+      ) config.system.services
+    );
+
+    warnings = concatLists (
+      mapAttrsToList (
+        name: cfg: portable-lib.getWarnings (options.system.services.loc ++ [ name ]) cfg
+      ) config.system.services
+    );
+
+    environment.systemPackages = [ pkgs.openrc ];
+
+    environment.etc =
+      concatMapAttrs (
+        serviceName: topLevelService: makeNixosEtcFiles serviceName topLevelService
+      ) config.system.services
+      // concatMapAttrs (
+        serviceName: topLevelService: makeScripts serviceName topLevelService
+      ) config.system.services;
+
+    # Timing trigger only: start OpenRC-managed modular services after basic
+    # system initialization. No ExecStop, so systemd shutdown does not tear
+    # them down through this unit.
+    systemd.services.openrc-modular-services = {
+      description = "Start OpenRC-managed modular services";
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "basic.target"
+        "local-fs.target"
+        "network.target"
+      ];
+      wants = [ "network.target" ];
+      path = with pkgs; [
+        coreutils
+        gnugrep
+        gnused
+        procps
+        openrc
+      ];
+      serviceConfig = {
+        Type = "oneshot";
+        RemainAfterExit = true;
+        WorkingDirectory = "/";
+        ExecStart =
+          let
+            allServiceNames = concatLists (mapAttrsToList collectNames config.system.services);
+            startCmds = lib.concatMapStringsSep "\n" (n: ''
+              ${pkgs.openrc}/bin/rc-service ${escapeShellArg n} start || true
+            '') allServiceNames;
+          in
+          pkgs.writeShellScript "openrc-modular-start" ''
+            mkdir -p /run/openrc
+            echo default > /run/openrc/softlevel
+            ${startCmds}
+          '';
+      };
+    };
+  };
+}
