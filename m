From: "im-secret-star" <im-secret-star@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] lib/services: add lifecycle and dependency options to the portable API
Date: Wed, 16 Sep 2026 20:23:39 +0000
Message-ID: <564014.patch.e96655b55c80@nixpkgs.nixlore.dev>
In-Reply-To: <564014@nixpkgs.nixlore.dev>
References: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014/commits/e96655b55c80dda26d554705fedb96d9309167e9
X-GitHub-Login: im-secret-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/services/service.nix                      | 207 ++++++++++++++++++
 lib/services/test.nix                         |  97 ++++++++
 nixos/modules/system/service/README.md        |  35 +++
 .../system/service/systemd/eval-check.nix     |  83 +++++++
 .../system/service/systemd/service.nix        |  41 +++-
 .../modules/system/service/systemd/system.nix |  45 ++--
 6 files changed, 492 insertions(+), 16 deletions(-)
 create mode 100644 nixos/modules/system/service/systemd/eval-check.nix

diff --git a/lib/services/service.nix b/lib/services/service.nix
index b344075e4c33..35205eff69e1 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -64,6 +64,149 @@ in
       default = { };
       visible = "shallow";
     };
+
+    enable = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to enable this service.
+        When disabled, the service manager generates no configuration for the
+        service at all. This is a Nix-level switch, not a "present but stopped"
+        state: a disabled service does not show up in the generated
+        configuration of any service manager.
+      '';
+    };
+
+    dependencies = mkOption {
+      type = types.submodule {
+        options = {
+          after = mkOption {
+            type = types.listOf types.str;
+            default = [ ];
+            example = [ "database" ];
+            description = ''
+              Services that must have finished starting before this service starts.
+              The names refer to sibling services at the same level of the
+              service tree. Each service manager maps them to its own
+              dependency and ordering mechanism.
+            '';
+          };
+
+          before = mkOption {
+            type = types.listOf types.str;
+            default = [ ];
+            example = [ "web-server" ];
+            description = ''
+              Services that must start after this service has finished starting.
+              The names refer to sibling services at the same level of the
+              service tree.
+            '';
+          };
+
+          requires = mkOption {
+            type = types.listOf types.str;
+            default = [ ];
+            example = [ "filesystems" ];
+            description = ''
+              Services that must be running for this service to run. If a
+              required service fails, this service is stopped as well.
+              The names refer to sibling services at the same level of the
+              service tree.
+            '';
+          };
+
+          wants = mkOption {
+            type = types.listOf types.str;
+            default = [ ];
+            example = [ "logging" ];
+            description = ''
+              Services that are started together with this service, but whose
+              failure does not affect this service.
+              The names refer to sibling services at the same level of the
+              service tree.
+            '';
+          };
+        };
+      };
+      default = { };
+      description = ''
+        Dependency and ordering relations to sibling services.
+        This is the init-system-independent way to express which services a
+        service needs, so that service managers that build a dependency graph
+        (e.g. dinit or runit) can start dependencies before the service itself.
+      '';
+    };
+
+    runtime = mkOption {
+      type = types.submodule {
+        options = {
+          user = mkOption {
+            type = types.str;
+            default = "root";
+            description = "User to run the service process as.";
+          };
+
+          group = mkOption {
+            type = types.str;
+            default = config.runtime.user;
+            description = "Group to run the service process as. Defaults to the runtime user.";
+          };
+
+          workingDirectory = mkOption {
+            type = types.nullOr pathOrStr;
+            default = null;
+            description = ''
+              Working directory for the service process. When null, the
+              service manager's default (usually `/`) is used.
+            '';
+          };
+        };
+      };
+      default = { };
+      description = "Runtime context (user, group, working directory) of the service process.";
+    };
+
+    environment = mkOption {
+      type = types.attrsOf types.str;
+      default = { };
+      example = { FOO = "bar"; };
+      description = ''
+        Environment variables set for the service process.
+        Each service manager maps these to its own mechanism (e.g. systemd
+        `Environment=`, an exported variable in a run script).
+      '';
+    };
+
+    restart = mkOption {
+      type = types.submodule {
+        options = {
+          policy = mkOption {
+            type = types.enum [
+              "always"
+              "on-failure"
+              "never"
+            ];
+            default = "always";
+            description = ''
+              When to (re)start the service process.
+
+              - `always`: restart whenever the process exits, regardless of exit status.
+              - `on-failure`: restart only when the process exits unsuccessfully.
+              - `never`: do not restart the process.
+            '';
+          };
+
+          delay = mkOption {
+            type = types.ints.unsigned;
+            default = 5;
+            description = "Delay in seconds between restart attempts.";
+          };
+        };
+      };
+      default = { };
+      description = "Restart policy for the service process.";
+    };
+
     process = {
       argv = mkOption {
         type = types.listOf pathOrStr;
@@ -188,6 +331,58 @@ in
           Command used for reloading in the underlying service manager to reload.
         '';
       };
+
+      type = mkOption {
+        type = types.enum [
+          "simple"
+          "oneshot"
+          "forking"
+          "notify"
+        ];
+        default = "simple";
+        description = ''
+          Lifecycle type of the service process.
+
+          - `simple`: a long-running foreground process. The service is
+            considered started as soon as the process is spawned.
+          - `oneshot`: a process that runs to completion. The service is
+            considered started when the process has exited successfully.
+          - `forking`: the process forks and the parent exits. The service
+            manager must track the daemonized child.
+          - `notify`: the process signals readiness itself, via a service
+            manager notification protocol (see `notificationProtocol`).
+        '';
+      };
+
+      stopSignal = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = "HUP";
+        description = ''
+          Signal used to stop the service process. When null, the service
+          manager's default stop signal is used.
+        '';
+      };
+
+      startTimeout = mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+        example = 30;
+        description = ''
+          Maximum time in seconds the service is allowed to take to start.
+          When null, the service manager's default is used.
+        '';
+      };
+
+      stopTimeout = mkOption {
+        type = types.nullOr types.ints.unsigned;
+        default = null;
+        example = 30;
+        description = ''
+          Maximum time in seconds the service is allowed to take to stop.
+          When null, the service manager's default is used.
+        '';
+      };
     };
 
     notificationProtocol = mkOption {
@@ -216,6 +411,18 @@ in
           );
         message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
       }
