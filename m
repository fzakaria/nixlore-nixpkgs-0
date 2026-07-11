From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/modular-services: let an environment say a service cannot work there
Date: Sat, 11 Jul 2026 21:35:00 +0000
Message-ID: <540863.patch.a5608ccf4331@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863/commits/a5608ccf4331a6342cd03f970cafb3cbaf5a5d28
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The variant registry answers "is this service available in this environment?"
with presence alone, so a service nobody has tried in an environment is
indistinguishable from one that cannot work there. Those are different answers,
and only the second is worth acting on.

`meta.unsupported` is that second answer: an environment registers a service it
cannot support and states why, instead of leaving it out. A registered half with
no `meta.unsupported` means supported, one with it set means not possible, and no
half at all means untested. Importing an unsupported half fails with the recorded
message, through the assertion it derives.

Declaring the option on the service interface rather than keying an exclusion
list by environment name keeps this open-world: environments live outside
nixpkgs too (finix, nimi, Home Manager), and each states its own verdicts
wherever it lives, so nixpkgs never has to enumerate them.

A `throw` in the registry would not do: `?` still reports such an entry as
present, `builtins.tryEval` recovers no message from it, and it breaks the
documentation module, which maps over every registered attribute.

Assisted-by: Claude:claude-opus-5
---
 lib/services/service.nix                      | 42 +++++++++++++------
 .../manual/development/modular-services.md    | 21 ++++++++++
 nixos/doc/manual/redirects.json               |  3 ++
 .../system/service/modular/default.nix        | 11 +++++
 nixos/modules/system/service/modular/test.nix | 41 +++++++++++++++++-
 5 files changed, 104 insertions(+), 14 deletions(-)

diff --git a/lib/services/service.nix b/lib/services/service.nix
index b344075e4c33..eda4e282d27c 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -201,22 +201,40 @@ in
         Notification protocol that this service supports with the underlying service manager.
       '';
     };
