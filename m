From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pkgs/test: check nixpkgs.config at evaluation time
Date: Sun, 09 Aug 2026 22:04:21 +0000
Message-ID: <550916.patch.b170318c79a3@nixpkgs.nixlore.dev>
In-Reply-To: <550916@nixpkgs.nixlore.dev>
References: <550916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550916/commits/b170318c79a36a679dcc916ab5ddf2f7d136ad53
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixpkgs.config` suite ran under nix-unit, which needs the Nixpkgs
tree inside its sandbox. Handing that tree over with `builtins.path` makes
it a build input, so `tests.config-nix-unit` changed hash whenever any file
in Nixpkgs changed, and was rebuilt by every `nixpkgs-review` invocation
and every CI run, whatever the change actually touched. The build is not
cheap either: it copies the tree into the store, then re-evaluates Nixpkgs
from scratch, in a fresh process, once per case.

Almost none of these assertions need a build. Move every case that can be
asserted on a value into `pkgs/test/config.nix`, the file
`pkgs/top-level/config.nix` already names as its tests. Following
`pkgs/test/top-level`, each case asserts during evaluation and then builds
`pkgs.emptyFile`, so the assertions still run -- computing the attribute's
derivation path forces them -- while nothing is copied and nothing is
built.

The rest cannot follow: `builtins.tryEval` reports only whether an
evaluation failed, never why, so matching the text of a conflict error
still needs a runner. Trim `config-nix-unit.nix` to those cases, and add
one asserting that a conflicting `nixpkgs.config` definition is reported
against the NixOS module which made it, that being what forwarding the
definitions unevaluated buys.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/test/config-nix-unit.nix | 174 ++++++----------------------------
 pkgs/test/config.nix          | 106 +++++++++++++++++++++
 2 files changed, 134 insertions(+), 146 deletions(-)

diff --git a/pkgs/test/config-nix-unit.nix b/pkgs/test/config-nix-unit.nix
index b956877a69ff..214172ee2124 100644
--- a/pkgs/test/config-nix-unit.nix
+++ b/pkgs/test/config-nix-unit.nix
@@ -1,4 +1,9 @@
-# Tests for nixpkgs config forwarding from NixOS modules.
+# Tests for `nixpkgs.config` that inspect evaluation *error messages*.
+#
+# Everything that can be asserted on a value lives in `pkgs/test/config.nix`,
+# where it runs at evaluation time and costs no build. These cases remain here
+# because `builtins.tryEval` reports only whether an evaluation failed, never
+# why, so the message can only be matched by a runner such as nix-unit.
 #
 # Run with:
 #   nix-unit pkgs/test/config-nix-unit.nix
@@ -12,156 +17,14 @@
 let
   lib = pkgs.lib;
 
-  # Test helper
-  evalNixos =
-    modules:
-    import (nixpkgsPath + "/nixos/lib/eval-config.nix") {
-      modules = [ { nixpkgs.hostPlatform = "x86_64-linux"; } ] ++ modules;
-    };
+  located = file: modules: map (lib.modules.setDefaultModuleLocation file) modules;
 in
 {
-  # Basic: a single config option is forwarded correctly.
-  testSingleConfigOption = {
-    expr = (evalNixos [ { nixpkgs.config.allowUnfree = true; } ]).config.nixpkgs.config.allowUnfree;
-    expected = true;
-  };
-
-  # Multiple config definitions from separate modules are merged.
-  testMultipleModulesMerge = {
-    expr =
-      let
-        eval = evalNixos [
-          { nixpkgs.config.allowUnfree = true; }
-          { nixpkgs.config.allowBroken = true; }
-        ];
-      in
-      {
-        inherit (eval.config.nixpkgs.config) allowUnfree allowBroken;
-      };
-    expected = {
-      allowUnfree = true;
-      allowBroken = true;
-    };
-  };
-
-  # mkForce works. Also covers other properties
-  testMkForce = {
-    expr =
-      (evalNixos [
-        { nixpkgs.config.allowUnfree = true; }
-        { nixpkgs.config.allowUnfree = lib.mkForce false; }
-      ]).config.nixpkgs.config.allowUnfree;
-    expected = false;
-  };
-
-  testDefaults = {
-    expr = (evalNixos [ ]).config.nixpkgs.config.allowUnfree;
-    expected = false;
-  };
-
-  # Standalone nixpkgs (i.e. import <nixpkgs> { ... })
-  testStandaloneConfig = {
-    expr = (import nixpkgsPath { config.allowUnfree = true; }).config.allowUnfree;
-    expected = true;
-  };
-
-  # Standalone nixpkgs with a function (i.e. import <nixpkgs> ({pkgs, lib, ...}: { ... })
-  testStandaloneConfigFunctionPkgs = {
-    expr =
-      (import nixpkgsPath {
-        config =
-          { pkgs, lib, ... }:
-          {
-            allowUnfree = lib.isAttrs pkgs;
-          };
-      }).config.allowUnfree;
-    expected = true;
-  };
-
-  # NixOS module sets nixpkgs.config as a function
-  testNixosConfigFunction = {
-    expr =
-      (evalNixos [
-        {
-          nixpkgs.config =
-            { lib, ... }:
-            {
-              allowUnfree = lib.isFunction lib.id;
-            };
-        }
-      ]).config.nixpkgs.config.allowUnfree;
-    expected = true;
-  };
-
-  # Package set variants that override `config` must keep working when Nixpkgs
-  # was instantiated by the NixOS module, which forwards the definitions via the
-  # internal `_configDefinitions` argument.
-  # Regression test for https://github.com/NixOS/nixpkgs/issues/550852
-  testVariantOverridingConfig = {
-    expr =
-      let
-        eval = evalNixos [
-          { nixpkgs.config.allowUnfree = true; }
-          { nixpkgs.config.allowBroken = true; }
-          { nixpkgs.config.allowBroken = lib.mkForce false; }
-        ];
-      in
-      {
-        inherit (eval.pkgs.pkgsRocm.config)
-          rocmSupport
-          cudaSupport
-          allowUnfree
-          allowBroken
-          ;
-      };
-    expected = {
-      # Set by the variant itself.
-      rocmSupport = true;
-      cudaSupport = false;
-      # Inherited from the NixOS modules, with properties already resolved.
-      allowUnfree = true;
-      allowBroken = false;
-    };
-  };
-
-  # Variants that do not override `config` keep receiving the definitions, so
-  # module system properties are still resolved by the new instance.
-  testVariantInheritingConfig = {
-    expr =
-      (evalNixos [
-        { nixpkgs.config.allowUnfree = true; }
-        { nixpkgs.config.allowUnfree = lib.mkForce false; }
-      ]).pkgs.pkgsCross.aarch64-multiplatform.config.allowUnfree;
-    expected = false;
-  };
-
-  # `config` also accepts a list of modules, which is how the NixOS module
-  # forwards its definitions. Merging and properties work across them.
-  testStandaloneConfigModules = {
-    expr =
-      let
-        pkgs' = import nixpkgsPath {
-          config = [
-            { allowUnfree = true; }
-            { allowBroken = true; }
-            { allowBroken = lib.mkForce false; }
-          ];
-        };
-      in
-      {
-        inherit (pkgs'.config) allowUnfree allowBroken;
-      };
-    expected = {
-      allowUnfree = true;
-      allowBroken = false;
-    };
-  };
-
-  # Module locations are preserved, so conflicts point at the defining file.
+  # Nixpkgs reports the file a conflicting `config` definition came from.
   testConfigModuleLocations = {
     expr =
       (import nixpkgsPath {
-        config = map (lib.modules.setDefaultModuleLocation "some-file.nix") [
+        config = located "some-file.nix" [
           { fetchedSourceNameDefault = "versioned"; }
           { fetchedSourceNameDefault = "full"; }
         ];
@@ -171,4 +34,23 @@ in
       msg = ".*some-file.nix.*";
     };
   };
+
+  # The NixOS module forwards definitions unevaluated, so a conflict points at
+  # the NixOS module that defined it rather than at Nixpkgs internals.
+  testNixosConfigConflictLocation = {
+    expr =
+      (import (nixpkgsPath + "/nixos/lib/eval-config.nix") {
+        modules = [
+          { nixpkgs.hostPlatform = "x86_64-linux"; }
+        ]
+        ++ located "my-nixos-module.nix" [
+          { nixpkgs.config.fetchedSourceNameDefault = "versioned"; }
+          { nixpkgs.config.fetchedSourceNameDefault = "full"; }
+        ];
+      }).pkgs.config.fetchedSourceNameDefault;
+    expectedError = {
+      type = "ThrownError";
+      msg = ".*my-nixos-module.nix.*";
+    };
+  };
 }
diff --git a/pkgs/test/config.nix b/pkgs/test/config.nix
index 41f4449a808c..570c76282a26 100644
--- a/pkgs/test/config.nix
+++ b/pkgs/test/config.nix
@@ -4,8 +4,114 @@
   pkgs,
   ...
 }:
+let
+  nixpkgsFun = import ../top-level;
+
+  evalNixos =
+    modules:
+    import ../../nixos/lib/eval-config.nix {
+      modules = [ { nixpkgs.hostPlatform = "x86_64-linux"; } ] ++ modules;
+    };
+
+  localSystem = {
+    system = "x86_64-linux";
+  };
+in
 lib.recurseIntoAttrs {
 
+  # `nixpkgs.config` is merged by the module system, so definitions from
+  # separate modules combine and properties such as `mkForce` are resolved.
+  # The result reaches every package set variant, including the ones that
+  # override `config` themselves.
+  # Regression test for https://github.com/NixOS/nixpkgs/issues/550852
+  fromNixosModules =
+    let
+      nixosPkgs =
+        (evalNixos [
+          {
+            nixpkgs.config.allowUnfree = true;
+            nixpkgs.config.allowBroken = true;
+          }
+          { nixpkgs.config.allowBroken = lib.mkForce false; }
+        ]).pkgs;
+      cross = nixosPkgs.pkgsCross.aarch64-multiplatform;
+    in
+    assert nixosPkgs.config.allowUnfree;
+    assert !nixosPkgs.config.allowBroken;
+    # Variants overriding `config` keep the definitions and apply their own.
+    assert nixosPkgs.pkgsRocm.config.rocmSupport;
+    assert !nixosPkgs.pkgsRocm.config.cudaSupport;
+    assert nixosPkgs.pkgsRocm.config.allowUnfree;
+    assert !nixosPkgs.pkgsRocm.config.allowBroken;
+    # Variants not overriding `config` resolve the definitions themselves.
+    assert cross.config.allowUnfree;
+    assert !cross.config.allowBroken;
+    pkgs.emptyFile;
+
+  # `nixpkgs.config` may also be written as a module function, and options
+  # nobody defined keep the defaults declared in `pkgs/top-level/config.nix`.
+  fromNixosModuleFunction =
+    let
+      nixosPkgs =
+        (evalNixos [
+          {
+            nixpkgs.config =
+              { lib, ... }:
+              {
+                allowBroken = lib.isFunction lib.id;
+              };
+          }
+        ]).pkgs;
+    in
+    assert nixosPkgs.config.allowBroken;
+    assert !nixosPkgs.config.allowUnfree;
+    pkgs.emptyFile;
+
+  # Standalone, `config` accepts an attribute set, a function returning one,
+  # or a list of modules. The NixOS module uses the last form to forward its
+  # definitions unevaluated.
+  configForms =
+    let
+      fromAttrs = nixpkgsFun {
+        inherit localSystem;
+        config.allowUnfree = true;
+      };
+      fromFunction = nixpkgsFun {
+        inherit localSystem;
+        config =
+          { lib, pkgs }:
+          {
+            allowUnfree = lib.isAttrs pkgs;
+          };
+      };
+      fromModules = nixpkgsFun {
+        inherit localSystem;
+        config = [
+          { allowUnfree = true; }
+          { allowBroken = true; }
+          { allowBroken = lib.mkForce false; }
+        ];
+      };
+      conflicting = nixpkgsFun {
+        inherit localSystem;
+        config = [
+          { fetchedSourceNameDefault = "versioned"; }
+          { fetchedSourceNameDefault = "full"; }
+        ];
+      };
+      defaults = nixpkgsFun { inherit localSystem; };
+    in
+    assert fromAttrs.config.allowUnfree;
+    assert fromFunction.config.allowUnfree;
+    assert fromModules.config.allowUnfree;
+    assert !fromModules.config.allowBroken;
+    assert !defaults.config.allowUnfree;
+    # Conflicting definitions of a `uniq` option must fail loudly rather than
+    # silently picking one of them. The error text is checked in
+    # `ci/config-nix-unit`, which `builtins.tryEval` cannot do.
+    assert !(builtins.tryEval conflicting.config.fetchedSourceNameDefault).success;
+    pkgs.emptyFile;
+
   # https://github.com/NixOS/nixpkgs/issues/175196
   # This test has since been simplified to test the recursion without
   # the fluff to make it look like a real-world example.
