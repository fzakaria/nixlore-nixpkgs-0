From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.options: init mergeEqualOptionBy
Date: Thu, 21 Sep 2023 10:57:26 +0000
Message-ID: <256475.patch.106a56539169@nixpkgs.nixlore.dev>
In-Reply-To: <256475@nixpkgs.nixlore.dev>
References: <256475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256475/commits/106a5653916945997d9cfe492d642ab86b92800c
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix                           | 29 ++++++++++++--
 lib/tests/modules.sh                      |  9 +++++
 lib/tests/modules/merge-equal-options.nix | 48 +++++++++++++++++++++++
 3 files changed, 82 insertions(+), 4 deletions(-)
 create mode 100644 lib/tests/modules/merge-equal-options.nix

diff --git a/lib/options.nix b/lib/options.nix
index 9c10dfc8b36a..f2a519cc24cc 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -262,19 +262,40 @@ rec {
     else assert length defs > 1;
       throw "The option `${showOption loc}' is defined multiple times while it's expected to be unique.\n${message}\nDefinition values:${showDefs defs}\n${prioritySuggestion}";
 
-  /* "Merge" option definitions by checking that they all have the same value. */
-  mergeEqualOption = loc: defs:
+  # Merge two values only when they are equal under a given projection function.
+  # The additional argument `printProjectedValues` can be used to disable printing
+  # the values that were used in the comparison in case of an error message.
+  mergeEqualOptionBy =
+    { project
+    , printProjectedValues ? true
+    }:
+    loc: defs:
     if defs == [] then abort "This case should never happen."
     # Return early if we only have one element
     # This also makes it work for functions, because the foldl' below would try
     # to compare the first element with itself, which is false for functions
     else if length defs == 1 then (head defs).value
     else (foldl' (first: def:
-      if def.value != first.value then
-        throw "The option `${showOption loc}' has conflicting definition values:${showDefs [ first def ]}\n${prioritySuggestion}"
+      if (project def.value) != (project first.value) then
+        let
+          projectValue = def: def // {
+            value = {
+              originalValue = def.value;
+              comparedValue = project def.value;
+            };
+          };
+          showDefs' = defs:
+            if printProjectedValues
+            then showDefs (map projectValue defs)
+            else showDefs defs;
+        in
+        throw "The option `${showOption loc}' has conflicting definition values:${showDefs' [ first def ]}\n${prioritySuggestion}"
       else
         first) (head defs) (tail defs)).value;
 
+  /* "Merge" option definitions by checking that they all have the same value. */
+  mergeEqualOption = mergeEqualOptionBy { project = lib.id; printProjectedValues = false; };
+
   /* Extracts values of all "value" keys of the given list.
 
      Type: getValues :: [ { value :: a; } ] -> [a]
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index a90ff4ad9a2f..1f577ba18bad 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -112,6 +112,15 @@ checkConfigError 'A definition for option .* is not of type .path in the Nix sto
 checkConfigError 'A definition for option .* is not of type .path in the Nix store.. Definition values:\n\s*- In .*: ".*/store/.links"' config.pathInStore.bad4 ./types.nix
 checkConfigError 'A definition for option .* is not of type .path in the Nix store.. Definition values:\n\s*- In .*: "/foo/bar"' config.pathInStore.bad5 ./types.nix
 
+checkConfigOutput '"foo"' config.stringOption.ok1 ./merge-equal-options.nix
+checkConfigOutput '"foo"' config.stringOption.ok2 ./merge-equal-options.nix
+checkConfigError 'The option .* has conflicting definition values' config.stringOption.bad1 ./merge-equal-options.nix
+
+checkConfigOutput '"foo"' config.stringPrefixOption.ok1 ./merge-equal-options.nix
+checkConfigOutput '"foo"' config.stringPrefixOption.ok2 ./merge-equal-options.nix
+checkConfigOutput '"foo"' config.stringPrefixOption.ok3 ./merge-equal-options.nix
+checkConfigError 'The option .* has conflicting definition values' config.stringPrefixOption.bad1 ./merge-equal-options.nix
+
 # Check boolean option.
 checkConfigOutput '^false$' config.enable ./declare-enable.nix
 checkConfigError 'The option .* does not exist. Definition values:\n\s*- In .*: true' config.enable ./define-enable.nix
diff --git a/lib/tests/modules/merge-equal-options.nix b/lib/tests/modules/merge-equal-options.nix
new file mode 100644
index 000000000000..ca5fb393db58
--- /dev/null
+++ b/lib/tests/modules/merge-equal-options.nix
@@ -0,0 +1,48 @@
+{ lib, ... }:
+let
+  stringMergeEqualPrefix = lib.types.str // {
+    merge = lib.options.mergeEqualOptionBy {
+      project = lib.substring 0 3;
+    };
+  };
+in
+{
+  options = {
+    stringOption = lib.mkOption { type = lib.types.lazyAttrsOf lib.types.str; };
+    stringPrefixOption = lib.mkOption { type = lib.types.lazyAttrsOf stringMergeEqualPrefix; };
+  };
+  config = {
+    stringOption.ok1 = lib.mkMerge [
+      "foo"
+    ];
+    stringOption.ok2 = lib.mkMerge [
+      "foo"
+      "foo"
+      "foo"
+    ];
+    stringOption.bad1 = lib.mkMerge [
+      "foo"
+      "bar"
+      "foo"
+    ];
+
+    stringPrefixOption.ok1 = lib.mkMerge [
+      "foo"
+    ];
+    stringPrefixOption.ok2 = lib.mkMerge [
+      "foo"
+      "foo"
+      "foo"
+    ];
+    stringPrefixOption.ok3 = lib.mkMerge [
+      "foo"
+      "foobar"
+      "foobaz"
+    ];
+    stringPrefixOption.bad1 = lib.mkMerge [
+      "foo"
+      "bar"
+      "foo"
+    ];
+  };
+}
