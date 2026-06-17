From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/specialisation: add `specialisation.<name>.toplevel` option
Date: Wed, 17 Jun 2026 01:01:10 +0000
Message-ID: <532515.patch.ddd81bd615cc@nixpkgs.nixlore.dev>
In-Reply-To: <532515@nixpkgs.nixlore.dev>
References: <532515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532515/commits/ddd81bd615ccca8105ddc42ac9e315b79af8260f
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

useful for including specialisations built outside of the nixos module system
---
 nixos/modules/system/activation/bootspec.nix  |  4 +-
 .../system/activation/specialisation.nix      | 33 ++++++++++--
 nixos/tests/bootspec.nix                      | 54 +++++++++++++++++++
 3 files changed, 83 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/activation/bootspec.nix b/nixos/modules/system/activation/bootspec.nix
index 9f8c1da7359f..6e3fa4dea018 100644
--- a/nixos/modules/system/activation/bootspec.nix
+++ b/nixos/modules/system/activation/bootspec.nix
@@ -11,9 +11,7 @@
 }:
 let
   cfg = config.boot.bootspec;
-  children = lib.mapAttrs (
-    childName: childConfig: childConfig.configuration.system.build.toplevel
-  ) config.specialisation;
+  children = lib.mapAttrs (_: childConfig: childConfig.toplevel) config.specialisation;
   hasAtLeastOneInitrdSecret = lib.length (lib.attrNames config.boot.initrd.secrets) > 0;
   schemas = {
     v1 = rec {
diff --git a/nixos/modules/system/activation/specialisation.nix b/nixos/modules/system/activation/specialisation.nix
index 7acccbd724d5..cb18db37ef0d 100644
--- a/nixos/modules/system/activation/specialisation.nix
+++ b/nixos/modules/system/activation/specialisation.nix
@@ -1,7 +1,6 @@
 {
   config,
   lib,
-  pkgs,
   extendModules,
   noUserModules,
   ...
@@ -24,9 +23,7 @@ let
   # you can provide an easy way to boot the same configuration
   # as you use, but with another kernel
   # !!! fix this
-  children = mapAttrs (
-    childName: childConfig: childConfig.configuration.system.build.toplevel
-  ) config.specialisation;
+  children = mapAttrs (_: childConfig: childConfig.toplevel) config.specialisation;
 
 in
 {
@@ -63,7 +60,13 @@ in
             options.inheritParentConfig = mkOption {
               type = types.bool;
               default = true;
-              description = "Include the entire system's configuration. Set to false to make a completely differently configured system.";
+              description = ''
+                Include the entire system's configuration. Set to false to make a
+                completely differently configured system.
+
+                Only applies when `configuration` is built. It has no effect when
+                `toplevel` is set to an externally-built system.
+              '';
             };
 
             options.configuration = mkOption {
@@ -74,10 +77,30 @@ in
                 Anything you can add to a normal NixOS configuration, you can add
                 here, including imports and config values, although nested
                 specialisations will be ignored.
+
+                This is built and used as the specialisation's `toplevel` unless
+                `toplevel` is set explicitly, in which case this is ignored.
               '';
               visible = "shallow";
               inherit (extend { modules = [ ./no-clone.nix ]; }) type;
             };
+
+            options.toplevel = mkOption {
+              type = types.package;
+              default = local.config.configuration.system.build.toplevel;
+              defaultText = lib.literalExpression "config.configuration.system.build.toplevel";
+              description = ''
+                The top-level system derivation symlinked into
+                `specialisation/<name>` and whose bootspec is embedded into the
+                parent system's `boot.json`. Defaults to this specialisation's
+                built NixOS `configuration`.
+
+                Override it to point at a system built outside the NixOS module
+                system, as long as it produces an RFC-0125 bootspec
+                (a `boot.json`) of its own. When overridden, `configuration` is
+                not evaluated, so the specialisation need not be a NixOS system.
+              '';
+            };
           }
         )
       );
diff --git a/nixos/tests/bootspec.nix b/nixos/tests/bootspec.nix
index 6b8dea979008..fe2a1167933e 100644
--- a/nixos/tests/bootspec.nix
+++ b/nixos/tests/bootspec.nix
@@ -166,6 +166,60 @@ in
     '';
   };
 
+  # Check that a specialisation can boot an externally-built toplevel supplied
+  # via `specialisation.<name>.toplevel`, instead of a NixOS `configuration`.
+  specialisation-toplevel =
+    let
+      # A system built outside this machine's module system, standing in for a
+      # non-NixOS system that emits its own RFC-0125 bootspec.
+      externalSystem =
+        (pkgs.nixos {
+          fileSystems."/" = {
+            device = "/dev/sda1";
+            fsType = "ext4";
+          };
+          boot.loader.grub.enable = false;
+          boot.kernelParams = [ "external_specialisation_marker" ];
+          system.stateVersion = pkgs.lib.trivial.release;
+        }).toplevel;
+    in
+    makeTest {
+      name = "bootspec-with-specialisation-toplevel";
+      meta.maintainers = with pkgs.lib.maintainers; [ aanderse ];
+
+      nodes.machine = {
+        imports = [ standard ];
+        environment.systemPackages = [ pkgs.jq ];
+        specialisation.external.toplevel = externalSystem;
+      };
+
+      testScript = ''
+        import json
+
+        machine.start()
+        machine.wait_for_unit("multi-user.target")
+
+        machine.succeed("test -e /run/current-system/boot.json")
+        machine.succeed("test -e /run/current-system/specialisation/external/boot.json")
+
+        # The specialisation symlink points at the externally-built toplevel,
+        # not at a configuration derived from this machine.
+        target = machine.succeed("readlink -f /run/current-system/specialisation/external").strip()
+        assert target == "${externalSystem}", f"specialisation points at {target}, expected ${externalSystem}"
+
+        # The external system's bootspec is embedded into the parent boot.json.
+        sp_in_parent = json.loads(machine.succeed("jq -r '.\"org.nixos.specialisation.v1\".external' /run/current-system/boot.json"))
+        sp_in_fs = json.loads(machine.succeed("cat /run/current-system/specialisation/external/boot.json"))
+        assert sp_in_parent['org.nixos.bootspec.v1'] == sp_in_fs['org.nixos.bootspec.v1'], "Bootspecs of the same specialisation are different!"
+
+        # It really is the external system: its unique kernel param is embedded
+        # for the specialisation but absent from the parent's own bootspec.
+        parent = json.loads(machine.succeed("jq -r '.\"org.nixos.bootspec.v1\"' /run/current-system/boot.json"))
+        assert "external_specialisation_marker" in sp_in_parent['org.nixos.bootspec.v1']['kernelParams']
+        assert "external_specialisation_marker" not in parent['kernelParams']
+      '';
+    };
+
   # Check that extensions are propagated.
   extensions = makeTest {
     name = "bootspec-with-extensions";
