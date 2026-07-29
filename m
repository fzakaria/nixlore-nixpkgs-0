From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] nixos-vars: tiny var name changes (as discussed in the meeting)
Date: Wed, 29 Jul 2026 18:52:36 +0000
Message-ID: <547171.patch.7cf936e69108@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/7cf936e69108a98600db2b95593cce3ace1fbba7
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-vars/example/config/default.nix     |  2 +-
 .../by-name/ni/nixos-vars/src/nixos_vars/eval.py |  4 ++--
 .../ni/nixos-vars/src/nixos_vars/nix/jsonify.nix | 16 ++++++++--------
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/config/default.nix b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
index 20baa103a55e..b69930506d0e 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
@@ -38,7 +38,7 @@
     generators.derived = {
       backend = "age";
       dependencies = [ "example" ];
-      files.derived.local = false;
+      files.derived = { };
       script =
         pkgs:
         pkgs.writeScript "gen-derived" ''
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
index ba582ff498af..7196d141be61 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
@@ -23,7 +23,7 @@ def evaluate_config_raw(args: VarsArgs) -> Any:
         except json.decoder.JSONDecodeError as e:
             raise VarsError(f"Error parsing JSON: {e}")
     elif args.flake is not None:
-        expr = f"config: ({jsonify_source}) {{ inherit config; }}"
+        expr = f"configuration: ({jsonify_source}) {{ inherit configuration; }}"
         evalCommand = [
             "nix",
             "eval",
@@ -38,7 +38,7 @@ def evaluate_config_raw(args: VarsArgs) -> Any:
     elif args.file is not None:
         expr = f"""
 ({jsonify_source}) {{
-    config = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
+    configuration = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
 }}
 """
         evalCommand = [
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
index a0d8f50328c2..bcdcf277ba9b 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
@@ -9,7 +9,7 @@
 # Note that this is *not* a NixOS module! This will be evaluated by the vars
 # CLI.
 {
-  config,
+  configuration,
   pkgsHost ? null,
   pkgsTarget ? null,
 }:
@@ -17,8 +17,8 @@ let
   pkgsTarget' =
     if pkgsTarget != null then
       pkgsTarget
-    else if config._type or null == "configuration" then
-      config.pkgs
+    else if configuration._type or null == "configuration" then
+      configuration.pkgs
     else
       import <nixpkgs> { };
 
@@ -29,11 +29,11 @@ let
   # If the configuration has been evaluated already, simply keep it that way.
   # Otherwise, evaluate it.
   cfg =
-    if config._type or null == "configuration" then
-      config.config.vars
+    if configuration._type or null == "configuration" then
+      configuration.config.vars
     else
       (import (pkgsTarget'.path + "/nixos/lib/eval-config.nix") {
-        modules = [ config ];
+        modules = [ configuration ];
       }).config.vars;
 
   evalDeferredPackage =
@@ -55,8 +55,8 @@ let
       drv.drvPath;
 in
 # Make this call idempotent
-if config._type or null == "vars-configuration" then
-  config
+if configuration._type or null == "vars-configuration" then
+  configuration
 else
   {
     _type = "vars-configuration";
