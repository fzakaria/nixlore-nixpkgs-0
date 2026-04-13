From: "blokyk" <courvoisier.zoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.modules: import attrsets with `outPath` as paths
Date: Mon, 13 Apr 2026 22:05:57 +0000
Message-ID: <509749.patch.f2d736634644@nixpkgs.nixlore.dev>
In-Reply-To: <509749@nixpkgs.nixlore.dev>
References: <509749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509749/commits/f2d73663464454fa196d8d1ecb7ff0ce8cdf9827
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nix language treats sets with an `outPath` member _almost_
completely as if they were actual paths, including:
  - concatenation: `{ outPath = "foo"; } + "/hello"` = `foo/hello`
  - interpolation & toString: `"${{ outPath = "foo"; }}"` = `foo`
    and `toString { outPath = "foo"; }` = `foo`
  - import: `import { outPath = "./foo"; }` = `import "./foo"`

However, they are not _actually_ a path (according to `isPath`) and
_are_ very much attrsets (according to `isAttrs`). Since the module
system, when encountering a value in `imports`, only checks for
`isAttrs`, anything with an `outPath` is treated as a raw module value,
which is basically never what was intended.

A practical situation where this might happen is when importing from
a derivation, like a pin from npins. Currently, this is not directly
possible:

  { ... }:
  let pins = import ./npins {}; in {
    imports = [
      # error: will be treated as a raw config, thus generating complaints
      #        about non-existent options and other misleading stuff
      pins.some-module
    ];
  }

Instead, a user has to do one of the following:

  imports = [
    pins.some-module.outPath
    "${pins.some-module}"
    (toString pins.some-module)
    (pins.some-module + "/")
  ];

I think we can agree this is not great UX :)
---
 lib/modules.nix                               | 12 +++++++--
 lib/tests/modules.sh                          |  6 +++++
 lib/tests/modules/import-from-drv-like.nix    | 26 +++++++++++++++++++
 .../modules/importApply-from-drv-like.nix     |  7 +++++
 4 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 lib/tests/modules/import-from-drv-like.nix
 create mode 100644 lib/tests/modules/importApply-from-drv-like.nix

diff --git a/lib/modules.nix b/lib/modules.nix
index 9bf1ac9b4d73..9b4e0a244fa2 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -420,7 +420,12 @@ let
         args: fallbackFile: fallbackKey: m:
         if isFunction m then
           unifyModuleSyntax fallbackFile fallbackKey (applyModuleArgs fallbackKey m args)
-        else if isAttrs m then
+        # If an attrset has an `outPath` member, it should be processed as a path and
+        # not a set, since that is how the nix language treats it for most purposes
+        # (concatenation, interpolation, toString, import, etc.).
+        # This allows, for example, to use derivations in imports without either
+        # turning them into a string, or explicitely using .outPath on them.
+        else if isAttrs m && !(m ? outPath) then
           if m._type or "module" == "module" then
             unifyModuleSyntax fallbackFile fallbackKey m
           else if m._type == "if" || m._type == "override" then
@@ -447,7 +452,10 @@ let
           throw "Module imports can't be nested lists. Perhaps you meant to remove one level of lists? Definitions: ${showDefs defs}"
         else
           unifyModuleSyntax (toString m) (toString m) (
-            applyModuleArgsIfFunction (toString m) (import m) args
+            # note: we specifically try `m.outPath` first, because if the attrset
+            # also has a __toString member, builtins.import will choose that instead
+            # of outPath, and that'd be pretty surprising (cf PR #509749 for discussion)
+            applyModuleArgsIfFunction (toString m) (import (m.outPath or m)) args
           );
 
       checkModule =
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index fbbf95e7c30f..3f95c29c6fde 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -489,6 +489,12 @@ checkConfigError 'The option .* does not exist. Definition values:\n\s*- In .*:
 # Check that imports can depend on derivations
 checkConfigOutput '^true$' config.enable ./import-from-store.nix
 
+# Check that imports treat attrsets with 'outPath' as paths
+checkConfigOutput '^true$' config.enable ./import-from-drv-like.nix
+checkConfigOutput '^2$' config.foo ./import-from-drv-like.nix
+# ...and that importApply also works correctly with it
+checkConfigOutput '^"bcd"$' config.value ./importApply-from-drv-like.nix
+
 # Check that configs can be conditional on option existence
 checkConfigOutput '^true$' config.enable ./define-option-dependently.nix ./declare-enable.nix ./declare-int-positive-value.nix
 checkConfigOutput '^360$' config.value ./define-option-dependently.nix ./declare-enable.nix ./declare-int-positive-value.nix
diff --git a/lib/tests/modules/import-from-drv-like.nix b/lib/tests/modules/import-from-drv-like.nix
new file mode 100644
index 000000000000..da40fde515d4
--- /dev/null
+++ b/lib/tests/modules/import-from-drv-like.nix
@@ -0,0 +1,26 @@
+{ ... }:
+let
+  decFoo = "{ lib, ... }: { options.foo = lib.mkOption { default = 5; }; }";
+  defFoo = "{ config.foo = 2; }";
+in
+{
+  imports = [
+    # works as a path object
+    { outPath = ./declare-enable.nix; }
+    # works as a string with context
+    { outPath = "${builtins.toFile "decFoo" decFoo}"; }
+
+    # __toString doesn't override outPath in the import
+    {
+      __toString = self: ./i-dont-exist.nix;
+      outPath = ./define-enable.nix;
+    }
+
+    # other attributes in the set don't affect the import in any way
+    {
+      name = "definitions";
+      some = "description";
+      outPath = builtins.toFile "defFoo" defFoo;
+    }
+  ];
+}
diff --git a/lib/tests/modules/importApply-from-drv-like.nix b/lib/tests/modules/importApply-from-drv-like.nix
new file mode 100644
index 000000000000..90c905651560
--- /dev/null
+++ b/lib/tests/modules/importApply-from-drv-like.nix
@@ -0,0 +1,7 @@
+{ lib, ... }:
+{
+  options.value = lib.mkOption { default = 1; };
+  imports = [
+    (lib.modules.importApply { outPath = ./importApply-function.nix; } { foo = "bcd"; })
+  ];
+}
