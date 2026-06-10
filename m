From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tests.overriding: use testers.testEqualEvalSet
Date: Wed, 10 Jun 2026 19:31:18 +0000
Message-ID: <530488.patch.c888715c5f83@nixpkgs.nixlore.dev>
In-Reply-To: <530488@nixpkgs.nixlore.dev>
References: <530488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530488/commits/c888715c5f83016751acb5e7cb50055cee14c013
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/overriding.nix | 36 +++++-------------------------------
 1 file changed, 5 insertions(+), 31 deletions(-)

diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index 5e6fe09b7890..a16a602d844a 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -2,6 +2,7 @@
   lib,
   pkgs,
   stdenvNoCC,
+  testers,
 }:
 
 let
@@ -523,35 +524,8 @@ let
 
 in
 
-stdenvNoCC.mkDerivation (finalAttrs: {
-  __structuredAttrs = true;
+testers.testEqualEvalSet {
   name = "test-overriding";
-  passthru = {
-    inherit tests;
-    failures = lib.runTests (finalAttrs.passthru.tests // { tests = lib.attrNames tests; });
-  };
-  testResults = lib.mapAttrs (testName: test: test.expr == test.expected) finalAttrs.passthru.tests;
-  buildCommand = ''
-    touch $out
-    for testName in "''${!testResults[@]}"; do
-      if [[ -n "''${testResults[$testName]}" ]]; then
-        echo "$testName success"
-      else
-        echo "$testName fail"
-      fi
-    done
-  ''
-  + lib.optionalString (lib.any (v: !v) (lib.attrValues finalAttrs.testResults)) ''
-    {
-      echo "ERROR: tests.overriding: Encountering failed tests."
-      for testName in "''${!testResults[@]}"; do
-        if [[ -z "''${testResults[$testName]}" ]]; then
-          echo "- $testName"
-        fi
-      done
-      echo "To inspect the expected and actual result, "
-      echo '  evaluate `tests.overriding.tests.''${testName}`.'
-    } >&2
-    exit 1
-  '';
-})
+  literalPackage = "tests.overriding";
+  inherit tests;
+}
