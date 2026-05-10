From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: fix eval with noUserModules
Date: Sun, 10 May 2026 01:13:01 +0000
Message-ID: <518544.patch.68e2e2bde301@nixpkgs.nixlore.dev>
In-Reply-To: <518544@nixpkgs.nixlore.dev>
References: <518544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518544/commits/68e2e2bde3015a036b0dd09bbd0c20dfe64fe048
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When "non-user" modules are not placed in baseModules or
extraModules (arguments of eval-config.nix), noUserModules.evalModules
breaks if the options defined in those modules are consumed. In order
to restore noUserModules functionality for NixOS VM (and now nspawn)
tests, the modules implementing test behavior are moved to baseModules.
---
 nixos/lib/testing/nixos-test-base.nix         |   1 +
 nixos/lib/testing/nodes.nix                   | 167 +++++++++---------
 .../nspawn-container/default.nix              |   2 -
 nixos/modules/virtualisation/qemu-vm.nix      |   1 -
 4 files changed, 85 insertions(+), 86 deletions(-)

diff --git a/nixos/lib/testing/nixos-test-base.nix b/nixos/lib/testing/nixos-test-base.nix
index 6b518e39ac11..5e4fe23f3b5e 100644
--- a/nixos/lib/testing/nixos-test-base.nix
+++ b/nixos/lib/testing/nixos-test-base.nix
@@ -8,6 +8,7 @@ in
 {
   imports = [
     ../../modules/testing/test-instrumentation.nix # !!! should only get added for automated test runs
+    ../../modules/virtualisation/guest-networking-options.nix
     {
       key = "no-manual";
       documentation.nixos.enable = false;
diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index dfd7a7278277..f83f268c88b3 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -37,93 +37,94 @@ let
       in
       hostToGuest.${hostPlatform.system} or (throw message);
 
-  baseOS = import ../eval-config.nix {
-    inherit lib;
-    system = null; # use modularly defined system
-    inherit (config.node) specialArgs;
-    modules = [ config.defaults ];
-    baseModules = (import ../../modules/module-list.nix) ++ [
-      ./nixos-test-base.nix
-      {
-        key = "nodes";
-        _module.args = {
-          inherit (config) containers;
-          nodes = config.nodesCompat;
-        };
-      }
-      (
-        { options, ... }:
-        {
-          key = "nodes.nix-pkgs";
-          config = optionalAttrs (!config.node.pkgsReadOnly) (
-            mkIf (!options.nixpkgs.pkgs.isDefined) {
-              # TODO: switch to nixpkgs.hostPlatform and make sure containers-imperative test still evaluates.
-              nixpkgs.system = guestSystem;
+  baseOS =
+    extraBaseModules:
+    import ../eval-config.nix {
+      inherit lib;
+      system = null; # use modularly defined system
+      inherit (config.node) specialArgs;
+      modules = [ config.defaults ];
+      baseModules =
+        (import ../../modules/module-list.nix)
+        ++ [
+          ./nixos-test-base.nix
+          {
+            key = "nodes";
+            _module.args = {
+              inherit (config) containers;
+              nodes = config.nodesCompat;
+            };
+          }
+          (
+            { options, ... }:
+            {
+              key = "nodes.nix-pkgs";
+              config = optionalAttrs (!config.node.pkgsReadOnly) (
+                mkIf (!options.nixpkgs.pkgs.isDefined) {
+                  # TODO: switch to nixpkgs.hostPlatform and make sure containers-imperative test still evaluates.
+                  nixpkgs.system = guestSystem;
+                }
+              );
             }
-          );
-        }
-      )
-      testModuleArgs.config.extraBaseModules
-    ];
-  };
-  baseQemuOS = baseOS.extendModules {
-    modules = [
-      ../../modules/virtualisation/qemu-vm.nix
-      config.nodeDefaults
+          )
+          testModuleArgs.config.extraBaseModules
+        ]
+        ++ extraBaseModules;
+    };
+  baseQemuOS = baseOS [
+    ../../modules/virtualisation/qemu-vm.nix
+    testModuleArgs.config.extraBaseNodeModules
+    config.nodeDefaults
+    {
+      key = "base-qemu";
+      virtualisation.qemu = {
+        inherit (testModuleArgs.config.qemu) package forceAccel;
+      };
+      virtualisation.host.pkgs = hostPkgs;
+    }
+  ];
+  baseNspawnOS = baseOS [
+    ../../modules/virtualisation/nspawn-container
+    config.containerDefaults
+    (
+      { pkgs, ... }:
       {
-        key = "base-qemu";
-        virtualisation.qemu = {
-          inherit (testModuleArgs.config.qemu) package forceAccel;
+        key = "base-nspawn";
+
+        # PAM requires setuid and doesn't work in the build sandbox.
+        # https://github.com/NixOS/nix/blob/959c244a1265f4048390f3ad21679219d7b27a99/src/libstore/unix/build/linux-derivation-builder.cc#L63
+        services.openssh.settings.UsePAM = false;
+
+        # Networking for tests is statically configured by default.
+        # dhcpcd times out after blocking for a long time, which slows down tests.
+        # See https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2867570799
+        networking.useDHCP = lib.mkDefault false;
+
+        # Disable Info manual directory generation to prevent build failures.
+        #
+        # Context: 'install-info' (from texinfo) is triggered during system-path
+        # generation to index manuals, but it requires 'gzip' in the $PATH to
+        # decompress them.
+        # When 'networking.useDHCP' is set to false, transitive dependencies
+        # (like dhcpcd or other network tools) that normally pull 'gzip' into
+        # the system environment are removed. This leaves 'install-info'
+        # stranded without 'gzip', causing the 'system-path' derivation to fail.
+        # Since nspawn containers are typically minimal, disabling 'info'
+        # is a cleaner fix than explicitly adding 'gzip' to systemPackages.
+        documentation.info.enable = lib.mkDefault false;
+
+        # Gross, insecure hack to make login work. See above.
+        security.pam.services.login = {
+          text = ''
+            auth sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
+            account sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
+            password sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
+            session sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
+          '';
         };
-        virtualisation.host.pkgs = hostPkgs;
       }
-      testModuleArgs.config.extraBaseNodeModules
-    ];
-  };
-  baseNspawnOS = baseOS.extendModules {
-    modules = [
-      ../../modules/virtualisation/nspawn-container
-      config.containerDefaults
-      (
-        { pkgs, ... }:
-        {
-          key = "base-nspawn";
-
-          # PAM requires setuid and doesn't work in the build sandbox.
-          # https://github.com/NixOS/nix/blob/959c244a1265f4048390f3ad21679219d7b27a99/src/libstore/unix/build/linux-derivation-builder.cc#L63
-          services.openssh.settings.UsePAM = false;
-
-          # Networking for tests is statically configured by default.
-          # dhcpcd times out after blocking for a long time, which slows down tests.
-          # See https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2867570799
-          networking.useDHCP = lib.mkDefault false;
-
-          # Disable Info manual directory generation to prevent build failures.
-          #
-          # Context: 'install-info' (from texinfo) is triggered during system-path
-          # generation to index manuals, but it requires 'gzip' in the $PATH to
-          # decompress them.
-          # When 'networking.useDHCP' is set to false, transitive dependencies
-          # (like dhcpcd or other network tools) that normally pull 'gzip' into
-          # the system environment are removed. This leaves 'install-info'
-          # stranded without 'gzip', causing the 'system-path' derivation to fail.
-          # Since nspawn containers are typically minimal, disabling 'info'
-          # is a cleaner fix than explicitly adding 'gzip' to systemPackages.
-          documentation.info.enable = lib.mkDefault false;
-
-          # Gross, insecure hack to make login work. See above.
-          security.pam.services.login = {
-            text = ''
-              auth sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
-              account sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
-              password sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
-              session sufficient ${pkgs.linux-pam}/lib/security/pam_permit.so
-            '';
-          };
-        }
-      )
-    ];
-  };
+    )
+  ];
 
   # TODO (lib): Dedup with run.nix, add to lib/options.nix
   mkOneUp = opt: f: lib.mkOverride (opt.highestPrio - 1) (f opt.value);
diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
index f56167ca0b07..e1fdab1a6f1c 100644
--- a/nixos/modules/virtualisation/nspawn-container/default.nix
+++ b/nixos/modules/virtualisation/nspawn-container/default.nix
@@ -21,8 +21,6 @@ let
   cfg = config.virtualisation;
 in
 {
-  imports = [ ../guest-networking-options.nix ];
-
   options = {
 
     virtualisation.cmdline = lib.mkOption {
diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index b58cdd8ac5f7..01d0c6cca8c8 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -399,7 +399,6 @@ in
   imports = [
     ../profiles/qemu-guest.nix
     ./disk-size-option.nix
-    ./guest-networking-options.nix
     (mkRenamedOptionModule
       [
         "virtualisation"