+
+    meta.unsupported = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      example = "binds privileged ports";
+      description = ''
+        Why this service cannot work in the environment that provides this module.
+
+        An environment registers a service it cannot support, and states the reason
+        here, rather than leaving it out: leaving it out means only that nobody has
+        tried. Importing such a service fails with this message.
+      '';
+    };
   };
 
   config = {
-    assertions = [
-      {
-        # `reloadSignal` derives `reloadCommand` at `mkDefault` priority below, so a
-        # conflict only exists when the user *also* set `reloadCommand` explicitly.
-        # An explicit (non-`mkDefault`) definition has `defaultOverridePriority`.
-        assertion =
-          !(
-            config.process.reloadSignal != null
-            && options.process.reloadCommand.highestPrio <= lib.modules.defaultOverridePriority
-          );
-        message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+    assertions =
+      lib.optional (config.meta.unsupported != null) {
+        assertion = false;
+        message = config.meta.unsupported;
       }
-    ];
+      ++ [
+        {
+          # `reloadSignal` derives `reloadCommand` at `mkDefault` priority below, so a
+          # conflict only exists when the user *also* set `reloadCommand` explicitly.
+          # An explicit (non-`mkDefault`) definition has `defaultOverridePriority`.
+          assertion =
+            !(
+              config.process.reloadSignal != null
+              && options.process.reloadCommand.highestPrio <= lib.modules.defaultOverridePriority
+            );
+          message = "reloadSignal conflicts with reloadCommand. Please either use reloadSignal or reloadCommand.";
+        }
+      ];
 
     process.reloadCommand = lib.mkIf (config.process.reloadSignal != null) (
       lib.mkDefault "${pkgs.coreutils}/bin/kill -${config.process.reloadSignal} $MAINPID"
diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
index a63dc9030e6e..c4addea37f0d 100644
--- a/nixos/doc/manual/development/modular-services.md
+++ b/nixos/doc/manual/development/modular-services.md
@@ -68,6 +68,27 @@ It is possible to write service modules that are portable. This is done by eithe
 This way, the module can be loaded into a configuration manager that does not use systemd, and the `systemd` definitions will be ignored.
 Similarly, other configuration managers can declare their own options for services to customize.
 
+## Environment Support {#modular-service-environment-support}
+
+A modular service is written once as a portable half, and gets one further half per *environment* it is used from. NixOS registers its own halves in [`nixos/modules/system/service/modular/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/service/modular/default.nix), keyed by `<environment>.<pkg>.<service>`; environments outside nixpkgs keep their own registries.
+
+Environments are open-world, so nixpkgs cannot enumerate the ones a service works in. What it can record is a verdict per registered pair, and there are three states:
+
+- registered with no `meta.unsupported`: the service is supported in that environment.
+- registered with `meta.unsupported` set: the service cannot work there, and the option value says why. Importing it fails with that message, via an assertion.
+- not registered at all: nothing is claimed. Nobody has tried it, which is not a statement that the service does not work.
+
+Registering a service that cannot work, rather than leaving it out, is what makes the second state distinguishable from the third:
+
+```nix
+{
+  _class = "service";
+  meta.unsupported = "binds privileged ports, which this environment cannot grant";
+}
+```
+
+Because `meta.unsupported` is declared on the service interface itself, an environment states its own verdicts wherever that environment lives, and nixpkgs never has to name it.
+
 ## Composition and Ownership {#modular-service-composition}
 
 Compared to traditional services, modular services are inherently more composable, by virtue of being modules and receiving a user-provided name when imported.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 0d3767a0d5c3..974f50acfbc1 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -403,6 +403,9 @@
   "modular-service-composition": [
     "index.html#modular-service-composition"
   ],
+  "modular-service-environment-support": [
+    "index.html#modular-service-environment-support"
+  ],
   "modular-service-migration": [
     "index.html#modular-service-migration"
   ],
diff --git a/nixos/modules/system/service/modular/default.nix b/nixos/modules/system/service/modular/default.nix
index 03be3f1dc0be..eda82e7c6d1e 100644
--- a/nixos/modules/system/service/modular/default.nix
+++ b/nixos/modules/system/service/modular/default.nix
@@ -9,6 +9,17 @@
 # environment-specific configuration - so the directory advertises which
 # services are supported on the NixOS system environment.
 #
+# An entry answers one of three things about its (service, environment) pair:
+#
+#   - registered, no `meta.unsupported`  - supported
+#   - registered, `meta.unsupported` set - not possible, with a reason
+#   - not registered                     - untested
+#
+# The third is the reason a service that cannot work here is still registered:
+# leaving it out says only that nobody has tried. `meta.unsupported` is declared
+# on the service interface itself (`lib/services/service.nix`), so environments
+# outside nixpkgs state their own verdicts the same way.
+#
 # Entries are paths, not `import <path>`. A bare `import` yields a function,
 # which carries no `_file`, so the module system attributes the variant to
 # wherever the `deferredModule` was defined instead of to the variant's own
diff --git a/nixos/modules/system/service/modular/test.nix b/nixos/modules/system/service/modular/test.nix
index bc2dcdffdb4e..4cf5c1d34cce 100644
--- a/nixos/modules/system/service/modular/test.nix
+++ b/nixos/modules/system/service/modular/test.nix
@@ -10,6 +10,11 @@
 # `meta.maintainers` makes that observable: it merges to an attribute set that
 # maps defining file to maintainers, so its keys are exactly the files that
 # contributed to the service.
+#
+# It also checks that `meta.unsupported` - how an environment registers a service
+# it cannot support, as opposed to leaving it out, which says only that nobody
+# has tried - stays readable as plain data and still fails the import it
+# describes.
 
 {
   evalSystem,
@@ -19,11 +24,22 @@
 }:
 
 let
+  # No environment in nixpkgs currently has to turn a service down, so the
+  # unsupported half is a fixture here. Out-of-tree environments rely on the
+  # same mechanism, hence the coverage.
+  unsupportedReason = "test fixture: this environment cannot run this service";
+
+  unsupportedHalf = {
+    _class = "service";
+    meta.unsupported = unsupportedReason;
+  };
+
   machine = evalSystem (
     { config, ... }:
     {
       system.services.holod.imports = [ config.modularServices.holo-daemon.default ];
       system.services.phpfpm.imports = [ config.modularServices.php.default ];
+      system.services.turned-down.imports = [ unsupportedHalf ];
 
       # irrelevant stuff
       system.stateVersion = "25.05";
@@ -68,7 +84,28 @@ let
         ${lib.concatStringsSep "\n    " fallbacks}
     '';
 
-  failures = lib.concatLists (lib.mapAttrsToList checkService expected);
+  # `meta.unsupported` has to stay inspectable without evaluating the service,
+  # which is what an index of "does this work here?" reads, and it has to still
+  # stop the import it describes, which is what a user hits.
+  turnedDown = machine.config.system.services.turned-down;
+
+  checkUnsupported =
+    lib.optional (turnedDown.meta.unsupported != unsupportedReason) ''
+      `meta.unsupported' does not read back as data: got ${builtins.toJSON turnedDown.meta.unsupported}
+    ''
+    ++
+      lib.optional (!(lib.any (a: !a.assertion && a.message == unsupportedReason) turnedDown.assertions))
+        ''
+          `meta.unsupported' did not yield a failing service assertion carrying its message
+        ''
+    ++
+      lib.optional
+        (!(lib.any (a: !a.assertion && lib.hasInfix unsupportedReason a.message) machine.config.assertions))
+        ''
+          `meta.unsupported' did not reach the system assertions, so importing it would succeed
+        '';
+
+  failures = lib.concatLists (lib.mapAttrsToList checkService expected) ++ checkUnsupported;
 
   report = lib.concatStringsSep "\n" (
     lib.mapAttrsToList (name: _: "${name}:\n  ${lib.concatStringsSep "\n  " (sourcesOf name)}") expected
@@ -77,7 +114,7 @@ in
 
 lib.throwIf (failures != [ ])
   ''
-    Modular service maintainer attribution is wrong:
+    Modular service variants are wrong:
 
     ${lib.concatStringsSep "\n" failures}
     Attribution found:
