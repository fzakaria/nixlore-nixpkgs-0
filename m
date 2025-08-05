From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.attrsets{attrNamesRecursive, attrValuesRecursive}: init
Date: Tue, 05 Aug 2025 14:36:54 +0000
Message-ID: <431188.patch.41eaa676b486@nixpkgs.nixlore.dev>
In-Reply-To: <431188@nixpkgs.nixlore.dev>
References: <431188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431188/commits/41eaa676b4868b72197d8b18f3c90f1734eeb27c
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix   | 74 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/tests/misc.nix | 45 ++++++++++++++++++++++++++++
 2 files changed, 119 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 8fac72e741c7..4df7cfd3701c 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -2070,6 +2070,80 @@ rec {
     in
     (x // y) // mask;
 
+  /**
+    Recursively get the attribute names of an AttrSet.
+
+    # Inputs
+
+    `attrs`
+
+    : The AttrSet
+
+    # Type
+
+    ```
+    attrNamesRecursive :: AttrSet -> [ [ String ] ]
+    ```
+
+    # Examples
+    :::{.example}
+
+    ## `lib.attrsets.attrNamesRecursive` usage example
+
+    ```nix
+    attrNamesRecursive { a = { b = 1; c = 2; }; d = 3; e.f = "g"; h = {}; }
+    => [ [ "a" "b" ] [ "a" "c" ] [ "d" ] [ "e" "f" ] ]
+    ```
+
+    :::
+  */
+  attrNamesRecursive =
+    attrs:
+    if lib.isAttrs attrs then
+      lib.foldlAttrs (
+        acc: name: value:
+        acc ++ lib.map (path: [ name ] ++ path) (attrNamesRecursive value)
+      ) [ ] attrs
+    else
+      [ [ ] ];
+
+  /**
+    Recursively get the attribute values of an AttrSet.
+
+    # Inputs
+
+    `attrs`
+
+    : The AttrSet
+
+    # Type
+
+    ```
+    attrValuesRecursive :: AttrSet -> [ Any ]
+    ```
+
+    # Examples
+    :::{.example}
+
+    ## `lib.attrsets.attrValuesRecursive` usage example
+
+    ```nix
+    attrValuesRecursive { a = { b = 1; c = 2; }; d = 3; e.f = "g"; h = {}; }
+    => [ 1 2 3 "g" ]
+    ```
+
+    :::
+  */
+  attrValuesRecursive =
+    attrs:
+    if lib.isAttrs attrs then
+      lib.foldlAttrs (
+        acc: name: value:
+        acc ++ attrValuesRecursive value
+      ) [ ] attrs
+    else
+      [ attrs ];
+
   # DEPRECATED
   zipWithNames = warn "lib.zipWithNames is a deprecated alias of lib.zipAttrsWithNames." zipAttrsWithNames;
 
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index d9a72b29f2f4..cc43e540be19 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2230,6 +2230,51 @@ runTests {
     someFunc = a: a + 1;
   });
 
+  testAttrNamesRecursive = {
+    expr = lib.attrsets.attrNamesRecursive {
+      a = {
+        b = 1;
+        c = 2;
+      };
+      d = 3;
+      e.f = "g";
+      h = { };
+    };
+    expected = [
+      [
+        "a"
+        "b"
+      ]
+      [
+        "a"
+        "c"
+      ]
+      [ "d" ]
+      [
+        "e"
+        "f"
+      ]
+    ];
+  };
+
+  testAttrValuesRecursive = {
+    expr = lib.attrsets.attrValuesRecursive {
+      a = {
+        b = 1;
+        c = 2;
+      };
+      d = 3;
+      e.f = "g";
+      h = { };
+    };
+    expected = [
+      1
+      2
+      3
+      "g"
+    ];
+  };
+
   # FIXED-POINTS
 
   testFix = {
