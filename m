From: "im-secret-star" <im-secret-star@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/15] nixos/service: add FreeBSD rc.d backend
Date: Wed, 16 Sep 2026 20:23:44 +0000
Message-ID: <564014.patch.83d49164a298@nixpkgs.nixlore.dev>
In-Reply-To: <564014@nixpkgs.nixlore.dev>
References: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014/commits/83d49164a298e4a415489267918c184cd1091643
X-GitHub-Login: im-secret-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../system/service/freebsd/rc-d/system.nix    | 169 ++++++++++++++++++
 nixos/modules/system/service/init-backends.md |  20 ++-
 .../system/service/init-system-eval-check.nix |  12 ++
 nixos/modules/system/service/init-system.nix  |   1 +
 5 files changed, 195 insertions(+), 8 deletions(-)
 create mode 100644 nixos/modules/system/service/freebsd/rc-d/system.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0ffa2a6c0922..2007d687a229 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2044,6 +2044,7 @@
   ./system/service/runit/system.nix
   ./system/service/s6/system.nix
   ./system/service/systemd-compat.nix
+  ./system/service/freebsd/rc-d/system.nix
   ./tasks/auto-upgrade.nix
   ./tasks/bcache.nix
   ./tasks/cpu-freq.nix
diff --git a/nixos/modules/system/service/freebsd/rc-d/system.nix b/nixos/modules/system/service/freebsd/rc-d/system.nix
new file mode 100644
index 000000000000..fcccd8042cb8
--- /dev/null
+++ b/nixos/modules/system/service/freebsd/rc-d/system.nix
@@ -0,0 +1,169 @@
+# FreeBSD rc.d backend for modular services.
+#
+# Translates the abstract service API (see lib/services/service.nix) into
+# FreeBSD rc.d scripts:
+#
+#   - /etc/rc.d/<name>: rc.subr based service scripts with PROVIDE/REQUIRE/
+#     BEFORE baked into the script header
+#   - /etc/rc.conf.d/<name>: `<name>_enable="YES"` so service(8) starts the
+#     service
+#   - /etc/freebsd/system-services/<name>/<file>: configData files
+#
+# Mapping of the abstract options:
+#   - dependencies.requires -> REQUIRE
+#   - dependencies.wants    -> REQUIRE (rc.d has no soft dependencies;
+#     documented approximation)
+#   - dependencies.before   -> BEFORE
+#   - dependencies.after    -> REQUIRE on the dependency side (rc.d encodes
+#     ordering through REQUIRE; the dependent waits for the dep to start)
+#   - process.argv          -> command + command_args (through a wrapper
+#     script for user switching, working directory and environment)
+#   - runtime.user          -> command_user (native rc.subr support)
+#   - restart.policy        -> not natively enforceable by rc.subr
+#     (no supervision); documented
+#
+# The FreeBSD kernel, userland and jails themselves are out of scope for the
+# Linux NixOS tree; this backend provides the service translation half of the
+# FreeBSD compatibility story.
+#
+# This is opt-in and additive: importing it does not change anything for
+# existing configurations.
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
+    concatMapStringsSep
+    listToAttrs
+    mapAttrs
+    mapAttrsToList
+    mkOption
+    nameValuePair
+    optional
+    types
+    ;
+  inherit (lib.services.backend) dash flattenServices;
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
+  # rc.subr runs `command` directly; user switching, working directory and
+  # environment are handled by a generated wrapper, mirroring the dinit
+  # backend's approach.
+  wrappers = mapAttrs (name: entry: pkgs.writeShellScript "rc-command-${name}" (
+      lib.concatLines (
+        [ ''cd ${entry.service.runtime.workingDirectory}''
+        ]
+        ++ (map (v: "export ${v}") (
+          mapAttrsToList (k: v: "${k}=${v}") entry.service.environment
+        ))
+        ++ [ "exec ${lib.escapeShellArgs entry.service.process.argv}" ]
+      )
+    )) (lib.filterAttrs (name: entry:
+        entry.service.runtime.user != "root"
+        || entry.service.runtime.workingDirectory != null
+        || entry.service.environment != { }
+      ) allServices);
+
+  needsWrapper = entry:
+    entry.service.runtime.user != "root"
+    || entry.service.runtime.workingDirectory != null
+    || entry.service.environment != { };
+
+  script =
+    { name, parentPrefix, service }:
+    let
+      command = if needsWrapper { inherit name parentPrefix service; } then "/etc/rc.d/scripts/${name}" else lib.escapeShellArgs service.process.argv;
+      require' = lib.unique (
+        (map (d: depName parentPrefix d) service.dependencies.requires)
+        ++ (map (d: depName parentPrefix d) service.dependencies.wants)
+        ++ (map (d: depName parentPrefix d) service.dependencies.after)
+      );
+      before' = map (d: depName parentPrefix d) service.dependencies.before;
+    in
+    lib.concatLines (
+      [ "#!/bin/sh"
+        "# PROVIDE: ${name}"
+      ]
+      ++ optional (require' != [ ]) "# REQUIRE: ${concatMapStringsSep " " (x: x) require'}"
+      ++ optional (before' != [ ]) "# BEFORE: ${concatMapStringsSep " " (x: x) before'}"
+      ++ [ ""
+           "# Generated by the NixOS rc.d backend. Do not edit."
+           "name=\"${name}\""
+           "rcvar=${name}_enable"
+           "command=${command}"
+         ]
+      ++ optional (service.runtime.user != "root") "command_user=\"${service.runtime.user}\""
+      ++ optional (service.runtime.workingDirectory != null) "# working directory handled by the wrapper script"
+      ++ [ ". /etc/rc.subr"
+           "load_rc_config $name"
+           "run_rc_command \"$1\""
+         ]
+    );
+
+  rcScripts = mapAttrs (name: entry: pkgs.writeText "rc-${name}" (script entry)) allServices;
+
+  configDataFiles = concatLists (
+    map (entry: mapAttrsToList (file: cfg: nameValuePair (
+          "freebsd/system-services/${entry.name}/${cfg.name}"
+        ) {
+          source = cfg.source;
+        }) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
+    ) (attrValues allServices)
+  );
+in
+{
+  _class = "nixos";
+
+  config = lib.mkIf (config.system.initSystem == "rc.d") {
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
+      (mapAttrsToList (name: entry: nameValuePair "rc.d/${name}" {
+          text = script entry;
+        }) allServices)
+      ++ (mapAttrsToList (name: entry: nameValuePair "rc.conf.d/${name}" {
+          text = "${name}_enable=\"YES\"\n";
+        }) allServices)
+      ++ (mapAttrsToList (name: wrapper: nameValuePair "rc.d/scripts/${name}" {
+          source = wrapper;
+        }) wrappers)
+      ++ configDataFiles
+    );
+
+    system.build.freebsdRcScripts = pkgs.runCommand "freebsd-rc-scripts" { } (
+      ''
+        mkdir -p $out
+      '' + concatMapStrings (name: ''
+        install -m 0755 ${rcScripts.${name}} $out/${name}
+      '') (builtins.attrNames allServices)
+    );
+  };
+}
\ No newline at end of file
diff --git a/nixos/modules/system/service/init-backends.md b/nixos/modules/system/service/init-backends.md
index f4ac4ede62d3..af51e4c5cede 100644
--- a/nixos/modules/system/service/init-backends.md
+++ b/nixos/modules/system/service/init-backends.md
@@ -119,14 +119,18 @@ with the abstract API:
 - **Sandboxing**: s6 has no native sandbox; same `bubblewrap` wrapper
   approach as dinit
 
