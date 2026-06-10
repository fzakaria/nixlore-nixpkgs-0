From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] testers.testEqualEvalSet: init
Date: Wed, 10 Jun 2026 19:31:17 +0000
Message-ID: <530488.patch.e464881a97bb@nixpkgs.nixlore.dev>
In-Reply-To: <530488@nixpkgs.nixlore.dev>
References: <530488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530488/commits/e464881a97bbc89c7e35fc3aa4693d9234fc626e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/testers/default.nix      |  62 ++++++++++++
 pkgs/build-support/testers/test/default.nix | 106 ++++++++++++++++++++
 2 files changed, 168 insertions(+)

diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
index 4dca26274747..fb98548cc4c8 100644
--- a/pkgs/build-support/testers/default.nix
+++ b/pkgs/build-support/testers/default.nix
@@ -96,6 +96,68 @@
   # or doc/build-helpers/testers.chapter.md
   testEqualArrayOrMap = callPackage ./testEqualArrayOrMap { };
 
+  testEqualEvalSet = lib.extendMkDerivation {
+    constructDrv = stdenvNoCC.mkDerivation;
+    excludeDrvArgNames = [
+      "tests"
+    ];
+    extendDrvArgs =
+      finalAttrs:
+      {
+        name,
+        tests,
+        literalPackage ? "",
+        # Name attributes handled by mkDerivation
+      }:
+      let
+        genPassthruHint =
+          attrName:
+          if finalAttrs.literalPackage != "" then
+            finalAttrs.literalPackage + "." + attrName
+          else
+            "the test package's passthru." + attrName;
+      in
+      {
+        __structuredAttrs = true;
+        preferLocalBuild = true;
+        inherit
+          name
+          literalPackage
+          ;
+        nTests = lib.length (lib.attrNames finalAttrs.passthru.all-tests);
+        nFailures = lib.length finalAttrs.passthru.failures;
+        testResultsText = lib.concatMapAttrsStringSep "\n" (
+          n: v: "[${if v.expr == v.expected then "PASS" else "FAIL"}] ${n}"
+        ) finalAttrs.passthru.all-tests;
+        testFailuresText = lib.concatLines (map (t: "- " + t.name) finalAttrs.passthru.failures);
+        testAccessText = ''
+          The tests can be found in ${genPassthruHint "all-tests"}
+          The failures in ${genPassthruHint "failures"}
+        '';
+        buildCommand = ''
+          echo "''${literalPackage:-$name} has $nTests tests, $nFailures failed."
+          echo "$testResultsText"
+          if [[ -n "$testFailuresText" ]]; then
+            echo "ERROR: ''${literalPackage:-name}: $nFailures failed tests encountered."
+            echo "$testFailuresText"
+            echo "$testAccessText"
+            exit 1
+          fi
+          echo "''${literalPackage:-name}: All tests passed."
+          touch "$out"
+        '';
+        passthru = {
+          all-tests = tests;
+          failures = lib.runTests (
+            {
+              tests = lib.attrNames finalAttrs.passthru.all-tests;
+            }
+            // finalAttrs.passthru.all-tests
+          );
+        };
+      };
+  };
+
   # See https://nixos.org/manual/nixpkgs/unstable/#tester-testVersion
   # or doc/build-helpers/testers.chapter.md
   testVersion =
diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
index 739f415d7670..e63c888cb3f9 100644
--- a/pkgs/build-support/testers/test/default.nix
+++ b/pkgs/build-support/testers/test/default.nix
@@ -401,4 +401,110 @@ lib.recurseIntoAttrs {
   };
 
   testEqualArrayOrMap = pkgs.callPackages ../testEqualArrayOrMap/tests.nix { };
+
+  testEqualEvalSet =
+    let
+      sample-single-failed = testers.testEqualEvalSet {
+        name = "testEqualEvalSet-sample-single-failed";
+        tests = {
+          test-ab-failed = {
+            expr = "ab";
+            expected = "c";
+          };
+        };
+      };
+
+      sample-build-failure = stdenvNoCC.mkDerivation {
+        name = "testEqualEvalSet-sample-build-failure";
+        buildCommand = ''
+          echo "ERROR: $name is only meant to be evaluated without building."
+          false
+        '';
+      };
+    in
+    lib.recurseIntoAttrs rec {
+      empty = testers.testEqualEvalSet {
+        name = "testEqualEvalSet-empty";
+        literalPackage = "tests.testers.testEqualEvalSet.empty";
+        tests = { };
+      };
+
+      single = testers.testEqualEvalSet {
+        name = "testEqualEvalSet-single";
+        tests = {
+          test-ab = {
+            expr = "a" + "b";
+            expected = "ab";
+          };
+        };
+      };
+
+      single-literalPackage = single.overrideAttrs {
+        name = "testEqualEvalSet-single-literalPackage";
+        literalPackage = "tests.testers.testEqualEvalSet.single-literalPackage";
+      };
+
+      single-failed = testers.testBuildFailure sample-single-failed;
+
+      single-failed-literalPackage = testers.testBuildFailure (
+        sample-single-failed.overrideAttrs {
+          name = "testEqualEvalSet-single-failed-literalPackage";
+          literalPackage = "tests.testers.testEqualEvalSet.single-failed-literalPackage";
+        }
+      );
+
+      multiple-types = testers.testEqualEvalSet {
+        name = "testEqualEvalSet-multiple-types";
+        literalPackage = "tests.testers.testEqualEvalSet.multiple-types";
+        tests = {
+          null = {
+            expr = null;
+            expected = null;
+          };
+          int = {
+            expr = 1;
+            expected = 1;
+          };
+          float = {
+            expr = 1.0;
+            expected = 1.0;
+          };
+          string = {
+            expr = "hi";
+            expected = "hi";
+          };
+          derivation = {
+            expr = emptyFile;
+            expected = emptyFile;
+          };
+          drv-path = {
+            expr = emptyFile.drvPath;
+            expected = emptyFile.drvPath;
+          };
+          out-path = {
+            expr = emptyFile.outPath;
+            expected = emptyFile.outPath;
+          };
+        };
+      };
+
+      no-build-expr = testers.testEqualEvalSet {
+        name = "testEqualEvalSet-no-build-expr";
+        literalPackage = "tests.testers.testEqualEvalSet.no-build-expr";
+        tests = {
+          derivation = {
+            expr = sample-build-failure;
+            expected = sample-build-failure;
+          };
+          drv-path = {
+            expr = sample-build-failure.drvPath;
+            expected = sample-build-failure.drvPath;
+          };
+          out-path = {
+            expr = sample-build-failure.outPath;
+            expected = sample-build-failure.outPath;
+          };
+        };
+      };
+    };
 }
