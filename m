From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] tests.buildenv: init test harness
Date: Tue, 12 Aug 2025 00:20:36 +0000
Message-ID: <432957.patch.d63fab02b08c@nixpkgs.nixlore.dev>
In-Reply-To: <432957@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957/commits/d63fab02b08c35eeb35ba21d2123a21df35daa06
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add an eval-time test harness for buildEnv following the pattern established by `tests.overriding`.
Uses `lib.runTests` to compare expr/expected pairs, and the buildCommand reports pass/fail.

No tests yet; subsequent commits add them individually.
---
 pkgs/test/buildenv.nix | 52 ++++++++++++++++++++++++++++++++++++++++++
 pkgs/test/default.nix  |  2 ++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/test/buildenv.nix

diff --git a/pkgs/test/buildenv.nix b/pkgs/test/buildenv.nix
new file mode 100644
index 000000000000..855578e2ae7d
--- /dev/null
+++ b/pkgs/test/buildenv.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  pkgs,
+  stdenvNoCC,
+}:
+
+let
+  inherit (pkgs) buildEnv;
+
+  testingThrow = expr: {
+    expr = (builtins.tryEval (builtins.seq expr "didn't throw"));
+    expected = {
+      success = false;
+      value = false;
+    };
+  };
+
+  tests = { };
+in
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  name = "test-buildenv";
+  passthru = {
+    inherit tests;
+    failures = lib.runTests finalAttrs.passthru.tests;
+  };
+  testResults = lib.mapAttrs (_: test: test.expr == test.expected) finalAttrs.passthru.tests;
+  buildCommand = ''
+    touch $out
+    for testName in "''${!testResults[@]}"; do
+      if [[ -n "''${testResults[$testName]}" ]]; then
+        echo "$testName success"
+      else
+        echo "$testName fail"
+      fi
+    done
+  ''
+  + lib.optionalString (lib.any (v: !v) (lib.attrValues finalAttrs.testResults)) ''
+    {
+      echo "ERROR: tests.buildenv: Encountering failed tests."
+      for testName in "''${!testResults[@]}"; do
+        if [[ -z "''${testResults[$testName]}" ]]; then
+          echo "- $testName"
+        fi
+      done
+      echo "To inspect the expected and actual result, "
+      echo '  evaluate `tests.buildenv.tests.''${testName}`.'
+    } >&2
+    exit 1
+  '';
+})
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index acd0982ed5f8..64f38efb5c2b 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -183,6 +183,8 @@ in
 
   nixosOptionsDoc = recurseIntoAttrs (callPackage ../../nixos/lib/make-options-doc/tests.nix { });
 
+  buildenv = callPackage ./buildenv.nix { };
+
   overriding = callPackage ./overriding.nix { };
 
   texlive = recurseIntoAttrs (callPackage ./texlive { });
