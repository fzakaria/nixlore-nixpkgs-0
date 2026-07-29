From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] nixos-vars: Improve NixOS module nixos-vars: nixos-vars: - fix naming inconsistencies (run & script, "backendModule" not being nixos-vars: clear enough (is it a generator or a prompt backend?) etc) nixos-vars: - make jsonify idempotent nixos-vars: - make jsonify accept both target and host nixpkgs instances, reusing nixos-vars: the one the given NixOS config has been built with in case none has been nixos-vars: given
Date: Wed, 29 Jul 2026 18:51:14 +0000
Message-ID: <547171.patch.3583718c5612@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/3583718c561257a59a9bc951ea57d2db2c64a6e7
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: prescientmoon <git@moonythm.dev>
---
 pkgs/by-name/ni/nixos-vars/example/config.nix |  9 ++++
 .../by-name/ni/nixos-vars/example/default.nix |  4 +-
 .../by-name/ni/nixos-vars/src/nix/jsonify.nix | 47 ++++++++++++-------
 pkgs/by-name/ni/nixos-vars/src/nix/module.nix |  6 +--
 4 files changed, 45 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/config.nix b/pkgs/by-name/ni/nixos-vars/example/config.nix
index e69befdea9a9..cc5782e83164 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config.nix
@@ -11,5 +11,14 @@ in
       deploy = noop;
       fixup = noop; # This one's optional, but I wanted to make sure that works
     };
+
+    generators.example = {
+      files.example = { };
+      script =
+        pkgs:
+        pkgs.writeShellScript "gen-example" ''
+          echo "Hewwo!" > $out/example
+        '';
+    };
   };
 }
diff --git a/pkgs/by-name/ni/nixos-vars/example/default.nix b/pkgs/by-name/ni/nixos-vars/example/default.nix
index 029b08ccbfa0..7b27ef8fbe6b 100644
--- a/pkgs/by-name/ni/nixos-vars/example/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/default.nix
@@ -13,6 +13,6 @@ let
   };
 in
 import ../src/nix/jsonify.nix {
-  inherit (config) config;
-  inherit pkgs;
+  inherit config;
+  pkgsHost = pkgs;
 }
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
index 443f686ea742..49a5726b4f0e 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-vars/src/nix/jsonify.nix
@@ -7,9 +7,23 @@
 #
 # Note that this is *not* a NixOS module! This will be evaluated by the vars
 # CLI.
-{ config, pkgs }:
+{
+  config,
+  pkgsHost ? null,
+  pkgsTarget ? null,
+}:
 let
-  inherit (pkgs) lib;
+  pkgsHost' =
+    if pkgsHost != null then
+      pkgsHost
+    else if config._type or null == "configuration" then
+      config.pkgs
+    else
+      import <nixpkgs>;
+
+  pkgsTarget' = if pkgsTarget != null then pkgsTarget else pkgsHost';
+
+  inherit (pkgsHost') lib;
 
   # If the configuration has been evaluated already, simply keep it that way.
   # Otherwise, evaluate it. The thing is, we need a target-host-compatible copy
@@ -24,29 +38,31 @@ let
     if config._type or null == "configuration" then
       config.config.vars
     else
-      # TODO: where can we get the target nixpkgs from????
-      (import <nixpkgs/nixos/lib/eval-config.nix> {
+      (import (pkgsTarget'.path + "/nixos/lib/eval-config.nix") {
         modules = [
           ./module.nix
           config
         ];
       }).config.vars;
 
-  evalDeferredPackage = pkg: if pkg == null then null else (pkg pkgs).drvPath;
+  evalDeferredPackage = pkg: if pkg == null then null else (pkg pkgsTarget').drvPath;
 in
-{
-  prompts = {
-    backends = lib.mapAttrs (_: backend: {
-      run = evalDeferredPackage backend.run;
+# Make this call idempotent
+if config._type or null == "vars-configuration" then
+  config
+else
+  {
+    _type = "vars-configuration";
+
+    promptBackends = lib.mapAttrs (_: backend: {
+      script = evalDeferredPackage backend.script;
     }) cfg.promptBackends;
 
     prompts = lib.mapAttrs (_: prompt: {
       inherit (prompt) description type backend;
     }) cfg.prompts;
-  };
 
-  generators = {
-    backends = lib.mapAttrs (_: backend: {
+    generatorBackends = lib.mapAttrs (_: backend: {
       get = evalDeferredPackage backend.get;
       set = evalDeferredPackage backend.set;
       exists = evalDeferredPackage backend.exists;
@@ -58,10 +74,9 @@ in
 
     generators = lib.mapAttrs (_: generator: {
       inherit (generator) prompts dependencies backend;
-      script = evalDeferredPackage generator.run;
+      script = evalDeferredPackage generator.script;
       files = lib.mapAttrs (_: file: {
-        inherit (file) deploy secret;
+        inherit (file) name deploy secret;
       }) generator.files;
     }) cfg.generators;
-  };
-}
+  }
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix/module.nix b/pkgs/by-name/ni/nixos-vars/src/nix/module.nix
index 536e4d9abb6c..44174d274bbe 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix/module.nix
+++ b/pkgs/by-name/ni/nixos-vars/src/nix/module.nix
@@ -20,7 +20,7 @@ let
       default = null;
     };
 
-  backendModule = lib.types.submodule (
+  generatorBackendModule = lib.types.submodule (
     { name, ... }:
     {
       options = {
@@ -189,7 +189,7 @@ let
           default = name;
         };
 
-        run = delayedPackage ''
+        script = delayedPackage ''
           Given $1=prompt_type and $2=prompt_text, the script runs the prompt
           by the user, then saves respective value to $out.
         '';
@@ -248,7 +248,7 @@ in
         A set of backends that handle storing and retrieving generated files.
       '';
       default = { };
-      type = lib.types.attrsOf backendModule;
+      type = lib.types.attrsOf generatorBackendModule;
     };
 
     generators = lib.mkOption {
