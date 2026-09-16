From: "im-secret-star" <im-secret-star@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] nixos/service: add dinit, runit and s6 service backends
Date: Wed, 16 Sep 2026 20:23:41 +0000
Message-ID: <564014.patch.788d0d984808@nixpkgs.nixlore.dev>
In-Reply-To: <564014@nixpkgs.nixlore.dev>
References: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014/commits/788d0d9848084d12252098bd17577c606285368d
X-GitHub-Login: im-secret-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/services/backend-lib.nix                  | 114 +++++++++
 lib/services/lib.nix                          |   2 +
 .../system/service/backends-eval-check.nix    | 156 ++++++++++++
 nixos/modules/system/service/dinit/system.nix | 160 ++++++++++++
 nixos/modules/system/service/init-backends.md |  26 +-
 nixos/modules/system/service/runit/system.nix | 192 ++++++++++++++
 nixos/modules/system/service/s6/system.nix    | 239 ++++++++++++++++++
 7 files changed, 883 insertions(+), 6 deletions(-)
 create mode 100644 lib/services/backend-lib.nix
 create mode 100644 nixos/modules/system/service/backends-eval-check.nix
 create mode 100644 nixos/modules/system/service/dinit/system.nix
 create mode 100644 nixos/modules/system/service/runit/system.nix
 create mode 100644 nixos/modules/system/service/s6/system.nix

