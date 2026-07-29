From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] nixos-vars: don't directly import <nixpkgs> as a fallback, thus getting around CI
Date: Wed, 29 Jul 2026 18:52:37 +0000
Message-ID: <547171.patch.e8c6629a981f@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/e8c6629a981feafcf937e0d622fc9c79dde38a79
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels "hacky" (in the sense we're doing the lookup manually), but
it's what we discussed in the meeting, so oh well...
---
 .../nixos-vars/basic-generators/default.nix   |  4 ++--
 .../tests/nixos-vars/collect-vars-scripts.nix |  4 ++--
 .../ni/nixos-vars/example/flake/flake.nix     |  2 +-
 .../ni/nixos-vars/src/nixos_vars/eval.py      | 19 ++++++++++++++++++-
 .../nixos-vars/src/nixos_vars/nix/jsonify.nix |  3 ++-
 5 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/nixos-vars/basic-generators/default.nix b/nixos/tests/nixos-vars/basic-generators/default.nix
index 5a5f0081b0be..eebba2b4d0e4 100644
--- a/nixos/tests/nixos-vars/basic-generators/default.nix
+++ b/nixos/tests/nixos-vars/basic-generators/default.nix
@@ -11,11 +11,11 @@
       system.extraDependencies = [
         (import ../collect-vars-scripts.nix {
           inherit pkgs;
-          config = ./config/config1.nix;
+          configuration = ./config/config1.nix;
         })
         (import ../collect-vars-scripts.nix {
           inherit pkgs;
-          config = ./config/config2.nix;
+          configuration = ./config/config2.nix;
         })
       ];
     };
diff --git a/nixos/tests/nixos-vars/collect-vars-scripts.nix b/nixos/tests/nixos-vars/collect-vars-scripts.nix
index 6b280ff02d61..a7ce2013ba39 100644
--- a/nixos/tests/nixos-vars/collect-vars-scripts.nix
+++ b/nixos/tests/nixos-vars/collect-vars-scripts.nix
@@ -4,11 +4,11 @@
 # This module takes a NixOS configuration, collects every vars-related
 # derivation, and returns their combined closures. Said closure can later be
 # added to `system.extraDependencies`.
-{ pkgs, config }:
+{ pkgs, configuration }:
 let
   inherit (pkgs) lib;
   evaluated = pkgs.nixos-vars.jsonify {
-    inherit config;
+    inherit configuration;
     pkgsHost = pkgs;
     pkgsTarget = pkgs;
   };
diff --git a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
index fbbdd29f6a07..16845bd3a974 100644
--- a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
@@ -15,7 +15,7 @@
       in
       pkgsHost.nixos-vars.jsonify {
         inherit pkgsHost;
-        config = inputs.self.nixosConfigurations.example;
+        configuration = inputs.self.nixosConfigurations.example;
       };
   };
 }
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
index 7196d141be61..a8133d70f451 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/eval.py
@@ -1,7 +1,8 @@
 import json
 import subprocess
+import functools
 from pathlib import Path
-from typing import Any
+from typing import Any, Optional
 from .error import VarsError
 from .args import VarsArgs
 from .config import VarsConfig
@@ -39,6 +40,7 @@ def evaluate_config_raw(args: VarsArgs) -> Any:
         expr = f"""
 ({jsonify_source}) {{
     configuration = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
+    pkgsDefault = import {nixpkgs_path()} {{}};
 }}
 """
         evalCommand = [
@@ -62,3 +64,18 @@ def evaluate_config_raw(args: VarsArgs) -> Any:
         return json.loads(result.stdout)
     except subprocess.CalledProcessError as e:
         raise VarsError(f"Error evaluating nix expression:\n{e.stderr}")
+
+
+@functools.cache
+def nixpkgs_path() -> Optional[str]:
+    try:
+        result = subprocess.run(
+            ["nix-instantiate", "--find-file", "nixpkgs"],
+            capture_output=True,
+            text=True,
+            check=True,
+        )
+
+        return result.stdout.strip()
+    except subprocess.CalledProcessError:
+        return None
diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
index bcdcf277ba9b..a4eed361f0c4 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/nix/jsonify.nix
@@ -12,6 +12,7 @@
   configuration,
   pkgsHost ? null,
   pkgsTarget ? null,
+  pkgsDefault ? null,
 }:
 let
   pkgsTarget' =
@@ -20,7 +21,7 @@ let
     else if configuration._type or null == "configuration" then
       configuration.pkgs
     else
-      import <nixpkgs> { };
+      pkgsDefault;
 
   pkgsHost' = if pkgsHost != null then pkgsHost else pkgsTarget';
 
