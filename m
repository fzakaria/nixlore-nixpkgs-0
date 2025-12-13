From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lib.concatAttrValues: init
Date: Sat, 13 Dec 2025 00:25:13 +0000
Message-ID: <470306.patch.fb38428296f6@nixpkgs.nixlore.dev>
In-Reply-To: <470306@nixpkgs.nixlore.dev>
References: <470306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470306/commits/fb38428296f66cc7db9afa2525b47eb8cdad5640
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is useful for adding all optional-dependencies to the
nativeCheckInputs of Python packages.

(cherry picked from commit fafebf715da9e947c58177613b077e03cc8bbaae)
---
 lib/default.nix |  1 +
 lib/lists.nix   | 24 +++++++++++++++++++++++-
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index e10332ca58dd..044277fa24f5 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -303,6 +303,7 @@ let
         elem
         elemAt
         isList
+        concatAttrValues
         ;
       inherit (self.strings)
         concatStrings
diff --git a/lib/lists.nix b/lib/lists.nix
index a59613f06ef3..c2ddf22ba026 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -11,7 +11,7 @@ let
     warn
     pipe
     ;
-  inherit (lib.attrsets) mapAttrs attrNames;
+  inherit (lib.attrsets) mapAttrs attrNames attrValues;
   inherit (lib) max;
 in
 rec {
@@ -1995,4 +1995,26 @@ rec {
   */
   mutuallyExclusive = a: b: length a == 0 || !(any (x: elem x a) b);
 
+  /**
+    Concatenate all attributes of an attribute set.
+    This assumes that every attribute of the set is a list.
+
+    # Inputs
+
+    `set`
+
+    : Attribute set with attributes that are lists
+
+    # Examples
+    :::{.example}
+    ## `lib.concatAttrValues` usage example
+
+    ```nix
+    concatAttrValues { a = [ 1 2 ]; b = [ 3 ]; }
+    => [ 1 2 3 ]
+    ```
+
+    :::
+  */
+  concatAttrValues = set: concatLists (attrValues set);
 }
