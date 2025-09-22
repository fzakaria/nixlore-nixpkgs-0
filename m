From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/75] ruby-modules/testing: lib.concatLists map -> lib.concatMap
Date: Mon, 22 Sep 2025 23:31:36 +0000
Message-ID: <445357.patch.fae1483e0b42@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/fae1483e0b42d5706a29ab5abdde85ccb46a54c6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/testing/driver.nix |  2 +-
 .../development/ruby-modules/testing/testing.nix | 16 +++++++---------
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ruby-modules/testing/driver.nix b/pkgs/development/ruby-modules/testing/driver.nix
index 6ca12ee4b64f..e549ed1b5a2b 100644
--- a/pkgs/development/ruby-modules/testing/driver.nix
+++ b/pkgs/development/ruby-modules/testing/driver.nix
@@ -21,6 +21,6 @@ let
 
   tap = import ./tap-support.nix;
 
-  results = builtins.concatLists (map (file: callPackage file testTools) testFiles);
+  results = builtins.concatMap (file: callPackage file testTools) testFiles;
 in
 writeText "test-results.tap" (tap.output results)
diff --git a/pkgs/development/ruby-modules/testing/testing.nix b/pkgs/development/ruby-modules/testing/testing.nix
index ef19506e7c3c..dc42d1e4b332 100644
--- a/pkgs/development/ruby-modules/testing/testing.nix
+++ b/pkgs/development/ruby-modules/testing/testing.nix
@@ -42,16 +42,14 @@ let
   run =
     name: under: tests:
     if isList tests then
-      (concatLists (map (run name under) tests))
+      (concatMap (run name under) tests)
     else if isAttrs tests then
-      (concatLists (
-        map (
-          subName:
-          run (name + "." + subName) (if hasAttr subName under then getAttr subName under else "<MISSING!>") (
-            getAttr subName tests
-          )
-        ) (attrNames tests)
-      ))
+      (concatMap (
+        subName:
+        run (name + "." + subName) (if hasAttr subName under then getAttr subName under else "<MISSING!>") (
+          getAttr subName tests
+        )
+      ) (attrNames tests))
     else if isFunction tests then
       let
         res = tests under;
