From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] nixos-vars: do not use --impure
Date: Wed, 29 Jul 2026 18:52:28 +0000
Message-ID: <547171.patch.4d772bcba4fc@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/4d772bcba4fce1a90376fddc2489d1a66c6ab02f
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-vars/example/flake/flake.nix | 12 ++++++++----
 pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py    | 10 +++++-----
 2 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
index 31dfa3c89780..0ba23347430e 100644
--- a/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/flake/flake.nix
@@ -9,9 +9,13 @@
     };
 
     # Example of how one can override the host package set!
-    varsConfigurations.differentArch = import ../../src/nix_vars/nix/jsonify.nix {
-      config = inputs.self.nixosConfigurations.example;
-      pkgsHost = inputs.nixpkgs.legacyPackages.x86_64-linux;
-    };
+    varsConfigurations.differentArch =
+      let
+        pkgsHost = inputs.nixpkgs.legacyPackages.x86_64-linux;
+      in
+      pkgsHost.nixos-vars.jsonify {
+        inherit pkgsHost;
+        config = inputs.self.nixosConfigurations.example;
+      };
   };
 }
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py
index 4e9df4465753..133e3a9b6f14 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py
@@ -6,7 +6,9 @@ from .error import VarsError
 from .args import VarsArgs
 from .config import VarsConfig
 
-jsonify = Path(__file__).parent / "nix" / "jsonify.nix"
+jsonify_path = Path(__file__).parent / "nix" / "jsonify.nix"
+with open(jsonify_path) as f:
+    jsonify_source = f.read()
 
 
 def evaluate_config(args: VarsArgs) -> VarsConfig:
@@ -21,14 +23,12 @@ def evaluate_config_raw(args: VarsArgs) -> Any:
         except json.decoder.JSONDecodeError as e:
             raise VarsError(f"Error parsing JSON: {e}")
     elif args.flake is not None:
-        expr = f"config: import {jsonify} {{ inherit config; }}"
-        # Currently passing --impure since `jsonify` is an absolute path...
+        expr = f"config: ({jsonify_source}) {{ inherit config; }}"
         evalCommand = [
             "nix",
             "eval",
             "--json",
             args.flake,
-            "--impure",
             "--apply",
             expr,
         ]
@@ -37,7 +37,7 @@ def evaluate_config_raw(args: VarsArgs) -> Any:
             evalCommand.append("--show-trace")
     elif args.file is not None:
         expr = f"""
-import {jsonify} {{
+({jsonify_source}) {{
     config = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
 }}
 """
