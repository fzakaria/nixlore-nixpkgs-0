From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] nixos-vars: use the old CLI when --flake is not used
Date: Wed, 29 Jul 2026 18:52:26 +0000
Message-ID: <547171.patch.e8f627cf57d5@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/e8f627cf57d5da56e72b7d2729906165738001ec
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-vars/src/nix_vars/eval.py        | 27 ++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py
index 32b0d0b21985..4e9df4465753 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/eval.py
@@ -23,21 +23,36 @@ def evaluate_config_raw(args: VarsArgs) -> Any:
     elif args.flake is not None:
         expr = f"config: import {jsonify} {{ inherit config; }}"
         # Currently passing --impure since `jsonify` is an absolute path...
-        evalCommand = [args.flake, "--impure", "--apply", expr]
+        evalCommand = [
+            "nix",
+            "eval",
+            "--json",
+            args.flake,
+            "--impure",
+            "--apply",
+            expr,
+        ]
+
+        if args.verbose:
+            evalCommand.append("--show-trace")
     elif args.file is not None:
         expr = f"""
 import {jsonify} {{
     config = (import {args.file.resolve()}){"" if args.attr is None else f".{args.attr}"};
 }}
 """
-        evalCommand = ["--impure", "--expr", expr]
+        evalCommand = [
+            "nix-instantiate",
+            "--eval",
+            "--json",
+            "--strict",
+            "--expr",
+            expr,
+        ]
 
     try:
-        if args.verbose:
-            evalCommand.append("--show-trace")
-
         result = subprocess.run(
-            ["nix", "eval", "--json", *evalCommand],
+            evalCommand,
             capture_output=True,
             text=True,
             check=True,
