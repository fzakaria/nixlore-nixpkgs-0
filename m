From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.attrsets.genAttrs': init
Date: Sun, 24 Aug 2025 10:35:32 +0000
Message-ID: <436434.patch.ef1cbf189b1f@nixpkgs.nixlore.dev>
In-Reply-To: <436434@nixpkgs.nixlore.dev>
References: <436434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436434/commits/ef1cbf189b1fc172fccab43c81a6d886b8ca3f42
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 33 +++++++++++++++++++++++++++++++++
 lib/default.nix  |  1 +
 2 files changed, 34 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 8fac72e741c7..00baca4e6d7d 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1218,6 +1218,39 @@ rec {
   */
   genAttrs = names: f: listToAttrs (map (n: nameValuePair n (f n)) names);
 
+  /**
+    Like `genAttrs`, but allows the name of each attribute to be specified in addition to the value.
+    The applied function should return both the new name and value as a `nameValuePair`.
+
+    # Inputs
+
+    `xs`
+
+    : A list of strings used as generator.
+
+    `f`
+
+    : A function, given the a string s from the list xs, returns a new `nameValuePair`.
+
+    # Type
+
+    ```
+    genAttrs' :: [ Any ] -> (Any -> { name :: String; value :: Any; }) -> AttrSet
+    ```
+
+    # Examples
+    :::{.example}
+    ## `lib.attrsets.genAttrs'` usage example
+
+    ```nix
+    genAttrs' [ "foo" "bar" ] (s: nameValuePair ("x_" + s) ("y_" + s))
+    => { x_foo = "y_foo"; x_bar = "y_bar"; }
+    ```
+
+    :::
+  */
+  genAttrs' = xs: f: listToAttrs (map f xs);
+
   /**
     Check whether the argument is a derivation. Any set with
     `{ type = "derivation"; }` counts as a derivation.
diff --git a/lib/default.nix b/lib/default.nix
index d45e6de0c33f..98241060007a 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -207,6 +207,7 @@ let
         mapAttrsRecursive
         mapAttrsRecursiveCond
         genAttrs
+        genAttrs'
         isDerivation
         toDerivation
         optionalAttrs