+      {
+        assertion =
+          !(
+            config.process.type == "notify"
+            && !config.notificationProtocol.systemd
+            && !config.notificationProtocol.s6
+          );
+        message = ''
+          process.type = "notify" requires a notification protocol.
+          Enable notificationProtocol.systemd or notificationProtocol.s6.
+        '';
+      }
     ];
 
     process.reloadCommand = lib.mkIf (config.process.reloadSignal != null) (
diff --git a/lib/services/test.nix b/lib/services/test.nix
index 624e34ff855e..b12a0fd7fe20 100644
--- a/lib/services/test.nix
+++ b/lib/services/test.nix
@@ -124,6 +124,36 @@ let
           ];
         };
       };
+
+      # All init-system-independent lifecycle, dependency and runtime options.
+      fullFeatured = {
+        enable = true;
+        dependencies = {
+          after = [ "dep-a" ];
+          before = [ "dep-b" ];
+          requires = [ "dep-c" ];
+          wants = [ "dep-d" ];
+        };
+        runtime = {
+          user = "nobody";
+          group = "nogroup";
+          workingDirectory = "/tmp";
+        };
+        environment = {
+          FOO = "bar";
+        };
+        process = {
+          argv = [ "/bin/daemon" ];
+          type = "oneshot";
+          stopSignal = "SIGUSR1";
+          startTimeout = 10;
+          stopTimeout = 20;
+        };
+        restart = {
+          policy = "on-failure";
+          delay = 2;
+        };
+      };
       # `argv` and `flags` share one `lib.mkOrder` space.
       flagsOrdering = {
         process = {
@@ -300,6 +330,16 @@ let
             assertions = [ ];
             warnings = [ ];
           };
+          fullFeatured = {
+            process = {
+              argv = [ "/bin/daemon" ];
+              reloadCommand = null;
+              reloadSignal = null;
+            };
+            services = { };
+            assertions = [ ];
+            warnings = [ ];
+          };
         };
       };
 
@@ -328,6 +368,63 @@ let
         }
       ];
 