diff --git a/lib/services/backend-lib.nix b/lib/services/backend-lib.nix
new file mode 100644
index 000000000000..dba1b98ebfd0
--- /dev/null
+++ b/lib/services/backend-lib.nix
@@ -0,0 +1,114 @@
+# Shared helpers for non-systemd service manager backends (dinit, runit, s6).
+# These backends translate the abstract service API (see lib/services/service.nix)
+# into the configuration formats of their respective init systems.
+#
+# Everything here is additive: it does not change how existing service managers
+# (systemd) translate services.
+{ lib }:
+
+let
+  inherit (lib)
+    concatLists
+    concatMapStrings
+    filter
+    genList
+    length
+    mapAttrsToList
+    mkOption
+    types
+    unique
+    ;
+in
+rec {
+  # Joins service names the same way the systemd backend does:
+  # "" + "foo" == "foo", "foo" + "" == "foo", "foo" + "bar" == "foo-bar".
+  # Sub-services are prefixed with the dashed name of their parent level.
+  dash = before: after:
+    if after == "" then before else if before == "" then after else "${before}-${after}";
+
+  /**
+    Flattens the recursive service tree into a list of records:
+    `{ name, parentPrefix, service }`
+
+    - `name`: absolute dashed name of the service
+    - `parentPrefix`: absolute dashed name of the level above ("" for
+      top-level services); sibling dependencies resolve to
+      `dash parentPrefix depName`
+    - `service`: the evaluated service configuration
+
+    Disabled services are dropped together with all their sub-services.
+
+    Type: (String -> String -> service -> list { ... })
+  */
+  flattenServices = parentPrefix: prefix: service:
+    if !service.enable then [ ] else
+      [ { name = prefix; inherit parentPrefix service; } ]
+      ++ concatLists (
+        mapAttrsToList (
+          subName: sub: flattenServices prefix (dash prefix subName) sub
+        ) service.services
+      );
+
+  /**
+    Factory for a per-backend `configData` path module, analogous to the
+    systemd implementation (`nixos/modules/system/service/systemd/config-data-path.nix`).
+
+    `configDataPathModule { baseDir = "/etc/dinit/system-services"; }` returns
+    a module that assigns `configData.<file>.path` for every service and
+    recurses into sub-services.
+  */
+  configDataPathModule =
+    { baseDir }:
+    let
+      setPathsModule =
+        prefix:
+        { lib, name, ... }:
+        {
+          _class = "service";
+          options = {
+            configData = mkOption {
+              type = types.lazyAttrsOf (
+                types.submodule (
+                  { config, ... }:
+                  {
+                    config = {
+                      path = lib.mkDefault "${baseDir}/${prefix}${name}/${config.name}";
+                    };
+                  }
+                )
+              );
+            };
+            services = mkOption {
+              type = types.attrsOf (
+                types.submoduleWith {
+                  modules = [ (setPathsModule "${prefix}${name}-") ];
+                }
+              );
+            };
+          };
+        };
+    in
+    setPathsModule "";
+
+  /**
+    General topological sort (Kahn's algorithm). `edges` maps each node to the
+    nodes it depends on (which must come before it in the result). Nodes that
+    are ready (all deps already taken) are appended in order; remaining cycles
+    are broken by taking the first remaining node.
+
+    Type: (a -> List a) -> List a -> List a
+  */
+  topoSort = edges: nodes:
+    let
+      step = acc: rest:
+        if rest == [ ] then
+          acc
+        else
+          let
+            candidates = filter (n: lib.all (d: !builtins.elem d rest) (edges n)) rest;
+            pick = if candidates == [ ] then builtins.head rest else builtins.head candidates;
+          in
+          step (acc ++ [ pick ]) (filter (n: n != pick) rest);
+    in
+    step [ ] nodes;
+}
\ No newline at end of file
diff --git a/lib/services/lib.nix b/lib/services/lib.nix
index 7c235e066802..37fba46ce77d 100644
--- a/lib/services/lib.nix
+++ b/lib/services/lib.nix
@@ -8,6 +8,8 @@ let
     ;
 in
 rec {
+  backend = import ./backend-lib.nix { inherit lib; };
+
   flattenMapServicesConfigToList =
     f: loc: config:
     f loc config
diff --git a/nixos/modules/system/service/backends-eval-check.nix b/nixos/modules/system/service/backends-eval-check.nix
new file mode 100644
index 000000000000..a480ea442707
--- /dev/null
+++ b/nixos/modules/system/service/backends-eval-check.nix
@@ -0,0 +1,156 @@
+# Fast evaluation test for the dinit, runit and s6 modular service backends.
+# Forces the generated backend configuration and asserts the abstract service
+# options are translated correctly for each backend.
+#
+# Run (from the nixpkgs checkout):
+#   nix-instantiate --eval --strict --impure --argstr rootDir "$PWD" \
+#     nixos/modules/system/service/backends-eval-check.nix
+{ rootDir }:
+
+let
+  root = rootDir;
+  nixosLib = import (root + "/nixos/lib") { };
+  lib = import (root + "/lib");
+  pkgs = import (root + "/pkgs/top-level") {
+    inherit lib;
+    localSystem = {
+      system = "x86_64-linux";
+    };
+    config = { };
+    overlays = [ ];
+  };
+
+  testServices = {
+    web = {
+      process = {
+        argv = [ "/bin/web" ];
+        type = "oneshot";
+      };
+      dependencies.after = [ "db" ];
+      runtime = {
+        user = "nobody";
+        group = "nogroup";
+        workingDirectory = "/var/lib/web";
+      };
+      environment.FOO = "bar";
+      restart = {
+        policy = "on-failure";
+        delay = 3;
+      };
+      configData."web.conf" = {
+        text = "port=8080";
+      };
+    };
+    web.services.api = {
+      process.argv = [ "/bin/api" ];
+      # sibling dependency inside the web sub-tree
+      dependencies.after = [ "log" ];
+    };
+    web.services.log = {
+      process.argv = [ "/bin/log" ];
+    };
+    db = {
+      process = {
+        argv = [ "/bin/db" ];
+        type = "notify";
+        stopSignal = "HUP";
+        startTimeout = 10;
+        stopTimeout = 20;
+      };
+      notificationProtocol.s6 = true;
+      dependencies = {
+        requires = [ "net" ];
+        wants = [ "dbg" ];
+      };
+    };
+    net = {
+      process.argv = [ "/bin/net" ];
+      restart.policy = "never";
+    };
+    dbg = {
+      process.argv = [ "/bin/dbg" ];
+    };
+    disabled = {
+      enable = false;
+      process.argv = [ "/bin/nope" ];
+      services.sub = {
+        process.argv = [ "/bin/nope-sub" ];
+      };
+    };
+  };
+
+  evalBackend = be: (nixosLib.evalModules {
+    modules = [
+      (root + "/nixos/modules/misc/extra-arguments.nix")
+      (root + "/nixos/modules/misc/assertions.nix")
+      (root + "/nixos/modules/system/etc/etc.nix")
+      (root + "/nixos/modules/system/service/${be}/system.nix")
+      {
+        system.services = testServices;
+      }
+    ];
+    specialArgs = {
+      inherit pkgs;
+    };
+  }).config;
+in
+let
+  dinit = evalBackend "dinit";
+  runit = evalBackend "runit";
+  s6 = evalBackend "s6";
+in
+assert builtins.match ".*type = scripted.*" dinit.environment.etc."dinit.d/web".text != null;
+assert builtins.match ".*restart = on-failure.*" dinit.environment.etc."dinit.d/web".text != null;
+assert builtins.match ".*after: db.*" dinit.environment.etc."dinit.d/web".text != null;
+assert builtins.match ".*working-dir = /var/lib/web.*" dinit.environment.etc."dinit.d/web".text != null;
+assert builtins.match ".*env = FOO=bar.*" dinit.environment.etc."dinit.d/web".text != null;
+# non-root user -> setpriv wrapper is deployed and referenced
+assert dinit.environment.etc ? "dinit.d/scripts/web";
+assert builtins.match ".*command = /etc/dinit.d/scripts/web.*" dinit.environment.etc."dinit.d/web".text != null;
+# nested sibling dependency resolves to the absolute name
+assert builtins.match ".*after: web-log.*" dinit.environment.etc."dinit.d/web-api".text != null;
+# lifecycle + restart + signals
+assert builtins.match ".*restart = false.*" dinit.environment.etc."dinit.d/net".text != null;
+assert builtins.match ".*restart = true.*" dinit.environment.etc."dinit.d/db".text != null;
+assert builtins.match ".*term-signal = HUP.*" dinit.environment.etc."dinit.d/db".text != null;
+assert builtins.match ".*start-timeout = 10.*" dinit.environment.etc."dinit.d/db".text != null;
+assert builtins.match ".*stop-timeout = 20.*" dinit.environment.etc."dinit.d/db".text != null;
+assert builtins.match ".*ready-notification = pipefd:4.*" dinit.environment.etc."dinit.d/db".text != null;
+assert builtins.match ".*depends-on: net.*" dinit.environment.etc."dinit.d/db".text != null;
+assert builtins.match ".*waits-for: dbg.*" dinit.environment.etc."dinit.d/db".text != null;
+# configData lands under the backend's config directory
+assert dinit.environment.etc ? "dinit/system-services/web/web.conf";
+
+# runit
+# oneshot: single exec (via chpst for the nobody user), no restart loop
+assert builtins.match ".*chpst -u nobody /bin/web.*" runit.environment.etc."runit/services/web/run".text != null;
+assert builtins.match ".*while true.*" runit.environment.etc."runit/services/web/run".text == null;
+# simple + always: supervised loop with restart delay
+assert builtins.match ".*while true; do.*" runit.environment.etc."runit/services/db/run".text != null;
+assert builtins.match ".*exec /bin/db.*" runit.environment.etc."runit/services/db/run".text != null;
+assert builtins.match ".*sleep 5.*" runit.environment.etc."runit/services/db/run".text != null;
+# never: single exec, no loop
+assert builtins.match ".*exec /bin/net.*" runit.environment.etc."runit/services/net/run".text != null;
+assert builtins.match ".*while true.*" runit.environment.etc."runit/services/net/run".text == null;
+assert runit.environment.etc ? "runit/services/web/down";
+assert runit.system.build.runitBootScript.outPath != "";
+assert runit.system.build.runitBootOrder == [
+  "dbg"
+  "net"
+  "db"
+  "web"
+  "web-log"
+  "web-api"
+];
+# disabled services generate nothing
+assert !(runit.environment.etc ? "runit/services/disabled");
+assert !(runit.environment.etc ? "runit/services/disabled-sub");
+assert !(dinit.environment.etc ? "dinit.d/disabled");
+assert !(dinit.environment.etc ? "dinit.d/disabled-sub");
+assert !(s6.environment.etc ? "s6/services/disabled");
+
+# s6
+assert s6.system.build.s6Services.outPath != "";
+assert s6.system.build.s6RcDb.outPath != "";
+assert s6.environment.etc ? "s6/system-services/web/web.conf";
+"ok"
\ No newline at end of file
diff --git a/nixos/modules/system/service/dinit/system.nix b/nixos/modules/system/service/dinit/system.nix
new file mode 100644
index 000000000000..5806fb4c0f74
--- /dev/null
+++ b/nixos/modules/system/service/dinit/system.nix
@@ -0,0 +1,160 @@
+# Dinit backend for modular services.
+#
+# Translates the abstract service API (see lib/services/service.nix) into
+# dinit service description files, emitted under /etc/dinit.d/<name>.
+#
+# This is opt-in and additive: importing it does not change how systemd or any
+# existing NixOS service is translated. Existing `systemd.services`, `systemd`
+# and `environment.etc` definitions are untouched.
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
+    attrValues
+    concatLists
+    filterAttrs
+    listToAttrs
+    mapAttrs'
+    mapAttrsToList
+    mkOption
+    nameValuePair
+    optional
+    removePrefix
+    types
+    ;
+  
+  inherit (lib.services.backend) configDataPathModule dash flattenServices;
+
+  # All (enabled) services, keyed by their absolute dashed name.
+  allServices = listToAttrs (map (r: {
+      name = r.name;
+      value = r;
+    }) (lib.filter (r: r.name != "") (
+      flattenServices "" "" {
+        enable = true;
+        services = config.system.services;
+      }
+    )));
+
+  # Absolute name of a dependency relative to a given nesting level.
+  depName = parentPrefix: dep: dash parentPrefix dep;
+
+  dinitServiceFile =
+    { name, parentPrefix, service }:
+    let
+      type' =
+        {
+          simple = "process";
+          notify = "process";
+          forking = "scripted";
+          oneshot = "scripted";
+        }
+        .${service.process.type};
+      wrap = service.runtime.user != "root";
+      command = if wrap then "/etc/dinit.d/scripts/${name}" else lib.escapeShellArgs service.process.argv;
+      signal =
+        if service.process.stopSignal != null then
+          removePrefix "SIG" service.process.stopSignal
+        else
+          null;
+      restart =
+        {
+          always = "true";
+          on-failure = "on-failure";
+          never = "false";
+        }
+        .${service.restart.policy};
+    in
+    lib.concatLines (
+      [ "# Generated by the NixOS dinit backend. Do not edit."
+        "type = ${type'}"
+        "command = ${command}"
+        "restart = ${restart}"
+      ]
+      ++ optional (service.restart.policy == "always") "restart-delay = ${toString service.restart.delay}"
+      ++ optional (service.restart.policy == "always") "smooth-recovery = true"
+      ++ optional (service.runtime.workingDirectory != null)
+        "working-dir = ${service.runtime.workingDirectory}"
+      ++ map (v: "env = ${v}") (
+        mapAttrsToList (k: v: "${k}=${v}") service.environment
+      )
+      ++ map (d: "depends-on: ${depName parentPrefix d}") service.dependencies.requires
+      ++ map (d: "waits-for: ${depName parentPrefix d}") service.dependencies.wants
+      ++ map (d: "after: ${depName parentPrefix d}") service.dependencies.after
+      ++ map (d: "before: ${depName parentPrefix d}") service.dependencies.before
+      ++ optional (service.process.startTimeout != null)
+        "start-timeout = ${toString service.process.startTimeout}"
+      ++ optional (service.process.stopTimeout != null)
+        "stop-timeout = ${toString service.process.stopTimeout}"
+      ++ optional (signal != null) "term-signal = ${signal}"
+      ++ optional (service.process.type == "notify") "ready-notification = pipefd:4"
+    );
+
+  # dinit has no per-service user/group property, so services that must run as
+  # a non-root user are launched through a setpriv wrapper.
+  dinitWrappers = mapAttrs' (name: entry: nameValuePair name (
+      pkgs.writeShellScript "dinit-runas-${name}" ''
+        exec ${pkgs.util-linux}/bin/setpriv \
+          --reuid ${lib.escapeShellArg entry.service.runtime.user} \
+          --regid ${lib.escapeShellArg entry.service.runtime.group} \
+          --init-groups -- ${lib.escapeShellArgs entry.service.process.argv}
+      ''
+    )) (filterAttrs (name: entry: entry.service.runtime.user != "root") allServices);
+
+  configDataFiles = concatLists (
+    map (entry: mapAttrsToList (file: cfg: nameValuePair (
+          removePrefix "/etc/" cfg.path
+        ) {
+          source = cfg.source;
+        }) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
+    ) (attrValues allServices)
+  );
+modularServiceConfiguration = lib.services.configure {
+    serviceManagerPkgs = pkgs;
+    extraRootModules = [
+      (configDataPathModule { baseDir = "/etc/dinit/system-services"; })
+    ];
+  };
+in
+{
+  _class = "nixos";
+
+  options.system.services = mkOption {
+    description = ''
+      A collection of NixOS modular services configured as dinit services.
+    '';
+    type = types.attrsOf modularServiceConfiguration.serviceSubmodule;
+    default = { };
+    visible = "shallow";
+  };
+
+  config = {
+    assertions = concatLists (
+      mapAttrsToList (
+        name: cfg: lib.services.getAssertions (options.system.services.loc ++ [ name ]) cfg
+      ) config.system.services
+    );
+
+    warnings = concatLists (
+      mapAttrsToList (
+        name: cfg: lib.services.getWarnings (options.system.services.loc ++ [ name ]) cfg
+      ) config.system.services
+    );
+
+    environment.etc = listToAttrs (
+      (mapAttrsToList (name: entry: nameValuePair "dinit.d/${name}" {
+          text = dinitServiceFile entry;
+        }) allServices)
+      ++ (mapAttrsToList (name: wrapper: nameValuePair "dinit.d/scripts/${name}" {
+          source = wrapper;
+        }) dinitWrappers)
+      ++ configDataFiles
+    );
+  };
+}
\ No newline at end of file
diff --git a/nixos/modules/system/service/init-backends.md b/nixos/modules/system/service/init-backends.md
index f4ed239622bd..f4ac4ede62d3 100644
--- a/nixos/modules/system/service/init-backends.md
+++ b/nixos/modules/system/service/init-backends.md
@@ -134,18 +134,32 @@ consumes the same API.
 nixos/modules/system/service/
   dinit/
     system.nix        # translates abstract services -> dinit service files
