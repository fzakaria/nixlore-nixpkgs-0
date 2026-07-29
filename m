From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] nixos-vars: remove generatorModule in favour of the built-in way of merging submodules
Date: Wed, 29 Jul 2026 18:51:54 +0000
Message-ID: <547171.patch.f76bf6592865@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/f76bf65928659c8be44582af5cff845a8ee252a6
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/vars.nix               | 12 ---
 .../nixos-vars/example/config/backend-age.nix | 80 ++++++++++---------
 2 files changed, 42 insertions(+), 50 deletions(-)

diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
index 85c93324ff3d..55fc3298c38e 100644
--- a/nixos/modules/security/vars.nix
+++ b/nixos/modules/security/vars.nix
@@ -88,17 +88,6 @@ let
           running (even if nixos-install has successfully completed).
         '';
 
-        generatorModule = lib.mkOption {
-          type = lib.types.deferredModule;
-          internal = true;
-          default = { };
-          description = ''
-            A module to be imported in every vars.generators.<name> submodule.
-            Can be used by backends in order to add additional per-generator
-            configuration options.
-          '';
-        };
-
         fileModule = lib.mkOption {
           type = lib.types.deferredModule;
           internal = true;
@@ -166,7 +155,6 @@ let
       backend = cfg.generatorBackends.${config.backend};
     in
     {
-      imports = lib.mapAttrsToList (_: b: b.generatorModule) cfg.generatorBackends;
       options = {
         name = lib.mkOption {
           description = ''
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
index 7b3372df7f3a..9e3d6c5bf723 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
@@ -111,6 +111,48 @@ in
     };
   };
 
+  options.vars.generators = lib.mkOption {
+    type = lib.types.attrsOf (
+      lib.types.submodule {
+        options.age = {
+          publicKeys = lib.mkOption {
+            type = lib.types.listOf lib.types.str;
+            # TODO: this will merge the lists, which is not what we want 🤔
+            default = cfg.publicKeys;
+            description = "Age public keys to encrypt to";
+          };
+
+          identity.target = lib.mkOption {
+            default = cfg.identity.target;
+
+            type = lib.types.oneOf [
+              lib.types.str
+              lib.types.path
+            ];
+
+            description = ''
+              Path to the age private key file for decryption on the target
+              machine
+            '';
+          };
+
+          identity.host = lib.mkOption {
+            default = cfg.identity.host;
+
+            type = lib.types.oneOf [
+              lib.types.str
+              lib.types.path
+            ];
+
+            description = ''
+              Path to the age private key file for decryption on the host machine
+            '';
+          };
+        };
+      }
+    );
+  };
+
   config.vars.generatorBackends.age = {
     get = pkgs: ageScript pkgs "get";
     set = pkgs: ageScript pkgs "set";
@@ -122,44 +164,6 @@ in
 
     deploy = unimplemented;
 
-    generatorModule = {
-      options.age = {
-        publicKeys = lib.mkOption {
-          type = lib.types.listOf lib.types.str;
-          # TODO: this will merge the lists, which is not what we want 🤔
-          default = cfg.publicKeys;
-          description = "Age public keys to encrypt to";
-        };
-
-        identity.target = lib.mkOption {
-          default = cfg.identity.target;
-
-          type = lib.types.oneOf [
-            lib.types.str
-            lib.types.path
-          ];
-
-          description = ''
-            Path to the age private key file for decryption on the target
-            machine
-          '';
-        };
-
-        identity.host = lib.mkOption {
-          default = cfg.identity.host;
-
-          type = lib.types.oneOf [
-            lib.types.str
-            lib.types.path
-          ];
-
-          description = ''
-            Path to the age private key file for decryption on the host machine
-          '';
-        };
-      };
-    };
-
     fileModule =
       { generator, name, ... }:
       {
