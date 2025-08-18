From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib/tests/test-with-nix: remove broken import ./check-eval
Date: Mon, 18 Aug 2025 16:43:22 +0000
Message-ID: <434761.patch.da5d00ad9c0b@nixpkgs.nixlore.dev>
In-Reply-To: <434761@nixpkgs.nixlore.dev>
References: <434761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434761/commits/da5d00ad9c0b565e0829575460a1720b2eefcfd2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't do the right thing here, because it evaluates
the test with nix that is evaluating the `nixpkgs-lib-tests-nix-${nix.version}`
derivation, not the Nix/Lix under test. This was just really busted for a long
time.

(cherry picked from commit c2698371ef823bb2158015a39347576ce0fcffe3)
---
 lib/tests/check-eval.nix    | 10 ----------
 lib/tests/test-with-nix.nix |  1 -
 2 files changed, 11 deletions(-)
 delete mode 100644 lib/tests/check-eval.nix

diff --git a/lib/tests/check-eval.nix b/lib/tests/check-eval.nix
deleted file mode 100644
index 2ef7580e5857..000000000000
--- a/lib/tests/check-eval.nix
+++ /dev/null
@@ -1,10 +0,0 @@
-# Throws an error if any of our lib tests fail.
-
-let
-  tests = [
-    "misc"
-    "systems"
-  ];
-  all = builtins.concatLists (map (f: import (./. + "/${f}.nix")) tests);
-in
-if all == [ ] then null else throw (builtins.toJSON all)
diff --git a/lib/tests/test-with-nix.nix b/lib/tests/test-with-nix.nix
index 36db15ab32c8..4e13eef4c5b1 100644
--- a/lib/tests/test-with-nix.nix
+++ b/lib/tests/test-with-nix.nix
@@ -18,7 +18,6 @@
 pkgs.runCommand "nixpkgs-lib-tests-nix-${nix.version}"
   {
     buildInputs = [
-      (import ./check-eval.nix)
       (import ./fetchers.nix)
       (import ../path/tests {
         inherit pkgs;