+    # The init-system-independent lifecycle, dependency, runtime and restart
+    # options must evaluate to the values that were configured.
+    assert
+      let
+        s = exampleEval.config.services.fullFeatured;
+      in
+      s.enable == true
+      && s.dependencies == {
+        after = [ "dep-a" ];
+        before = [ "dep-b" ];
+        requires = [ "dep-c" ];
+        wants = [ "dep-d" ];
+      }
+      && s.runtime == {
+        user = "nobody";
+        group = "nogroup";
+        workingDirectory = "/tmp";
+      }
+      && s.environment == {
+        FOO = "bar";
+      }
+      && s.process.type == "oneshot"
+      && s.process.stopSignal == "SIGUSR1"
+      && s.process.startTimeout == 10
+      && s.process.stopTimeout == 20
+      && s.restart == {
+        policy = "on-failure";
+        delay = 2;
+      };
+
+    # Unset options fall back to the documented defaults.
+    assert
+      let
+        s = exampleEval.config.services.service1;
+      in
+      s.enable == true
+      && s.dependencies == {
+        after = [ ];
+        before = [ ];
+        requires = [ ];
+        wants = [ ];
+      }
+      && s.runtime == {
+        user = "root";
+        group = "root";
+        workingDirectory = null;
+      }
+      && s.environment == { }
+      && s.process.type == "simple"
+      && s.process.stopSignal == null
+      && s.process.startTimeout == null
+      && s.process.stopTimeout == null
+      && s.restart == {
+        policy = "always";
+        delay = 5;
+      };
+
     "ok";
 
 in
diff --git a/nixos/modules/system/service/README.md b/nixos/modules/system/service/README.md
index d2124cbb1ec6..b7999d08bd4d 100644
--- a/nixos/modules/system/service/README.md
+++ b/nixos/modules/system/service/README.md
@@ -54,6 +54,41 @@ Many services implement automatic reloading or reloading on e.g. `SIGUSR1`, but
 - **Simple attribute structure**: Unlike `environment.etc`, `configData` uses a simpler structure with just `enable`, `name`, `text`, `source`, and `path` attributes. Complex ownership options were omitted for simplicity and portability.
   Per-service user creation is still TBD.
 
+## Abstract lifecycle, dependency, runtime and restart options
+
+Service management backends other than systemd (dinit, runit, s6, FreeBSD rc.d)
+need more than `process.argv` and `configData` to translate a service. The
+portable base therefore gained a minimal, init-system-independent option set:
+
+- **`enable`**: A Nix-level switch. When `false`, the service manager generates
+  nothing for the service, including its sub-services. This resolves the
+  earlier ambiguity about `enable` by fixing its meaning: it is not "present
+  but stopped" (that is a backend concern, e.g. a systemd unit without
+  `wantedBy`), it is "not generated at all".
+- **`dependencies`** (`after`, `before`, `requires`, `wants`): Express the
+  dependency graph between sibling services. Values are names of services at
+  the same nesting level; each backend resolves them to its own mechanism
+  (systemd `After=`/`Before=`/`Requires=`/`Wants=`, dinit `depends-on`, a runit
+  dependency graph, rc.d `REQUIRE`). This is what enables step 3 of the
+  project plan (constructing configurations for alternative init systems with
+  proper start ordering).
+- **`runtime`** (`user`, `group`, `workingDirectory`): Runtime context of the
+  process. `group` defaults to the configured `user`.
+- **`environment`**: Environment variables for the process.
+- **`process.type`** (`simple`, `oneshot`, `forking`, `notify`): Lifecycle
+  shape of the process. systemd maps `notify` to `Type=notify` only when the
+  service opts into a notification protocol; `oneshot` additionally implies
+  `RemainAfterExit`.
+- **`process.stopSignal`**, **`process.startTimeout`**, **`process.stopTimeout`**:
+  Process lifecycle tuning. `null` means "use the backend default".
+- **`restart`** (`policy`, `delay`): Restart behavior shared by the backends.
+
+The systemd implementation (`modules/system/service/systemd/`) translates all
+of these into unit configuration; dependency resolution against the absolute
+unit names happens there (`system.nix`, `unitOrder`), because only the
+translation layer knows the name of the surrounding service tree level.
+Backends for other init systems consume the same abstract options.
+
 ## No `pkgs` module argument
 
 The modular service infrastructure avoids exposing `pkgs` as a module argument to service modules. Instead, derivations and builder functions are provided through lexical closure, making dependency relationships explicit and avoiding uncertainty about where dependencies come from.
