From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/tests/misc.nix: test lib.debug.runTests
Date: Sun, 07 Jun 2026 19:43:37 +0000
Message-ID: <529236.patch.8ce42158ae11@nixpkgs.nixlore.dev>
In-Reply-To: <529236@nixpkgs.nixlore.dev>
References: <529236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529236/commits/8ce42158ae11a65e499117533e324bbc4e4f93e4
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 48 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 021a7eca25b8..90d32e6a86bc 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -158,6 +158,54 @@ in
 
 runTests {
 
+  # DEBUG
+
+  testRunTest =
+    let
+      test-cases = {
+        foo-false = {
+          expr = 2;
+          expected = 3;
+        };
+        foo-true = {
+          expr = 1;
+          expected = 1;
+        };
+        test-bar-false = {
+          expr = 2;
+          expected = 3;
+        };
+        test-bar-true = {
+          expr = 1;
+          expected = 1;
+        };
+      };
+      test-cases-without-prefixed = lib.filterAttrs (n: v: lib.hasPrefix "foo-" n) test-cases;
+      toResult =
+        testCases:
+        lib.attrValues (
+          lib.mapAttrs (testName: testCase: {
+            name = testName;
+            inherit (testCase) expected;
+            result = testCase.expr;
+          }) testCases
+        );
+    in
+    {
+      expr = {
+        empty = runTests { };
+        testlist-unspecified-without-prefixed = runTests test-cases-without-prefixed;
+        testlist-unspecified-with-prefixed = runTests test-cases;
+        testlist-nonempty = runTests (test-cases // { tests = lib.attrNames test-cases-without-prefixed; });
+      };
+      expected = {
+        empty = [ ];
+        testlist-unspecified-without-prefixed = [ ];
+        testlist-unspecified-with-prefixed = toResult { inherit (test-cases) test-bar-false; };
+        testlist-nonempty = toResult { inherit (test-cases) foo-false; };
+      };
+    };
+
   # CUSTOMIZATION
 
   testFunctionArgsMakeOverridable = {