-## FreeBSD rc.d (future work, step 6)
-
-Not part of this step; noted here so the backend contract anticipates it:
-`rc.d` scripts use `REQUIRE`/`BEFORE`/`PROVIDE` keywords, `rc.conf` variables,
-and `service(8)`. The abstract `dependencies.*` options map onto
-`REQUIRE`/`BEFORE`; `process.argv` becomes `command=`, `command_args=`,
-`required_files=`; `runtime.user` becomes `user=`. A future `rc.d` backend
-consumes the same API.
+## FreeBSD rc.d (partially implemented, step 6)
+
+`nixos/modules/system/service/freebsd/rc-d/system.nix` is implemented: it
+translates `system.services` into rc.d scripts (`/etc/rc.d/<name>`, with
+PROVIDE/REQUIRE/BEFORE), `rc.conf.d` enable entries, and configData under
+`/etc/freebsd/system-services/`. `dependencies.*` map to REQUIRE/BEFORE,
+`process.argv` becomes `command`, `runtime.user` becomes `command_user`.
+Selectable via `system.initSystem = "rc.d"`.
+
+Still future work (out of scope for the Linux NixOS tree): the FreeBSD kernel
+as a NixOS kernel, the BSD userland as the system userland, and jails support.
+The rc.d backend gives the service-translation half of that story.
 
 ## Backend directory layout (proposal, step 3)
 
diff --git a/nixos/modules/system/service/init-system-eval-check.nix b/nixos/modules/system/service/init-system-eval-check.nix
index 643273e19749..afa53f8b6e44 100644
--- a/nixos/modules/system/service/init-system-eval-check.nix
+++ b/nixos/modules/system/service/init-system-eval-check.nix
@@ -21,6 +21,7 @@ let
         type = "oneshot";
       };
       dependencies.after = [ "db" ];
+      runtime.user = "nobody";
     };
     system.services.db = {
       process.argv = [ "/bin/db" ];
@@ -48,6 +49,7 @@ let
   dinit = machine "dinit";
   runit = machine "runit";
   s6 = machine "s6";
+  rcD = machine "rc.d";
   dinitCompat = (import (root + "/nixos/lib/eval-config.nix") {
     system = "x86_64-linux";
     modules = [
@@ -90,6 +92,16 @@ assert s6.system.build.s6Services.outPath != "";
 assert s6.system.build.s6RcDb.outPath != "";
 assert !(s6.systemd.units ? "web.service");
 
+# rc.d
+assert rcD.environment.etc ? "rc.d/web";
+assert builtins.match ".*# PROVIDE: web.*" rcD.environment.etc."rc.d/web".text != null;
+assert builtins.match ".*# REQUIRE: db.*" rcD.environment.etc."rc.d/web".text != null;
+assert builtins.match ".*command_user=\"nobody\".*" rcD.environment.etc."rc.d/web".text != null;
+assert rcD.environment.etc ? "rc.conf.d/web";
+assert rcD.environment.etc."rc.conf.d/web".text == "web_enable=\"YES\"\n";
+assert rcD.system.build.freebsdRcScripts.outPath != "";
+assert !(rcD.systemd.units ? "web.service");
+
 # systemd compatibility layer (opt-in) with a non-systemd backend
 assert dinitCompat.system.build.systemdCompatibilityLayer.outPath != "";
 assert dinitCompat.environment.systemPackages != [ ];
diff --git a/nixos/modules/system/service/init-system.nix b/nixos/modules/system/service/init-system.nix
index c8e81ae38f45..d55317580e9c 100644
--- a/nixos/modules/system/service/init-system.nix
+++ b/nixos/modules/system/service/init-system.nix
@@ -24,6 +24,7 @@
       "dinit"
       "runit"
       "s6"
+      "rc.d"
     ];
     default = "systemd";
     description = ''
