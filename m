From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/testing: move sshBackdoor to run.nix
Date: Wed, 24 Sep 2025 10:37:09 +0000
Message-ID: <445762.patch.7c1d02505b84@nixpkgs.nixlore.dev>
In-Reply-To: <445762@nixpkgs.nixlore.dev>
References: <445762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445762/commits/7c1d02505b84fc2b7d7a77930963a74ed737e67e
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Better seperation of concerns. nodes.nix so far didn't have any
knowledge about the test driver. This way we can reuse nodes.nix in
alternative test drivers.
---
 nixos/lib/testing/nodes.nix | 58 +----------------------------------
 nixos/lib/testing/run.nix   | 61 ++++++++++++++++++++++++++++++++++++-
 2 files changed, 61 insertions(+), 58 deletions(-)

diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index 1f562a5f4f26..4ef8b551f5da 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -12,12 +12,9 @@ let
     literalExpression
     literalMD
     mapAttrs
-    mkDefault
     mkIf
     mkMerge
     mkOption
-    mkForce
-    optional
     optionalAttrs
     types
     ;
@@ -52,7 +49,7 @@ let
         _module.args.nodes = config.nodesCompat;
       }
       (
-        { config, ... }:
+        { ... }:
         {
           virtualisation.qemu.package = testModuleArgs.config.qemu.package;
           virtualisation.host.pkgs = hostPkgs;
@@ -82,31 +79,6 @@ in
 {
 
   options = {
-    sshBackdoor = {
-      enable = mkOption {
-        default = config.enableDebugHook;
-        defaultText = lib.literalExpression "config.enableDebugHook";
-        type = types.bool;
-        description = "Whether to turn on the VSOCK-based access to all VMs. This provides an unauthenticated access intended for debugging.";
-      };
-      vsockOffset = mkOption {
-        default = 2;
-        type = types.ints.between 2 4294967296;
-        description = ''
-          This field is only relevant when multiple users run the (interactive)
-          driver outside the sandbox and with the SSH backdoor activated.
-          The typical symptom for this being a problem are error messages like this:
-          `vhost-vsock: unable to set guest cid: Address already in use`
-
-          This option allows to assign an offset to each vsock number to
-          resolve this.
-
-          This is a 32bit number. The lowest possible vsock number is `3`
-          (i.e. with the lowest node number being `1`, this is 2+1).
-        '';
-      };
-    };
-
     node.type = mkOption {
       type = types.raw;
       default = baseOS.type;
@@ -202,40 +174,12 @@ in
 
     passthru.nodes = config.nodesCompat;
 
-    extraDriverArgs = mkIf config.sshBackdoor.enable [
-      "--dump-vsocks=${toString config.sshBackdoor.vsockOffset}"
-    ];
-
     defaults = mkMerge [
       (mkIf config.node.pkgsReadOnly {
         nixpkgs.pkgs = config.node.pkgs;
         imports = [ ../../modules/misc/nixpkgs/read-only.nix ];
       })
-      (mkIf config.sshBackdoor.enable (
-        let
-          inherit (config.sshBackdoor) vsockOffset;
-        in
-        { config, ... }:
-        {
-          services.openssh = {
-            enable = true;
-            settings = {
-              PermitRootLogin = "yes";
-              PermitEmptyPasswords = "yes";
-            };
-          };
 
-          security.pam.services.sshd = {
-            allowNullPassword = true;
-          };
-
-          virtualisation.qemu.options = [
-            "-device vhost-vsock-pci,guest-cid=${
-              toString (config.virtualisation.test.nodeNumber + vsockOffset)
-            }"
-          ];
-        }
-      ))
     ];
 
     # Docs: nixos/doc/manual/development/writing-nixos-tests.section.md
diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index e34e585241be..fe8a3b366db0 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -6,7 +6,12 @@
   ...
 }:
 let
-  inherit (lib) types mkOption;
+  inherit (lib)
+    types
+    mkOption
+    mkIf
+    literalExpression
+    ;
   inherit (hostPkgs.stdenv.hostPlatform) isDarwin isLinux;
 
   # TODO (lib): Also use lib equivalent in nodes.nix
@@ -30,6 +35,31 @@ let
 in
 {
   options = {
+    sshBackdoor = {
+      enable = mkOption {
+        default = config.enableDebugHook;
+        defaultText = literalExpression "config.enableDebugHook";
+        type = types.bool;
+        description = "Whether to turn on the VSOCK-based access to all VMs. This provides an unauthenticated access intended for debugging.";
+      };
+      vsockOffset = mkOption {
+        default = 2;
+        type = types.ints.between 2 4294967296;
+        description = ''
+          This field is only relevant when multiple users run the (interactive)
+          driver outside the sandbox and with the SSH backdoor activated.
+          The typical symptom for this being a problem are error messages like this:
+          `vhost-vsock: unable to set guest cid: Address already in use`
+
+          This option allows to assign an offset to each vsock number to
+          resolve this.
+
+          This is a 32bit number. The lowest possible vsock number is `3`
+          (i.e. with the lowest node number being `1`, this is 2+1).
+        '';
+      };
+    };
+
     passthru = mkOption {
       type = types.lazyAttrsOf types.raw;
       description = ''
@@ -80,6 +110,35 @@ in
   };
 
   config = {
+    extraDriverArgs = mkIf config.sshBackdoor.enable [
+      "--dump-vsocks=${toString config.sshBackdoor.vsockOffset}"
+    ];
+
+    defaults = mkIf config.sshBackdoor.enable (
+      let
+        inherit (config.sshBackdoor) vsockOffset;
+      in
+      { config, ... }:
+      {
+        services.openssh = {
+          enable = true;
+          settings = {
+            PermitRootLogin = "yes";
+            PermitEmptyPasswords = "yes";
+          };
+        };
+
+        security.pam.services.sshd = {
+          allowNullPassword = true;
+        };
+
+        virtualisation.qemu.options = [
+          "-device vhost-vsock-pci,guest-cid=${
+            toString (config.virtualisation.test.nodeNumber + vsockOffset)
+          }"
+        ];
+      }
+    );
     rawTestDerivation = hostPkgs.stdenv.mkDerivation config.rawTestDerivationArg;
     rawTestDerivationArg =
       finalAttrs:
