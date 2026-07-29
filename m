From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] nixos-vars: do not fail on the first fixup script error
Date: Wed, 29 Jul 2026 18:52:39 +0000
Message-ID: <547171.patch.a1083c384aae@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/a1083c384aaed288aff965e5718484a2f917edd9
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead, run all of them, and print the errors at the end.
---
 .../ni/nixos-vars/src/nixos_vars/exec.py      | 45 +++++++++----------
 1 file changed, 20 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py
index 77bf08cd9a7d..81dc958851d5 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nixos_vars/exec.py
@@ -166,30 +166,6 @@ def list_secrets(
         )
 
 
-def fixup_secrets(
-    args: VarsArgs,
-    config: VarsConfig,
-    backend: VarsGeneratorBackend,
-    files: List[tuple[str, str]],
-):
-    inputLines = []
-    for generator, filename in files:
-        inputLines.append(f"{generator} {filename}")
-
-    binary = build_binary(backend.fixup)
-    try:
-        subprocess.run(
-            [binary, "\n".join(inputLines)],
-            capture_output=not args.verbose,
-            text=True,
-            check=True,
-        )
-    except subprocess.CalledProcessError as e:
-        raise VarsError(
-            f"Error running fixup script for backend '{backend.name}':\n{e.stderr}"
-        )
-
-
 def deploy_secrets(
     args: VarsArgs,
     config: VarsConfig,
@@ -295,6 +271,7 @@ def rebuild_order(
 def fixup_all(args: VarsArgs, config: VarsConfig):
     print("Running fixup scripts:")
 
+    errors = []
     for backend in config.generatorBackends.values():
         files = config.files_for_backend(backend)
 
@@ -310,4 +287,22 @@ def fixup_all(args: VarsArgs, config: VarsConfig):
         if args.dry_run:
             continue
 
-        fixup_secrets(args, config, backend, files)
+        inputLines = []
+        for generator, filename in files:
+            inputLines.append(f"{generator} {filename}")
+
+        binary = build_binary(backend.fixup)
+        try:
+            subprocess.run(
+                [binary, "\n".join(inputLines)],
+                capture_output=not args.verbose,
+                text=True,
+                check=True,
+            )
+        except subprocess.CalledProcessError as e:
+            errors.append(
+                f"Error running fixup script for backend '{backend.name}':\n{e.stderr}"
+            )
+
+    if errors:
+        raise VarsError("\n".join(errors))
