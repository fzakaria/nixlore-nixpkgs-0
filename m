From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.isFunction: add tests
Date: Fri, 14 Aug 2026 17:01:26 +0000
Message-ID: <552711.patch.77f6b3a66431@nixpkgs.nixlore.dev>
In-Reply-To: <552711@nixpkgs.nixlore.dev>
References: <552711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552711/commits/77f6b3a664313bd88030ae9c52c2c3a960c3c058
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 54 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 4223f517b839..125e772a70e3 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -68,6 +68,7 @@ let
     hasInfix
     id
     ifilter0
+    isFunction
     isStorePath
     join
     lazyDerivation
@@ -925,6 +926,59 @@ runTests {
     expected = "1.2.3";
   };
 
+  testIsFunctionStr = {
+    expr = isFunction "a";
+    expected = false;
+  };
+  testIsFunctionInt = {
+    expr = isFunction 0;
+    expected = false;
+  };
+  testIsFunctionFloat = {
+    expr = isFunction 0.4;
+    expected = false;
+  };
+  testIsFunctionPath = {
+    expr = isFunction ./.;
+    expected = false;
+  };
+  testIsFunctionList = {
+    expr = isFunction [ ];
+    expected = false;
+  };
+  testIsFunctionAttrs = {
+    expr = isFunction { };
+    expected = false;
+  };
+  testIsFunctionBool = {
+    expr = isFunction false;
+    expected = false;
+  };
+  testIsFunctionDerivation = {
+    expr = isFunction (builtins.derivation { });
+    expected = false;
+  };
+  testIsFunctionNull = {
+    expr = isFunction null;
+    expected = false;
+  };
+  testIsFunctionFunction = {
+    expr = isFunction isFunction;
+    expected = true;
+  };
+  testIsFunctionAttrsWithValidFunctor = {
+    expr = isFunction { __functor = _: _: null; };
+    expected = true;
+  };
+  testIsFunctionDrvWithValidFunctor = {
+    expr = isFunction ((builtins.derivation { }) // { __functor = _: _: null; });
+    expected = true;
+  };
+  testIsFunctionAttrsWithFunctorArity1 = {
+    expr = isFunction { __functor = _: null; };
+    expected = false;
+  };
+
   testIsStorePath = {
     expr =
       let
