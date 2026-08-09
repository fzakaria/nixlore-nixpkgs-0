From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] top-level: fix package set variants inside NixOS configurations
Date: Sun, 09 Aug 2026 20:12:39 +0000
Message-ID: <550890.patch.857748c60d46@nixpkgs.nixlore.dev>
In-Reply-To: <550890@nixpkgs.nixlore.dev>
References: <550890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550890/commits/857748c60d466d1e1118dcd76b8a03ffd2b0f8c5
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgsFun` re-invokes Nixpkgs with the arguments of the current
invocation, so under NixOS it also passes on `_configDefinitions`. The
package set variants in `pkgs/top-level/variants.nix` override `config`,
and `pkgs/top-level/default.nix` rejects that combination.

As a result `pkgsRocm`, `pkgsCuda`, `pkgsChecked`, `pkgsStrict`,
`pkgsParallel`, `pkgsStructured` and `pkgsForCudaArch` failed to evaluate
inside a NixOS configuration with

    error: The `_configDefinitions` argument is an internal interface and
    must not be combined with `config`.

while the same attributes evaluated fine when Nixpkgs was imported
directly, e.g. via `nix build nixpkgs#pkgsRocm.blender`.

A caller passing `config` supplies the complete configuration for the new
package set, derived from a `config` that already contains everything
`_configDefinitions` evaluated to, so drop the definitions instead of
combining them.

Resolves #550852

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/test/config-nix-unit.nix | 42 +++++++++++++++++++++++++++++++++++
 pkgs/top-level/default.nix    | 15 ++++++++++++-
 2 files changed, 56 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/config-nix-unit.nix b/pkgs/test/config-nix-unit.nix
index cd16d5ca1c43..43d804684556 100644
--- a/pkgs/test/config-nix-unit.nix
+++ b/pkgs/test/config-nix-unit.nix
@@ -93,6 +93,48 @@ in
     expected = true;
   };
 
+  # Package set variants that override `config` must keep working when Nixpkgs
+  # was instantiated by the NixOS module, which forwards the definitions via the
+  # internal `_configDefinitions` argument.
+  # Regression test for https://github.com/NixOS/nixpkgs/issues/550852
+  testVariantOverridingConfig = {
+    expr =
+      let
+        eval = evalNixos [
+          { nixpkgs.config.allowUnfree = true; }
+          { nixpkgs.config.allowBroken = true; }
+          { nixpkgs.config.allowBroken = lib.mkForce false; }
+        ];
+      in
+      {
+        inherit (eval.pkgs.pkgsRocm.config)
+          rocmSupport
+          cudaSupport
+          allowUnfree
+          allowBroken
+          ;
+      };
+    expected = {
+      # Set by the variant itself.
+      rocmSupport = true;
+      cudaSupport = false;
+      # Inherited from the NixOS modules, with properties already resolved.
+      allowUnfree = true;
+      allowBroken = false;
+    };
+  };
+
+  # Variants that do not override `config` keep receiving the definitions, so
+  # module system properties are still resolved by the new instance.
+  testVariantInheritingConfig = {
+    expr =
+      (evalNixos [
+        { nixpkgs.config.allowUnfree = true; }
+        { nixpkgs.config.allowUnfree = lib.mkForce false; }
+      ]).pkgs.pkgsCross.aarch64-multiplatform.config.allowUnfree;
+    expected = false;
+  };
+
   # Passing both config and _configDefinitions is not allowed
   testConfigAndDefinitionsMutuallyExclusive = {
     expr =
diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
index 421f11cbca6b..82c75b8671e9 100644
--- a/pkgs/top-level/default.nix
+++ b/pkgs/top-level/default.nix
@@ -203,7 +203,20 @@ let
   # via `evalModules` is not idempotent. In other words, if you add `config` to
   # `newArgs`, expect strange very hard to debug errors! (Yes, I'm speaking from
   # experience here.)
-  nixpkgsFun = newArgs: import ./. (args // newArgs);
+  #
+  # `_configDefinitions` (only ever set by the NixOS `nixpkgs` module) and
+  # `config` are mutually exclusive, see `checked` above. A caller passing
+  # `config` supplies the complete configuration for the new package set —
+  # it is derived from the `config` variable above, which already contains
+  # everything `_configDefinitions` evaluated to — so the definitions must be
+  # dropped instead of being combined. Without this, package set variants
+  # overriding `config` (`pkgsRocm`, `pkgsCuda`, `pkgsChecked`, ...) would fail
+  # to evaluate inside a NixOS configuration.
+  nixpkgsFun =
+    newArgs:
+    import ./. (
+      (if newArgs ? config then removeAttrs args [ "_configDefinitions" ] else args) // newArgs
+    );
 
   # Partially apply some arguments for building bootstrapping stage pkgs
   # sets. Only apply arguments which no stdenv would want to override.
