From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.functionArgs: fix correctness for nested functors
Date: Thu, 15 Oct 2026 20:49:38 +0000
Message-ID: <574597.patch.653dd12f1ca0@nixpkgs.nixlore.dev>
In-Reply-To: <574597@nixpkgs.nixlore.dev>
References: <574597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574597/commits/653dd12f1ca0cea9557bdf1fddb01d2fbf534248
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restore the correct behaviour prior to commit bb71feaec136
("lib.functionArgs: save a function call on every lookup")
while preserving its performance gain with best efforts.
---
 lib/tests/misc.nix | 49 ++++++++++++++++++++++++++++++++++++++++++++++
 lib/trivial.nix    | 17 ++++++++++++++--
 2 files changed, 64 insertions(+), 2 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index bef3a4923a49..0ac59c3e461b 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -57,6 +57,7 @@ let
     foldlAttrs
     foldr
     functionArgs
+    genAttrs
     generators
     genList
     getExe
@@ -930,6 +931,54 @@ runTests {
     expected = "1.2.3";
   };
 
+  testFunctionArgsNestedFunctors =
+    let
+      faOrig = {
+        x = false;
+      };
+      faAlt = {
+        x = false;
+        y = true;
+      };
+      f0 = { x, ... }: x;
+    in
+    {
+      expr = {
+        a = functionArgs {
+          __functor = self: {
+            __functor = self: f0;
+            __functionArgs = faAlt;
+          };
+        };
+        b = functionArgs { __functor = self: { __functor = self: f0; }; };
+        c = functionArgs {
+          __functor = {
+            __functor = self: outer: f0;
+          };
+        };
+        d = functionArgs {
+          __functor = {
+            __functor = self: outer: {
+              __functor = self: f0;
+              __functionArgs = faAlt;
+            };
+          };
+        };
+        e = functionArgs {
+          __functor = {
+            __functor = self: outer: { __functor = self: f0; };
+          };
+        };
+      };
+      expected = {
+        a = faAlt;
+        b = faOrig;
+        c = faOrig;
+        d = faAlt;
+        e = faOrig;
+      };
+    };
+
   testIsFunctionStr = {
     expr = isFunction "a";
     expected = false;
diff --git a/lib/trivial.nix b/lib/trivial.nix
index ffe8eab1b28b..7dd908a7efcd 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -1104,9 +1104,22 @@ in
   */
   functionArgs =
     let
-      functionArgs = builtins.functionArgs;
+      functionArgsLambda = builtins.functionArgs;
     in
-    f: if f ? __functor then f.__functionArgs or (functionArgs (f.__functor f)) else functionArgs f;
+    f:
+    if f ? __functor then
+      f.__functionArgs or (
+        let
+          fInner = f.__functor f;
+        in
+        # Peel one recursion to avoid calling functionArgs
+        if fInner ? __functor then
+          fInner.__functionArgs or (functionArgs fInner)
+        else
+          functionArgsLambda fInner
+      )
+    else
+      functionArgsLambda f;
 
   /**
     Check whether something is a function or something
