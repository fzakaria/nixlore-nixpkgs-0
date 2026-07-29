From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] nixos-vars: better `safeName` error messages & check the names on the Python side as well
Date: Wed, 29 Jul 2026 18:52:41 +0000
Message-ID: <547171.patch.44c834c3cf88@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/44c834c3cf88df9a299d23f28c8574b4a8079b6d
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/vars.nix               | 39 ++++++++++++++-----
 .../ni/nixos-vars/src/nixos_vars/config.py    | 14 +++++++
 2 files changed, 44 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
index b752ce7e4eaf..bdbaaa52f865 100644
--- a/nixos/modules/security/vars.nix
+++ b/nixos/modules/security/vars.nix
@@ -1,6 +1,27 @@
 { lib, config, ... }:
 let
-  safeName = lib.types.strMatching "[a-zA-Z0-9:_\\.-]*";
+  # A name containing only "safe" characters that we allow passing to the
+  # backends.
+  #
+  # Note that we often default options of type `safeName` to Nix attribute names.
+  # For example,
+  # ```
+  # vars.generators."foo bar" = {}
+  # ```
+  # will implicitly `vars.generators."foo bar".name = "foo bar"`. This is bad,
+  # because the error will get a confusing error coming from the wrong place.
+  # In the future, it might be worth creating a modified version of `attrsOf`
+  # that does not have this issue, although the added complexity is not worth
+  # it right now.
+  safeName =
+    of:
+    lib.types.addCheck lib.types.str (
+      s:
+      if lib.strings.match "[a-zA-Z0-9:_\\.-]*" s == null then
+        throw "Name '${toString s}' is not a valid ${of} name. Currently, only alphanumeric characters, dashes, underscores, and dots are allowed."
+      else
+        true
+    );
   cfg = config.vars;
 
   deferredPackage =
@@ -113,7 +134,7 @@ let
       options = {
         name = lib.mkOption {
           description = "name of the generated file";
-          type = safeName;
+          type = safeName "file";
           default = name;
           defaultText = "Name of the file";
         };
@@ -146,7 +167,7 @@ let
             The name of the generator.
             This name will be used to refer to the generator in other generators.
           '';
-          type = safeName;
+          type = safeName "generator";
           default = name;
           defaultText = "Name of the generator";
         };
@@ -155,7 +176,7 @@ let
           description = ''
             A list of prompts this generator will have at its disposal.
           '';
-          type = lib.types.listOf safeName;
+          type = lib.types.listOf lib.types.str;
           default = [ ];
         };
 
@@ -164,7 +185,7 @@ let
             A list of other generators this generator should be able to read the
             output(s) of.
           '';
-          type = lib.types.listOf safeName;
+          type = lib.types.listOf (safeName "generator");
           default = [ ];
         };
 
@@ -197,7 +218,7 @@ let
         '';
 
         backend = lib.mkOption {
-          type = safeName;
+          type = lib.types.str;
           description = "The backend responsible for handling this secret.";
           default = cfg.defaultGeneratorBackend;
         };
@@ -266,7 +287,7 @@ let
         };
 
         backend = lib.mkOption {
-          type = safeName;
+          type = lib.types.str;
           description = "The backend responsible for handling this prompt.";
           default = cfg.defaultPromptBackend;
         };
@@ -299,7 +320,7 @@ in
       description = ''
         The default backend to use for generators that do not specify one.
       '';
-      type = safeName;
+      type = lib.types.str;
     };
 
     promptBackends = lib.mkOption {
@@ -323,7 +344,7 @@ in
       description = ''
         The default backend to use for prompts that do not specify one.
       '';
-      type = safeName;
+      type = lib.types.str;
     };
   };
 }
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
index ecba9274464a..e2ecb7958e40 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/config.py
@@ -1,6 +1,10 @@
 from dataclasses import dataclass
 from typing import Mapping, List, Any, Set, Self, Optional
 from .error import VarsError
+import re
+
+
+safe_name_regex = re.compile("^[a-zA-Z0-9:_\\.-]*$")
 
 
 @dataclass
@@ -62,6 +66,11 @@ class VarsFile:
     local: bool
 
     def from_jsom(name: str, json: Any) -> Self:
+        if safe_name_regex.search(name) is None:
+            raise VarsError(
+                f"File '{name}' does not have a valid name. Currently, only alphanumeric characters, dashes, underscores, and dots are allowed."
+            )
+
         return VarsFile(name=name, local=json["local"])
 
 
@@ -75,6 +84,11 @@ class VarsGenerator:
     files: Mapping[str, VarsFile]
 
     def from_jsom(name: str, json: Any) -> Self:
+        if safe_name_regex.search(name) is None:
+            raise VarsError(
+                f"Generator '{name}' does not have a valid name. Currently, only alphanumeric characters, dashes, underscores, and dots are allowed."
+            )
+
         result = VarsGenerator(
             name=name,
             backend=json["backend"],
