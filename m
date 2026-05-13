From: "Mutasem-mk4" <140179052+Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/artifacts: fix undeclared external options in backends
Date: Wed, 13 May 2026 02:20:56 +0000
Message-ID: <519619.patch.f75153db359b@nixpkgs.nixlore.dev>
In-Reply-To: <519619@nixpkgs.nixlore.dev>
References: <519619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519619/commits/f75153db359b24d83c32e32d4e14ed8503f18b5c
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch conditionally translates options into sops.secrets and
age.secrets using lib.optionalAttrs, checking whether those external
modules are imported via (options ? sops) and (options ? age).
This prevents the nixpkgs module evaluator from aborting strictly when
testing nixos modules against the dummy provider.
---
 .../security/artifacts/providers/agenix.nix   | 48 +++++++++++--------
 .../security/artifacts/providers/sops-nix.nix | 48 +++++++++++--------
 nixos/tests/artifacts/source-required.nix     |  1 +
 3 files changed, 55 insertions(+), 42 deletions(-)

diff --git a/nixos/modules/security/artifacts/providers/agenix.nix b/nixos/modules/security/artifacts/providers/agenix.nix
index 226bd3fdd568..b4f4dbbc5c1b 100644
--- a/nixos/modules/security/artifacts/providers/agenix.nix
+++ b/nixos/modules/security/artifacts/providers/agenix.nix
@@ -1,27 +1,33 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, options, ... }:
 
 let
   cfg = config.security.artifacts;
 in {
-  config = lib.mkIf (cfg.enable && cfg.provider == "agenix") {
-    # Translate the generic nixos-artifacts secret declarations into the
-    # agenix module's native `age.secrets.<name>` options.
-    #
-    # Each artifact secret maps 1:1 to an agenix secret.  The `source`
-    # attribute must point to the `.age` encrypted file.
+  config = lib.mkIf (cfg.enable && cfg.provider == "agenix") (lib.mkMerge [
+    {
+      assertions = [
+        {
+          assertion = options ? age;
+          message = "security.artifacts.provider is set to 'agenix', but the agenix module is not imported.";
+        }
+      ];
 
-    age.secrets = lib.mapAttrs (name: secret: {
-      file = secret.source;
-      owner = secret.owner;
-      group = secret.group;
-      mode = secret.mode;
-      path = secret.path;
-    }) cfg.secrets;
-
-    # Wire the synchronization target to agenix's activation service.
-    systemd.targets.nixos-artifacts-secrets = {
-      after = [ "agenix.service" ];
-      requires = [ "agenix.service" ];
-    };
-  };
+      # Wire the synchronization target to agenix's activation service.
+      systemd.targets.nixos-artifacts-secrets = {
+        after = [ "agenix.service" ];
+        requires = [ "agenix.service" ];
+      };
+    }
+    (lib.optionalAttrs (options ? age) {
+      # Translate the generic nixos-artifacts secret declarations into the
+      # agenix module's native `age.secrets.<name>` options.
+      age.secrets = lib.mapAttrs (name: secret: {
+        file = secret.source;
+        owner = secret.owner;
+        group = secret.group;
+        mode = secret.mode;
+        path = secret.path;
+      }) cfg.secrets;
+    })
+  ]);
 }
diff --git a/nixos/modules/security/artifacts/providers/sops-nix.nix b/nixos/modules/security/artifacts/providers/sops-nix.nix
index 9352a315884a..52d0e48ccd00 100644
--- a/nixos/modules/security/artifacts/providers/sops-nix.nix
+++ b/nixos/modules/security/artifacts/providers/sops-nix.nix
@@ -1,27 +1,33 @@
-{ config, lib, pkgs, ... }:
+{ config, lib, pkgs, options, ... }:
 
 let
   cfg = config.security.artifacts;
 in {
-  config = lib.mkIf (cfg.enable && cfg.provider == "sops-nix") {
-    # Translate the generic nixos-artifacts secret declarations into the
-    # sops-nix module's native `sops.secrets.<name>` options.
-    #
-    # Each artifact secret maps 1:1 to a sops-nix secret.  The `source`
-    # attribute provides the path to the encrypted SOPS file.
+  config = lib.mkIf (cfg.enable && cfg.provider == "sops-nix") (lib.mkMerge [
+    {
+      assertions = [
+        {
+          assertion = options ? sops;
+          message = "security.artifacts.provider is set to 'sops-nix', but the sops-nix module is not imported.";
+        }
+      ];
 
-    sops.secrets = lib.mapAttrs (name: secret: {
-      sopsFile = secret.source;
-      owner = secret.owner;
-      group = secret.group;
-      mode = secret.mode;
-      path = secret.path;
-    }) cfg.secrets;
-
-    # Wire the synchronization target to sops-nix's activation service.
-    systemd.targets.nixos-artifacts-secrets = {
-      after = [ "sops-nix.service" ];
-      requires = [ "sops-nix.service" ];
-    };
-  };
+      # Wire the synchronization target to sops-nix's activation service.
+      systemd.targets.nixos-artifacts-secrets = {
+        after = [ "sops-nix.service" ];
+        requires = [ "sops-nix.service" ];
+      };
+    }
+    (lib.optionalAttrs (options ? sops) {
+      # Translate the generic nixos-artifacts secret declarations into the
+      # sops-nix module's native `sops.secrets.<name>` options.
+      sops.secrets = lib.mapAttrs (name: secret: {
+        sopsFile = secret.source;
+        owner = secret.owner;
+        group = secret.group;
+        mode = secret.mode;
+        path = secret.path;
+      }) cfg.secrets;
+    })
+  ]);
 }
diff --git a/nixos/tests/artifacts/source-required.nix b/nixos/tests/artifacts/source-required.nix
index 8363c4d68086..1abc4bbb5b21 100644
--- a/nixos/tests/artifacts/source-required.nix
+++ b/nixos/tests/artifacts/source-required.nix
@@ -8,6 +8,7 @@ let
   eval = pkgs.lib.nixosSystem {
     modules = [
       {
+        options.sops.secrets = pkgs.lib.mkOption { type = pkgs.lib.types.attrsOf pkgs.lib.types.anything; default = {}; };
         security.artifacts.enable = true;
         security.artifacts.provider = "sops-nix";
         security.artifacts.secrets."no-source" = {
