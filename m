From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.attrsets.foldAttrs': init
Date: Tue, 22 Jul 2025 15:11:04 +0000
Message-ID: <427473.patch.d5af9fbb0817@nixpkgs.nixlore.dev>
In-Reply-To: <427473@nixpkgs.nixlore.dev>
References: <427473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427473/commits/d5af9fbb08170ad910a1b3b27a24d78168d2126e
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same as `foldAttrs`, but passing attribute name to the function.
This is helpful in cases when the function needs to log or throw errors
with attribute names included in the message. For example:

```
assertUniqueAttrs = foldAttrs' (
  name: v: acc:
  assert (assertMsg (acc == null) "${name} is defined in multiple sets");
  v
) null
```
---
 lib/attrsets.nix   | 42 ++++++++++++++++++++++++++++++++++++++++++
 lib/default.nix    |  1 +
 lib/tests/misc.nix | 29 +++++++++++++++++++++++++++++
 3 files changed, 72 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 8fac72e741c7..706e510994be 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -826,6 +826,48 @@ rec {
       n: a: foldr (name: o: o // { ${name} = op n.${name} (a.${name} or nul); }) a (attrNames n)
     ) { } list_of_attrs;
 
+  /**
+    Apply fold function to values grouped by key. Like
+    [`lib.attrsets.foldAttrs`](#function-library-lib.attrsets.foldAttrs), but
+    passes an attribute name as a first argument to `op`.
+
+    # Inputs
+
+    `op`
+
+    : A function, given an attribute name, a value and a collector combines the later two.
+
+    `nul`
+
+    : The starting value.
+
+    `list_of_attrs`
+
+    : A list of attribute sets to fold together by key.
+
+    # Type
+
+    ```
+    foldAttrs' :: (String -> Any -> Any -> Any) -> Any -> [AttrSets] -> Any
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.attrsets.foldAttrs'` usage example
+
+    ```nix
+    foldAttrs' (name: item: acc: ["${name}${toString item}"] ++ acc) [] [{ a = 2; b = 3; } { a = 4; }]
+    => { a = [ "a2" "a4" ]; b = [ "b3" ]; }
+    ```
+
+    :::
+  */
+  foldAttrs' =
+    op: nul: list_of_attrs:
+    foldr (
+      n: a: foldr (name: o: o // { ${name} = op name n.${name} (a.${name} or nul); }) a (attrNames n)
+    ) { } list_of_attrs;
+
   /**
     Recursively collect sets that verify a given predicate named `pred`
     from the set `attrs`. The recursion is stopped when the predicate is
diff --git a/lib/default.nix b/lib/default.nix
index d45e6de0c33f..b97f3296b208 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -197,6 +197,7 @@ let
         filterAttrsRecursive
         foldlAttrs
         foldAttrs
+        foldAttrs'
         collect
         nameValuePair
         mapAttrs
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d9a72b29f2f4..36930268ac16 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -52,6 +52,7 @@ let
     fix
     fold
     foldAttrs
+    foldAttrs'
     foldl
     foldl'
     foldlAttrs
@@ -1632,6 +1633,34 @@ runTests {
     };
   };
 
+  testFoldAttrs' = {
+    expr =
+      foldAttrs'
+        (
+          name: n: a:
+          [ "${name}${toString n}" ] ++ a
+        )
+        [ ]
+        [
+          {
+            a = 2;
+            b = 7;
+          }
+          {
+            a = 3;
+            c = 8;
+          }
+        ];
+    expected = {
+      a = [
+        "a2"
+        "a3"
+      ];
+      b = [ "b7" ];
+      c = [ "c8" ];
+    };
+  };
+
   testListCommonPrefixExample1 = {
     expr = lists.commonPrefix [ 1 2 3 4 5 6 ] [ 1 2 4 8 ];
     expected = [