diff --git a/nixos/modules/system/service/systemd/eval-check.nix b/nixos/modules/system/service/systemd/eval-check.nix
new file mode 100644
index 000000000000..be27fb801122
--- /dev/null
+++ b/nixos/modules/system/service/systemd/eval-check.nix
@@ -0,0 +1,83 @@
+# Fast evaluation test for the modular service systemd integration.
+# Forces the generated systemd unit texts through the full NixOS module set
+# and asserts the abstract service options are translated correctly.
+#
+# Run (from the nixpkgs checkout):
+#   nix-instantiate --eval --strict --impure --argstr rootDir "$PWD" \
+#     nixos/modules/system/service/systemd/eval-check.nix
+{ rootDir }:
+
+let
+  root = rootDir;
+  machine = (import (root + "/nixos/lib/eval-config.nix") {
+    system = "x86_64-linux";
+    modules = [
+      {
+        system.services.web = {
+          process.argv = [ "/bin/web" ];
+          dependencies.after = [ "db" ];
+          runtime = {
+            user = "nobody";
+            workingDirectory = "/var/lib/web";
+          };
+          environment.FOO = "bar";
+          process.type = "oneshot";
+          restart = {
+            policy = "on-failure";
+            delay = 3;
+          };
+        };
+        system.services.web.services.api = {
+          process.argv = [ "/bin/api" ];
+          dependencies.after = [ "log" ];
+        };
+        system.services.web.services.log = {
+          process.argv = [ "/bin/log" ];
+        };
+        system.services.db = {
+          process.argv = [ "/bin/db" ];
+        };
+        system.services.disabled = {
+          enable = false;
+          process.argv = [ "/bin/nope" ];
+          services.sub = {
+            process.argv = [ "/bin/nope-sub" ];
+          };
+        };
+
+        # irrelevant stuff
+        system.stateVersion = "25.05";
+        fileSystems."/" = {
+          device = "/test/dummy";
+          fsType = "auto";
+        };
+        boot.loader.grub.enable = false;
+      }
+    ];
+  }).config;
+in
+assert machine.systemd.units ? "web.service";
+assert machine.systemd.units ? "db.service";
+# abstract dependencies -> unit ordering, resolved against the parent level
+assert builtins.match ".*After=db.service.*" machine.systemd.units."web.service".text != null;
+# nested sibling dependency resolves to the absolute unit name
+assert builtins.match ".*After=web-log.service.*" machine.systemd.units."web-api.service".text != null;
+# runtime context
+assert builtins.match ".*User=nobody.*" machine.systemd.units."web.service".text != null;
+assert builtins.match ".*Group=nobody.*" machine.systemd.units."web.service".text != null;
+assert builtins.match ".*WorkingDirectory=/var/lib/web.*" machine.systemd.units."web.service".text != null;
+# environment
+assert builtins.match ".*Environment=FOO=bar.*" machine.systemd.units."web.service".text != null;
+# lifecycle
+assert builtins.match ".*Type=oneshot.*" machine.systemd.units."web.service".text != null;
+assert builtins.match ".*RemainAfterExit=true.*" machine.systemd.units."web.service".text != null;
+# restart policy
+assert builtins.match ".*Restart=on-failure.*" machine.systemd.units."web.service".text != null;
+assert builtins.match ".*RestartSec=3.*" machine.systemd.units."web.service".text != null;
+# defaults for unset options
+assert builtins.match ".*Type=simple.*" machine.systemd.units."db.service".text != null;
+assert builtins.match ".*Restart=always.*" machine.systemd.units."db.service".text != null;
+# disabled services generate no units, including their sub-services
+assert !(machine.systemd.units ? "disabled.service");
+assert !(machine.systemd.units ? "disabled-sub.service");
+"ok"
\ No newline at end of file
diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
index 76814d419931..e96b3aa20526 100644
--- a/nixos/modules/system/service/systemd/service.nix
+++ b/nixos/modules/system/service/systemd/service.nix
@@ -211,12 +211,47 @@ in
       wantedBy = lib.mkDefault [ "multi-user.target" ];
       serviceConfig = {
         ExecReload = lib.mkIf (config.systemd.mainExecReload != null) config.systemd.mainExecReload;
-        Type = lib.mkDefault (if config.notificationProtocol.systemd then "notify" else "simple");
-        Restart = lib.mkDefault "always";
-        RestartSec = lib.mkDefault "5";
+
+        # "simple" is special-cased: it auto-upgrades to "notify" when the
+        # service opts into the systemd notification protocol. Explicit
+        # lifecycle types are passed through verbatim.
+        Type =
+          lib.mkDefault (
+            if config.process.type == "simple" && config.notificationProtocol.systemd then
+              "notify"
+            else
+              config.process.type
+          );
+
+        Restart = lib.mkDefault (if config.restart.policy == "never" then "no" else config.restart.policy);
+        RestartSec = lib.mkDefault (toString config.restart.delay);
         ExecStart = [
           config.systemd.mainExecStart
         ];
+
+        # Runtime context
+        User = lib.mkDefault config.runtime.user;
+        Group = lib.mkDefault config.runtime.group;
+        WorkingDirectory = lib.mkIf (config.runtime.workingDirectory != null) (
+          lib.mkDefault config.runtime.workingDirectory
+        );
+        Environment = lib.mkDefault (
+          lib.mapAttrsToList (name: value: "${name}=${value}") config.environment
+        );
+
+        # Process lifecycle
+        KillSignal = lib.mkIf (config.process.stopSignal != null) (
+          lib.mkDefault config.process.stopSignal
+        );
+        TimeoutStartSec = lib.mkIf (config.process.startTimeout != null) (
+          lib.mkDefault (toString config.process.startTimeout)
+        );
+        TimeoutStopSec = lib.mkIf (config.process.stopTimeout != null) (
+          lib.mkDefault (toString config.process.stopTimeout)
+        );
+        RemainAfterExit = lib.mkIf (config.process.type == "oneshot") (
+          lib.mkDefault true
+        );
       };
     };
   };
diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
index b0b49b98e500..cf5ead07d827 100644
--- a/nixos/modules/system/service/systemd/system.nix
+++ b/nixos/modules/system/service/systemd/system.nix
@@ -28,6 +28,7 @@ let
 
   makeNixosEtcFiles =
     prefix: service:
+    if !service.enable then { } else
     let
       # Convert configData entries to environment.etc entries
       serviceConfigData = lib.mapAttrs' (name: cfg: {
@@ -47,18 +48,36 @@ let
     in
     serviceConfigData // subServiceConfigData;
 
+  # Maps the abstract dependency graph to absolute systemd unit names.
+  # Dependency names in `service.dependencies.*` refer to sibling services at
+  # the same nesting level. `parentPrefix` is the absolute name of the level
+  # above the current service ("" for top-level services), so a sibling `foo`
+  # becomes `dash parentPrefix foo`.
+  unitOrder =
+    parentPrefix: service:
+    {
+      unitConfig = {
+        After = lib.mkDefault (map (name: "${dash parentPrefix name}.service") service.dependencies.after);
+        Before = lib.mkDefault (map (name: "${dash parentPrefix name}.service") service.dependencies.before);
+        Requires = lib.mkDefault (map (name: "${dash parentPrefix name}.service") service.dependencies.requires);
+        Wants = lib.mkDefault (map (name: "${dash parentPrefix name}.service") service.dependencies.wants);
+      };
+    };
+
   makeUnits =
-    unitType: prefix: service:
-    concatMapAttrs (unitName: unitModule: {
-      "${dash prefix unitName}" =
-        { ... }:
-        {
-          imports = [ unitModule ];
-        };
-    }) service.systemd.${unitType}
-    // concatMapAttrs (
-      subServiceName: subService: makeUnits unitType (dash prefix subServiceName) subService
-    ) service.services;
+    unitType: prefix: parentPrefix: service:
+    if !service.enable then { } else
+      concatMapAttrs (unitName: unitModule: {
+        "${dash prefix unitName}" =
+          { ... }:
+          {
+            imports = [ unitModule ];
+          }
+          // lib.optionalAttrs (unitName == "") (unitOrder parentPrefix service);
+      }) service.systemd.${unitType}
+      // concatMapAttrs (
+        subServiceName: subService: makeUnits unitType (dash prefix subServiceName) prefix subService
+      ) service.services;
 
   modularServiceConfiguration = portable-lib.configure {
     serviceManagerPkgs = pkgs;
@@ -102,11 +121,11 @@ in
     );
 
     systemd.services = concatMapAttrs (
-      serviceName: topLevelService: makeUnits "services" serviceName topLevelService
+      serviceName: topLevelService: makeUnits "services" serviceName "" topLevelService
     ) config.system.services;
 
     systemd.sockets = concatMapAttrs (
-      serviceName: topLevelService: makeUnits "sockets" serviceName topLevelService
+      serviceName: topLevelService: makeUnits "sockets" serviceName "" topLevelService
     ) config.system.services;
 
     environment.etc = concatMapAttrs (