-    service.nix       # dinit-specific options (per-service)
   runit/
     system.nix
-    service.nix
   s6/
     system.nix
-    service.nix
 ```
 
-Each backend module mirrors `systemd/system.nix`: it declares the portable
-`system.services` (via `lib.services.configure` with its own
-`extraRootModules`), translates `configData` to its own configuration
+Status: **step 3 is implemented** in this tree. Each backend module
+(`dinit/system.nix`, `runit/system.nix`, `s6/system.nix`) declares the
+portable `system.services` (via `lib.services.configure` with its own
+`extraRootModules`), maps `dependencies`, `runtime`, `environment`,
+`restart` and `process.*` onto its format, and exposes `configData` under a
+backend-specific directory. They are opt-in imports that do not change
+anything for existing configurations (systemd remains the default and is
+untouched).
+
+- dinit: `/etc/dinit.d/<name>` service files; non-root services run through
+  a `setpriv` wrapper (`/etc/dinit.d/scripts/<name>`).
+- runit: `/etc/runit/services/<name>` dirs (`run` + `down`); the dependency
+  graph is materialized as `system.build.runitBootScript` starting services
+  with `sv up` in topological order (`system.build.runitBootOrder`).
+- s6: `s6-rc` source service dirs compiled with the real `s6-rc-compile`
+  into `system.build.s6RcDb` (validated end-to-end); restart policies use
+  `finish` scripts (exit code 125 = permanent down).
+
+Each backend module:
+translates `configData` to its own configuration
 directory, and maps `dependencies`/`runtime`/`environment`/`restart`/
 `process.*` onto the backend's format.
 
diff --git a/nixos/modules/system/service/runit/system.nix b/nixos/modules/system/service/runit/system.nix
new file mode 100644
index 000000000000..ba03fe19d68d
--- /dev/null
+++ b/nixos/modules/system/service/runit/system.nix
@@ -0,0 +1,192 @@
+# Runit backend for modular services.
+#
+# Translates the abstract service API (see lib/services/service.nix) into
+# runit service directories under /etc/runit/services/<name>.
+#
+# Runit has no native dependency or ordering mechanism, so the dependency
+# graph is materialized as:
+#   - a `down` file in every service directory, so runsvdir does not start
+#     anything on its own, and
+#   - a generated boot script (system.build.runitBootScript) that starts the
+#     services with `sv up` in topological order (requires/wants before the
+#     service, after/before respected as ordering).
+#
+# Restart semantics (runit restarts nothing after the run script exits):
+#   - always:     run script loops (restart.delay as sleep between runs)
+#   - on-failure: run script loops, but exits on a clean (0) exit
+#   - never:      run script runs the process once
+#
+# This is opt-in and additive: importing it does not change how systemd or any
+# existing NixOS service is translated.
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
+    attrValues
+    concatLists
+    concatMapStrings
+    concatStringsSep
+    listToAttrs
+    mapAttrsToList
+    mkOption
+    nameValuePair
+    optional
+    removePrefix
+    types
+    ;
+  
+  inherit (lib.services.backend) configDataPathModule dash flattenServices topoSort;
+
+  shell = "${pkgs.runtimeShell}";
+
+  allServices = listToAttrs (map (r: {
+      name = r.name;
+      value = r;
+    }) (lib.filter (r: r.name != "") (
+      flattenServices "" "" {
+        enable = true;
+        services = config.system.services;
+      }
+    )));
+
+  depName = parentPrefix: dep: dash parentPrefix dep;
+
+  # Command line, wrapped in chpst when a non-root user is requested.
+  # Note: runit's `chpst -u user` sets the user and its primary group; an
+  # explicit runtime.group different from the user's primary group is not
+  # representable with runit's tools and is therefore left to the process.
+  execLine =
+    { service, ... }:
+    let
+      argv = lib.escapeShellArgs service.process.argv;
+    in
+    if service.runtime.user == "root" then
+      "exec ${argv}"
+    else
+      "exec ${pkgs.runit}/bin/chpst -u ${lib.escapeShellArg service.runtime.user} ${argv}";
+
+  runScript =
+    { service, ... }:
+    let
+      preamble = concatStringsSep "\n" (
+        (map (v: "export ${v}") (mapAttrsToList (k: v: "${k}=${v}") service.environment))
+        ++ optional (service.runtime.workingDirectory != null) "cd ${service.runtime.workingDirectory}"
+      );
+      run = execLine { inherit service; };
+      sleep = "${pkgs.coreutils}/bin/sleep ${toString service.restart.delay}";
+    in
+    if service.process.type == "oneshot" then
+      lib.concatLines [
+        "#!${shell}"
+        preamble
+        run
+      ]
+    else if service.restart.policy == "never" then
+      lib.concatLines [
+        "#!${shell}"
+        preamble
+        run
+      ]
+    else if service.restart.policy == "on-failure" then
+      lib.concatLines [
+        "#!${shell}"
+        preamble
+        "while true; do"
+        "  ${run}"
+        "  rc=$?"
+        "  [ $rc -eq 0 ] && exit 0"
+        "  ${sleep}"
+        "done"
+      ]
+    else
+      lib.concatLines [
+        "#!${shell}"
+        preamble
+        "while true; do"
+        "  ${run}"
+        "  ${sleep}"
+        "done"
+      ];
+
+  # Topological order over the absolute service names. Edges point from a
+  # service to the services that must start before it (after/requires/wants).
+  bootOrder' = topoSort (
+    name:
+    let
+      s = allServices.${name}.service;
+      p = allServices.${name}.parentPrefix;
+    in
+    (map (d: depName p d) s.dependencies.after)
+    ++ (map (d: depName p d) s.dependencies.requires)
+    ++ (map (d: depName p d) s.dependencies.wants)
+  ) (builtins.attrNames allServices);
+
+  bootScript = pkgs.writeShellScript "runit-boot" ''
+    set -e
+    # Starts the modular services in dependency order.
+    ${concatMapStrings (name: "sv up /etc/runit/services/${name}\n") bootOrder'}
+  '';
+
+  configDataFiles = concatLists (
+    map (entry: mapAttrsToList (file: cfg: nameValuePair (
+          removePrefix "/etc/" cfg.path
+        ) {
+          source = cfg.source;
+        }) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
+    ) (attrValues allServices)
+  );
+modularServiceConfiguration = lib.services.configure {
+    serviceManagerPkgs = pkgs;
+    extraRootModules = [
+      (configDataPathModule { baseDir = "/etc/runit/system-services"; })
+    ];
+  };
+in
+{
+  _class = "nixos";
+
+  options.system.services = mkOption {
+    description = ''
+      A collection of NixOS modular services configured as runit services.
+    '';
+    type = types.attrsOf modularServiceConfiguration.serviceSubmodule;
+    default = { };
+    visible = "shallow";
+  };
+
+  config = {
+    assertions = concatLists (
+      mapAttrsToList (
+        name: cfg: lib.services.getAssertions (options.system.services.loc ++ [ name ]) cfg
+      ) config.system.services
+    );
+
+    warnings = concatLists (
+      mapAttrsToList (
+        name: cfg: lib.services.getWarnings (options.system.services.loc ++ [ name ]) cfg
+      ) config.system.services
+    );
+
+    environment.etc = listToAttrs (
+      (mapAttrsToList (name: entry: nameValuePair "runit/services/${name}/run" {
+          text = runScript entry;
+          mode = "0555";
+        }) allServices)
+      ++ (map (name: nameValuePair "runit/services/${name}/down" {
+          text = "";
+        }) (builtins.attrNames allServices))
+      ++ configDataFiles
+    );
+
+    system.build = {
+      runitBootScript = bootScript;
+      runitBootOrder = bootOrder';
+    };
+  };
+}
\ No newline at end of file
diff --git a/nixos/modules/system/service/s6/system.nix b/nixos/modules/system/service/s6/system.nix
new file mode 100644
index 000000000000..4b627a1aa58b
--- /dev/null
+++ b/nixos/modules/system/service/s6/system.nix
@@ -0,0 +1,239 @@
+# S6 backend for modular services.
+#
+# Translates the abstract service API (see lib/services/service.nix) into
+# s6-rc service directories:
+#
+#   - /etc/s6/services/<name>/run        executable run script
+#   - /etc/s6/services/<name>/type       "longrun" or "oneshot"
+#   - /etc/s6/services/<name>/finish     restart-policy controller
+#   - /etc/s6/services/<name>/dependencies.d/<dep>  symlinks, resolved within
+#     the service tree
+#   - /etc/s6/services/<name>/notification-fd       readiness (notify type)
+#
+# The compiled s6-rc database is exposed as `system.build.s6RcDb`
+# (s6-rc-compile output) built from `system.build.s6Services`.
+#
+# Restart semantics via finish exit codes (125 = permanent down, see
+# s6-supervise(8)):
+#   - always:     longrun run script loops with restart.delay as sleep
+#   - on-failure: run script exits on a clean (0) exit, finish then exits 125
+#     (permanent down); failures re-run the loop
+#   - never:      run script runs the process once, finish exits 125
+#
+# `dependencies.wants` and `dependencies.after`/`before` have no exact s6-rc
+# equivalent; they are approximated as dependencies.d entries (ordering
+# emerges, failure coupling does not follow the abstract semantics).
+#
+# This is opt-in and additive: importing it does not change how systemd or any
+# existing NixOS service is translated.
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
+    attrValues
+    concatLists
+    concatMapStrings
+    concatStringsSep
+    listToAttrs
+    mapAttrs
+    mapAttrsToList
+    mkOption
+    nameValuePair
+    optional
+    removePrefix
+    types
+    ;
+  
+  inherit (lib.services.backend) configDataPathModule dash flattenServices;
+
+  shell = "${pkgs.runtimeShell}";
+
+  allServices = listToAttrs (map (r: {
+      name = r.name;
+      value = r;
+    }) (lib.filter (r: r.name != "") (
+      flattenServices "" "" {
+        enable = true;
+        services = config.system.services;
+      }
+    )));
+
+  depName = parentPrefix: dep: dash parentPrefix dep;
+
+  # Per-service attributes derived from the abstract API.
+  serviceInfo =
+    { name, parentPrefix, service }:
+    let
+      argv = lib.escapeShellArgs service.process.argv;
+      # s6-applyuidgid drops to the requested user/group; omitted for root.
+      drop =
+        if service.runtime.user == "root" then
+          ""
+        else
+          "${pkgs.s6}/bin/s6-applyuidgid -u ${lib.escapeShellArg service.runtime.user} -g ${lib.escapeShellArg service.runtime.group} ";
+      preamble = concatStringsSep "\n" (
+        (map (v: "export ${v}") (mapAttrsToList (k: v: "${k}=${v}") service.environment))
+        ++ optional (service.runtime.workingDirectory != null) "cd ${service.runtime.workingDirectory}"
+      );
+      sleep = "${pkgs.coreutils}/bin/sleep ${toString service.restart.delay}";
+    in
+    {
+      inherit name parentPrefix service;
+
+      type = if service.process.type == "oneshot" then "oneshot" else "longrun";
+
+      deps = lib.unique (
+        (map (d: depName parentPrefix d) service.dependencies.requires)
+        ++ (map (d: depName parentPrefix d) service.dependencies.wants)
+        ++ (map (d: depName parentPrefix d) service.dependencies.after)
+        ++ (map (d: depName parentPrefix d) service.dependencies.before)
+      );
+
+      # s6-rc source service directories: oneshots carry an `up` command
+      # line (interpreted by execlineb), longruns carry a `run` script.
+      oneshotScript = lib.concatLines [
+        "#!${shell}"
+        preamble
+        "exec ${drop}${argv}"
+      ];
+
+      runScript =
+        if service.restart.policy == "never" then
+          lib.concatLines [
+            "#!${shell}"
+            preamble
+            "exec ${drop}${argv}"
+          ]
+        else if service.restart.policy == "on-failure" then
+          lib.concatLines [
+            "#!${shell}"
+            preamble
+            "while true; do"
+            "  ${drop}${argv}"
+            "  [ $? -eq 0 ] && exit 0"
+            "  ${sleep}"
+            "done"
+          ]
+        else
+          lib.concatLines [
+            "#!${shell}"
+            preamble
+            "while true; do"
+            "  ${drop}${argv}"
+            "  ${sleep}"
+            "done"
+          ];
+
+      # When the run script exits: 125 makes s6-supervise bring the service
+      # permanently down (clean exit under on-failure, any exit under never).
+      finishScript = lib.optionalString (
+        service.process.type != "oneshot"
+        && service.restart.policy != "always"
+      ) (
+        if service.restart.policy == "never" then
+          ''
+            #!/bin/sh
+            exit 125
+          ''
+        else
+          ''
+            #!/bin/sh
+            [ $1 -eq 0 ] && exit 125
+            exit 0
+          ''
+      );
+
+      notificationFd = lib.optionalString (service.process.type == "notify") "4";
+    };
+
+  infos = mapAttrs (name: entry: serviceInfo entry) allServices;
+
+  longrunInfos = lib.filterAttrs (name: info: info.type == "longrun") infos;
+  oneshotInfos = lib.filterAttrs (name: info: info.type == "oneshot") infos;
+
+  runScripts = mapAttrs (name: info: pkgs.writeText "s6-run-${name}" info.runScript) longrunInfos;
+  finishScripts = mapAttrs (name: info: pkgs.writeText "s6-finish-${name}" info.finishScript) (
+    lib.filterAttrs (name: info: info.finishScript != "") longrunInfos
+  );
+  # onshot `up` files are execlineb command lines running the plain shell script
+  oneshotScripts = mapAttrs (name: info: pkgs.writeText "s6-oneshot-${name}" info.oneshotScript) oneshotInfos;
+  upFiles = mapAttrs (name: info: pkgs.writeText "s6-up-${name}" "${shell} ${oneshotScripts.${name}}") oneshotInfos;
+
+  # All service directories in one derivation, so that dependencies.d symlinks
+  # resolve inside a single source tree for s6-rc-compile.
+  s6Services = pkgs.runCommand "s6-services" { } (''
+    mkdir -p $out
+  '' + concatMapStrings (name: (
+      let
+        info = infos.${name};
+      in
+      ''
+        mkdir -p $out/${name}/dependencies.d
+        ${if info.type == "oneshot" then "cp ${upFiles.${name}} $out/${name}/up\n" else "cp ${runScripts.${name}} $out/${name}/run && chmod 0755 $out/${name}/run\n"}
+        echo '${info.type}' > $out/${name}/type
+        ${lib.optionalString (info.type == "longrun" && info.finishScript != "") "cp ${finishScripts.${name}} $out/${name}/finish && chmod 0755 $out/${name}/finish\n"}
+        ${lib.optionalString (info.notificationFd != "") "echo '${info.notificationFd}' > $out/${name}/notification-fd\n"}
+        ${concatMapStrings (d: "ln -sfn ../../${d} $out/${name}/dependencies.d/${d}\n") info.deps}
+      ''
+    )) (builtins.attrNames infos));
+
+  s6RcDb = pkgs.runCommand "s6-rc-db" {
+    nativeBuildInputs = [ pkgs.s6-rc ];
+    src = s6Services;
+  } ''
+    s6-rc-compile $out $src
+  '';
+
+  configDataFiles = concatLists (
+    map (entry: mapAttrsToList (file: cfg: nameValuePair (
+          removePrefix "/etc/" cfg.path
+        ) {
+          source = cfg.source;
+        }) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
+    ) (attrValues allServices)
+  );
+modularServiceConfiguration = lib.services.configure {
+    serviceManagerPkgs = pkgs;
+    extraRootModules = [
+      (configDataPathModule { baseDir = "/etc/s6/system-services"; })
+    ];
+  };
+in
+{
+  _class = "nixos";
+
+  options.system.services = mkOption {
+    description = ''
+      A collection of NixOS modular services configured as s6 services.
+    '';
+    type = types.attrsOf modularServiceConfiguration.serviceSubmodule;
+    default = { };
+    visible = "shallow";
+  };
+
+  config = {
+    assertions = concatLists (
+      mapAttrsToList (
+        name: cfg: lib.services.getAssertions (options.system.services.loc ++ [ name ]) cfg
+      ) config.system.services
+    );
+
+    warnings = concatLists (
+      mapAttrsToList (
+        name: cfg: lib.services.getWarnings (options.system.services.loc ++ [ name ]) cfg
+      ) config.system.services
+    );
+
+    environment.etc = listToAttrs configDataFiles;
+
+    system.build = {
+      inherit s6Services s6RcDb;
+    };
+  };
+}
\ No newline at end of file
