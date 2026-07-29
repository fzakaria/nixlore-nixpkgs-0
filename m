From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] nixos-vars: allow mutating names in the NixOS module (instead of always using the attribute names)
Date: Wed, 29 Jul 2026 18:52:38 +0000
Message-ID: <547171.patch.9d063ee6c4d8@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/9d063ee6c4d8c2549e63221ed9ded26cb30ef1f1
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/vars.nix               | 10 +--
 .../basic-generators/config/config2.nix       |  3 +-
 .../nixos-vars/src/nixos_vars/nix/jsonify.nix | 63 ++++++++++++-------
 3 files changed, 47 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
index 50d99aa92ca2..b752ce7e4eaf 100644
--- a/nixos/modules/security/vars.nix
+++ b/nixos/modules/security/vars.nix
@@ -27,7 +27,6 @@ let
         name = lib.mkOption {
           description = "The name of the backend.";
           type = lib.types.str;
-          readOnly = true;
           default = name;
         };
 
@@ -115,7 +114,6 @@ let
         name = lib.mkOption {
           description = "name of the generated file";
           type = safeName;
-          readOnly = true;
           default = name;
           defaultText = "Name of the file";
         };
@@ -149,7 +147,6 @@ let
             This name will be used to refer to the generator in other generators.
           '';
           type = safeName;
-          readOnly = true;
           default = name;
           defaultText = "Name of the generator";
         };
@@ -215,7 +212,6 @@ let
         name = lib.mkOption {
           description = "The name of the backend.";
           type = lib.types.str;
-          readOnly = true;
           default = name;
         };
 
@@ -232,6 +228,12 @@ let
     { name, ... }:
     {
       options = {
+        name = lib.mkOption {
+          description = "The name generators can use to refer to this prompt.";
+          type = lib.types.str;
+          default = name;
+        };
+
         label = lib.mkOption {
           description = "The label to attach to the prompt.";
           type = lib.types.str;
diff --git a/nixos/tests/nixos-vars/basic-generators/config/config2.nix b/nixos/tests/nixos-vars/basic-generators/config/config2.nix
index e3325b1f7a43..9ca000b01c96 100644
--- a/nixos/tests/nixos-vars/basic-generators/config/config2.nix
+++ b/nixos/tests/nixos-vars/basic-generators/config/config2.nix
@@ -8,7 +8,8 @@
   vars = {
     prompts.example.description = "Your name";
 
-    generators.example = {
+    generators."different attribute name" = {
+      name = "example"; # This should be used instead!
       prompts = [ "example" ];
       files.example = { };
       script =
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
index a4eed361f0c4..2697aaa19d3d 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
@@ -62,35 +62,50 @@ else
   {
     _type = "vars-configuration";
 
-    promptBackends = lib.mapAttrs (_: backend: {
-      script = evalDeferredPackage backend.script;
+    promptBackends = lib.mapAttrs' (_: backend: {
+      inherit (backend) name;
+      value = {
+        script = evalDeferredPackage backend.script;
+      };
     }) cfg.promptBackends;
 
-    prompts = lib.mapAttrs (_: prompt: {
-      inherit (prompt)
-        label
-        description
-        type
-        backend
-        ;
+    prompts = lib.mapAttrs' (_: prompt: {
+      inherit (prompt) name;
+      value = {
+        inherit (prompt)
+          label
+          description
+          type
+          backend
+          ;
+      };
     }) cfg.prompts;
 
-    generatorBackends = lib.mapAttrs (_: backend: {
-      get = evalDeferredPackage backend.get;
-      set = evalDeferredPackage backend.set;
-      exists = evalDeferredPackage backend.exists;
-      delete = evalDeferredPackage backend.delete;
-      list = evalDeferredPackage backend.list;
-      fixup = evalDeferredPackage backend.fixup;
-      deploy.local = evalDeferredPackage backend.deploy.local;
-      deploy.remote = evalDeferredPackage backend.deploy.remote;
+    generatorBackends = lib.mapAttrs' (_: backend: {
+      inherit (backend) name;
+      value = {
+        get = evalDeferredPackage backend.get;
+        set = evalDeferredPackage backend.set;
+        exists = evalDeferredPackage backend.exists;
+        delete = evalDeferredPackage backend.delete;
+        list = evalDeferredPackage backend.list;
+        fixup = evalDeferredPackage backend.fixup;
+        deploy.local = evalDeferredPackage backend.deploy.local;
+        deploy.remote = evalDeferredPackage backend.deploy.remote;
+      };
     }) cfg.generatorBackends;
 
-    generators = lib.mapAttrs (_: generator: {
-      inherit (generator) prompts dependencies backend;
-      script = evalDeferredPackage generator.script;
-      files = lib.mapAttrs (_: file: {
-        inherit (file) name local;
-      }) generator.files;
+    generators = lib.mapAttrs' (_: generator: {
+      inherit (generator) name;
+      value = {
+        inherit (generator) prompts dependencies backend;
+        script = evalDeferredPackage generator.script;
+        files = lib.mapAttrs' (_: file: {
+          inherit (file) name;
+          value = {
+            inherit (file) local;
+          };
+        }) generator.files;
+      };
     }) cfg.generators;
   }
