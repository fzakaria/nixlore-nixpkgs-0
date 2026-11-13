From: "Woeter" <skippedlead@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.generators.toPretty: add optional attribute limits
Date: Fri, 13 Nov 2026 06:57:00 +0000
Message-ID: <587538.patch.ce1cfb2921ad@nixpkgs.nixlore.dev>
In-Reply-To: <587538@nixpkgs.nixlore.dev>
References: <587538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587538/commits/ce1cfb2921ad82d78b9b06d611faea5988a50437
X-GitHub-Login: woeter69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: ChatGPT (OpenAI GPT-6)
---
 lib/generators.nix | 41 ++++++++++++++++++--------
 lib/tests/misc.nix | 73 ++++++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 102 insertions(+), 12 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 94ed848e95cd..d7df40b851cf 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -63,6 +63,7 @@ let
     reverseList
     splitString
     tail
+    take
     ;
 
   inherit (lib.strings)
@@ -543,6 +544,10 @@ rec {
       : If this option is true, the output is indented with newlines for attribute sets and lists
     : indent
       : Initial indentation level
+    : maxAttrs
+      : Maximum number of attributes to print per attribute set.
+        If more attributes are present, the remaining attributes are
+        represented by `...`. Defaults to `null`, which prints all attributes.
 
     Value
     : The value to be pretty printed
@@ -560,6 +565,7 @@ rec {
       allowPrettyValues ? false,
       multiline ? true,
       indent ? "",
+      maxAttrs ? null,
     }:
     let
       go =
@@ -623,18 +629,29 @@ rec {
           else if v ? type && v.type == "derivation" then
             "<derivation ${v.name or "???"}>"
           else
-            "{"
-            + introSpace
-            + concatStringsSep introSpace (
-              mapAttrsToList (
-                name: value:
-                "${escapeNixIdentifier name} = ${
-                  addErrorContext "while evaluating an attribute `${name}`" (go (indent + "  ") value)
-                };"
-              ) v
-            )
-            + outroSpace
-            + "}"
+            let
+              entries =
+                if maxAttrs == null then
+                  mapAttrsToList (
+                    name: value:
+                    "${escapeNixIdentifier name} = ${
+                      addErrorContext "while evaluating an attribute `${name}`" (go (indent + "  ") value)
+                    };"
+                  ) v
+                else
+                  let
+                    names = take (maxAttrs + 1) (attrNames v);
+                    omitted = length names > maxAttrs;
+                  in
+                  map (
+                    name:
+                    "${escapeNixIdentifier name} = ${
+                      addErrorContext "while evaluating an attribute `${name}`" (go (indent + "  ") v.${name})
+                    };"
+                  ) (take maxAttrs names)
+                  ++ optionals omitted [ "..." ];
+            in
+            "{" + introSpace + concatStringsSep introSpace entries + outroSpace + "}"
         else
           abort "generators.toPretty: should never happen (v = ${v})";
     in
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0ac59c3e461b..4db2a27d9e60 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3072,6 +3072,79 @@ runTests {
         .success;
       expected = false;
     };
+  testToPrettyMaxAttrs = {
+    expr =
+      generators.toPretty
+        {
+          maxAttrs = 2;
+          multiline = false;
+        }
+        {
+          a = 1;
+          b = 2;
+          c = 3;
+        };
+    expected = "{ a = 1; b = 2; ... }";
+  };
+
+  testToPrettyMaxAttrsExact = {
+    expr =
+      generators.toPretty
+        {
+          maxAttrs = 2;
+          multiline = false;
+        }
+        {
+          a = 1;
+          b = 2;
+        };
+    expected = "{ a = 1; b = 2; }";
+  };
+
+  testToPrettyMaxAttrsZero = {
+    expr =
+      generators.toPretty
+        {
+          maxAttrs = 0;
+          multiline = false;
+        }
+        {
+          a = 1;
+          b = 2;
+        };
+    expected = "{ ... }";
+  };
+
+  testToPrettyMaxAttrsNested = {
+    expr =
+      generators.toPretty
+        {
+          maxAttrs = 2;
+          multiline = false;
+        }
+        {
+          outer = {
+            a = 1;
+            b = 2;
+            c = 3;
+          };
+        };
+    expected = "{ outer = { a = 1; b = 2; ... }; }";
+  };
+
+  testToPrettyMaxAttrsLazy = {
+    expr =
+      generators.toPretty
+        {
+          maxAttrs = 1;
+          multiline = false;
+        }
+        {
+          a = 1;
+          b = throw "This attribute should not be evaluated";
+        };
+    expected = "{ a = 1; ... }";
+  };
 
   testWithRecursionDealsWithFunctors =
     let
