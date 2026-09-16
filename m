From: "im-secret-star" <im-secret-star@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] nixos/service: add system.initSystem toggle
Date: Wed, 16 Sep 2026 20:23:42 +0000
Message-ID: <564014.patch.7561051132f2@nixpkgs.nixlore.dev>
In-Reply-To: <564014@nixpkgs.nixlore.dev>
References: <564014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564014/commits/7561051132f2dd25e4d7ec5c47e2f0efd54fb0a7
X-GitHub-Login: im-secret-star
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  4 +
 .../system/service/backends-eval-check.nix    | 20 +++--
 nixos/modules/system/service/dinit/system.nix | 19 +----
 .../system/service/init-system-eval-check.nix | 76 +++++++++++++++++++
 nixos/modules/system/service/init-system.nix  | 38 ++++++++++
 nixos/modules/system/service/runit/system.nix | 19 +----
 nixos/modules/system/service/s6/system.nix    | 19 +----
 .../modules/system/service/systemd/system.nix |  2 +-
 8 files changed, 137 insertions(+), 60 deletions(-)
 create mode 100644 nixos/modules/system/service/init-system-eval-check.nix
 create mode 100644 nixos/modules/system/service/init-system.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 50c362a9a6d5..9baa7cf9bfaa 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2037,8 +2037,12 @@
   ./system/boot/zram-as-tmp.nix
   ./system/boot/zswap.nix
   ./system/etc/etc-activation.nix
+  ./system/service/init-system.nix
   ./system/service/systemd/system.nix
   ./system/service/systemd/user.nix
+  ./system/service/dinit/system.nix
+  ./system/service/runit/system.nix
+  ./system/service/s6/system.nix
   ./tasks/auto-upgrade.nix
   ./tasks/bcache.nix
   ./tasks/cpu-freq.nix
diff --git a/nixos/modules/system/service/backends-eval-check.nix b/nixos/modules/system/service/backends-eval-check.nix
index a480ea442707..186fd921604f 100644
--- a/nixos/modules/system/service/backends-eval-check.nix
+++ b/nixos/modules/system/service/backends-eval-check.nix
@@ -79,19 +79,23 @@ let
     };
   };
 
