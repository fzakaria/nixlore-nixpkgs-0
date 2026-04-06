From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.equals: hardcode function attr names
Date: Mon, 06 Apr 2026 22:00:36 +0000
Message-ID: <507394.patch.a15227f45e27@nixpkgs.nixlore.dev>
In-Reply-To: <507394@nixpkgs.nixlore.dev>
References: <507394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507394/commits/a15227f45e27bbdd4a24e3c1eda3df569efa29e6
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elaborated systems have a fixed set of function-valued attrs:
canExecute, emulator, emulatorAvailable, isCompatible,
staticEmulatorAvailable. Listing them explicitly in removeFunctions
avoids iterating over all attr names and testing each with isFunction.

A test in lib/tests/systems.nix asserts the list stays in sync.

Repro:

  EXPR='let pkgs = import ./. { localSystem = "x86_64-linux"; crossSystem = "aarch64-linux"; }; in (pkgs.python3.withPackages (ps: [ ps.requests ])).drvPath'
  NIX_SHOW_STATS=1 nix-instantiate --eval -E "$EXPR"

drvPath byte-exact (mb82vdkqafg9i8x0makrgxw8xcc4y8lz both ways).

Before:

  nrFunctionCalls: 651343
  nrPrimOpCalls: 404173
  nrLookups: 448195
  nrThunks: 2018744
  values: 5061740
  gc totalBytes: 320504688

After:

  nrFunctionCalls: 602961
  nrPrimOpCalls: 354971
  nrLookups: 350613
  nrThunks: 1969129
  values: 5011927
  gc totalBytes: 318344896
---
 lib/systems/default.nix | 15 ++++++++++-----
 lib/tests/systems.nix   | 21 +++++++++++++++++++++
 2 files changed, 31 insertions(+), 5 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index bc1efee548bb..1c2f9daa84c9 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -3,11 +3,9 @@
 let
   inherit (lib)
     any
-    filterAttrs
     foldl
     hasInfix
     isAttrs
-    isFunction
     isList
     mapAttrs
     optional
@@ -43,9 +41,16 @@ let
   */
   equals =
     let
-      # perf: avoid lib.isFunction because system attrs are never __functor-style attrsets.
-      removeFunctions =
-        a: removeAttrs a (builtins.filter (n: builtins.isFunction a.${n}) (builtins.attrNames a));
+      # Elaborated systems have a fixed set of function-valued attrs.
+      # Listing them explicitly avoids iterating over all attr names.
+      functionNames = [
+        "canExecute"
+        "emulator"
+        "emulatorAvailable"
+        "isCompatible"
+        "staticEmulatorAvailable"
+      ];
+      removeFunctions = a: removeAttrs a functionNames;
     in
     a: b: removeFunctions a == removeFunctions b;
 
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 30ecc876539e..4766ea1f185f 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -254,6 +254,27 @@ lib.runTests (
     };
   }
 
+  // {
+    # equals.functionNames must list exactly the function-valued attrs of an
+    # elaborated system, so that removeFunctions stays correct without iterating.
+    test_equals_functionNames_in_sync =
+      let
+        sys = lib.systems.elaborate "x86_64-linux";
+        actual = lib.filter (n: builtins.isFunction sys.${n}) (builtins.attrNames sys);
+        expected = lib.sort lib.lessThan [
+          "canExecute"
+          "emulator"
+          "emulatorAvailable"
+          "isCompatible"
+          "staticEmulatorAvailable"
+        ];
+      in
+      {
+        expr = lib.sort lib.lessThan actual;
+        inherit expected;
+      };
+  }
+
   # Generate test cases to assert that a change in any non-function attribute makes a platform unequal
   //
     lib.concatMapAttrs