-  evalBackend = be: (nixosLib.evalModules {
+  evalConfig = import (root + "/nixos/lib/eval-config.nix");
+
+  evalBackend = be: (evalConfig {
+    system = "x86_64-linux";
     modules = [
-      (root + "/nixos/modules/misc/extra-arguments.nix")
-      (root + "/nixos/modules/misc/assertions.nix")
-      (root + "/nixos/modules/system/etc/etc.nix")
-      (root + "/nixos/modules/system/service/${be}/system.nix")
       {
+        system.initSystem = be;
         system.services = testServices;
+        # irrelevant stuff
+        system.stateVersion = "25.05";
+        fileSystems."/" = {
+          device = "/test/dummy";
+          fsType = "auto";
+        };
+        boot.loader.grub.enable = false;
       }
     ];
-    specialArgs = {
-      inherit pkgs;
-    };
   }).config;
 in
 let
diff --git a/nixos/modules/system/service/dinit/system.nix b/nixos/modules/system/service/dinit/system.nix
index 5806fb4c0f74..2de400b1ce93 100644
--- a/nixos/modules/system/service/dinit/system.nix
+++ b/nixos/modules/system/service/dinit/system.nix
@@ -109,32 +109,17 @@ let
 
   configDataFiles = concatLists (
     map (entry: mapAttrsToList (file: cfg: nameValuePair (
-          removePrefix "/etc/" cfg.path
+          "dinit/system-services/${entry.name}/${cfg.name}"
         ) {
           source = cfg.source;
         }) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
     ) (attrValues allServices)
   );
-modularServiceConfiguration = lib.services.configure {
-    serviceManagerPkgs = pkgs;
-    extraRootModules = [
-      (configDataPathModule { baseDir = "/etc/dinit/system-services"; })
-    ];
-  };
 in
 {
   _class = "nixos";
 
-  options.system.services = mkOption {
-    description = ''
-      A collection of NixOS modular services configured as dinit services.
-    '';
-    type = types.attrsOf modularServiceConfiguration.serviceSubmodule;
-    default = { };
-    visible = "shallow";
-  };
-
-  config = {
+  config = lib.mkIf (config.system.initSystem == "dinit") {
     assertions = concatLists (
       mapAttrsToList (
         name: cfg: lib.services.getAssertions (options.system.services.loc ++ [ name ]) cfg
diff --git a/nixos/modules/system/service/init-system-eval-check.nix b/nixos/modules/system/service/init-system-eval-check.nix
new file mode 100644
index 000000000000..942433b3843f
--- /dev/null
+++ b/nixos/modules/system/service/init-system-eval-check.nix
@@ -0,0 +1,76 @@
+# Evaluation test for the system.initSystem toggle.
+# Verifies that
+#   - the default (systemd) translates system.services exactly like before,
+#   - switching to dinit/runit/s6 swaps the backend and no systemd units are
+#     generated for modular services,
+#   - the toggle does not affect existing options (systemd.* remains usable).
+#
+# Run (from the nixpkgs checkout):
+#   nix-instantiate --eval --strict --impure --argstr rootDir "$PWD" \
+#     nixos/modules/system/service/init-system-eval-check.nix
+{ rootDir }:
+
+let
+  root = rootDir;
+  evalConfig = import (root + "/nixos/lib/eval-config.nix");
+
+  baseServices = {
+    system.services.web = {
+      process = {
+        argv = [ "/bin/web" ];
+        type = "oneshot";
+      };
+      dependencies.after = [ "db" ];
+    };
+    system.services.db = {
+      process.argv = [ "/bin/db" ];
+    };
+  };
+
+  machine = initSystem: (evalConfig {
+    system = "x86_64-linux";
+    modules = [
+      baseServices
+      {
+        system.initSystem = initSystem;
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
+
+  default = machine "systemd";
+  dinit = machine "dinit";
+  runit = machine "runit";
+  s6 = machine "s6";
+in
+# default: systemd backend, exactly as before
+assert default.systemd.units ? "web.service";
+assert builtins.match ".*After=db.service.*" default.systemd.units."web.service".text != null;
+assert !(default.environment.etc ? "dinit.d/web");
+assert !(default.environment.etc ? "runit/services/web/run");
+
+# dinit
+assert dinit.environment.etc ? "dinit.d/web";
+assert builtins.match ".*after: db.*" dinit.environment.etc."dinit.d/web".text != null;
+assert !(dinit.systemd.units ? "web.service");
+# existing options still work
+assert dinit.systemd.services ? systemd-udevd;
+
+# runit
+assert runit.environment.etc ? "runit/services/web/run";
+assert runit.environment.etc ? "runit/services/web/down";
+assert runit.system.build.runitBootScript.outPath != "";
+assert !(runit.systemd.units ? "web.service");
+
+# s6
+assert s6.system.build.s6Services.outPath != "";
+assert s6.system.build.s6RcDb.outPath != "";
+assert !(s6.systemd.units ? "web.service");
+
+"ok"
\ No newline at end of file
diff --git a/nixos/modules/system/service/init-system.nix b/nixos/modules/system/service/init-system.nix
new file mode 100644
index 000000000000..c8e81ae38f45
--- /dev/null
+++ b/nixos/modules/system/service/init-system.nix
@@ -0,0 +1,38 @@
+# Selects the service management backend for modular services
+# (`system.services`, see the modular services documentation).
+#
+# The default is systemd, which keeps the behavior of existing NixOS
+# configurations exactly as it is today. The alternative backends (dinit,
+# runit, s6) only affect how `system.services` is translated; everything
+# else, including `systemd.services`, `systemd.*` and `environment.etc`, is
+# untouched. They are experimental.
+#
+# The backend modules themselves (dinit/, runit/, s6/, systemd/) are always
+# imported by module-list.nix; each of them activates its translation via
+# `config = lib.mkIf (config.system.initSystem == "...") { ... }`, which is
+# the idiomatic way to make module behavior depend on configuration.
+{
+  lib,
+  ...
+}:
+{
+  _class = "nixos";
+
+  options.system.initSystem = lib.mkOption {
+    type = lib.types.enum [
+      "systemd"
+      "dinit"
+      "runit"
+      "s6"
+    ];
+    default = "systemd";
+    description = ''
+      Service management backend used to translate modular services
+      (`system.services`) into a concrete init system configuration.
+
+      This option only affects `system.services`. It does not change how
+      `systemd.services`, `systemd.*` or any other existing NixOS option
+      behaves.
+    '';
+  };
+}
\ No newline at end of file
diff --git a/nixos/modules/system/service/runit/system.nix b/nixos/modules/system/service/runit/system.nix
index ba03fe19d68d..9dd3088846ba 100644
--- a/nixos/modules/system/service/runit/system.nix
+++ b/nixos/modules/system/service/runit/system.nix
@@ -135,32 +135,17 @@ let
 
   configDataFiles = concatLists (
     map (entry: mapAttrsToList (file: cfg: nameValuePair (
-          removePrefix "/etc/" cfg.path
+          "runit/system-services/${entry.name}/${cfg.name}"
         ) {
           source = cfg.source;
         }) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
     ) (attrValues allServices)
   );
-modularServiceConfiguration = lib.services.configure {
-    serviceManagerPkgs = pkgs;
-    extraRootModules = [
-      (configDataPathModule { baseDir = "/etc/runit/system-services"; })
-    ];
-  };
 in
 {
   _class = "nixos";
 
-  options.system.services = mkOption {
-    description = ''
-      A collection of NixOS modular services configured as runit services.
-    '';
-    type = types.attrsOf modularServiceConfiguration.serviceSubmodule;
-    default = { };
-    visible = "shallow";
-  };
-
-  config = {
+  config = lib.mkIf (config.system.initSystem == "runit") {
     assertions = concatLists (
       mapAttrsToList (
         name: cfg: lib.services.getAssertions (options.system.services.loc ++ [ name ]) cfg
diff --git a/nixos/modules/system/service/s6/system.nix b/nixos/modules/system/service/s6/system.nix
index 4b627a1aa58b..82b345c67324 100644
--- a/nixos/modules/system/service/s6/system.nix
+++ b/nixos/modules/system/service/s6/system.nix
@@ -192,32 +192,17 @@ let
 
   configDataFiles = concatLists (
     map (entry: mapAttrsToList (file: cfg: nameValuePair (
-          removePrefix "/etc/" cfg.path
+          "s6/system-services/${entry.name}/${cfg.name}"
         ) {
           source = cfg.source;
         }) (lib.filterAttrs (file: cfg: cfg.enable) (entry.service.configData or { }))
     ) (attrValues allServices)
   );
-modularServiceConfiguration = lib.services.configure {
-    serviceManagerPkgs = pkgs;
-    extraRootModules = [
-      (configDataPathModule { baseDir = "/etc/s6/system-services"; })
-    ];
-  };
 in
 {
   _class = "nixos";
 
-  options.system.services = mkOption {
-    description = ''
-      A collection of NixOS modular services configured as s6 services.
-    '';
-    type = types.attrsOf modularServiceConfiguration.serviceSubmodule;
-    default = { };
-    visible = "shallow";
-  };
-
-  config = {
+  config = lib.mkIf (config.system.initSystem == "s6") {
     assertions = concatLists (
       mapAttrsToList (
         name: cfg: lib.services.getAssertions (options.system.services.loc ++ [ name ]) cfg
diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
index cf5ead07d827..fff42432ffeb 100644
--- a/nixos/modules/system/service/systemd/system.nix
+++ b/nixos/modules/system/service/systemd/system.nix
@@ -106,7 +106,7 @@ in
   };
 
   # Second half of the magic: siphon units that were defined in isolation to the system
-  config = {
+  config = lib.mkIf (config.system.initSystem == "systemd") {
 
     assertions = concatLists (
       mapAttrsToList (
