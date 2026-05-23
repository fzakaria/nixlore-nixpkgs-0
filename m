From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/30] nixosTests.simple-vm: rename from nixosTests.simple
Date: Sat, 23 May 2026 11:53:07 +0000
Message-ID: <523327.patch.244b70040392@nixpkgs.nixlore.dev>
In-Reply-To: <523327@nixpkgs.nixlore.dev>
References: <523327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523327/commits/244b70040392ab04d0e570d984e1b654a8f58d77
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

renamed because we now have different kinds of tests
---
 ci/eval/compare/default.nix                      |  2 +-
 ci/eval/outpaths.nix                             |  2 +-
 ci/github-script/check-target-branch.js          |  2 +-
 nixos/release-combined.nix                       |  2 +-
 nixos/release-small.nix                          |  4 ++--
 nixos/tests/all-tests.nix                        |  2 +-
 nixos/tests/nixos-test-driver/skip-typecheck.nix |  2 +-
 nixos/tests/simple-vm.nix                        | 11 +++++++++++
 nixos/tests/simple.nix                           | 11 -----------
 9 files changed, 19 insertions(+), 19 deletions(-)
 create mode 100644 nixos/tests/simple-vm.nix
 delete mode 100644 nixos/tests/simple.nix

diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
index 4d651afe092e..1e1036e8da9f 100644
--- a/ci/eval/compare/default.nix
+++ b/ci/eval/compare/default.nix
@@ -188,7 +188,7 @@ let
             kernel: rebuilds: lib.nameValuePair "10.rebuild-${kernel}-stdenv" (lib.elem "stdenv" rebuilds)
           ) rebuildsByKernel
           // {
-            "10.rebuild-nixos-tests" = lib.elem "nixosTests.simple" (extractPackageNames diffAttrs.rebuilds);
+            "10.rebuild-nixos-tests" = lib.elem "nixosTests.simple-vm" (extractPackageNames diffAttrs.rebuilds);
           };
       }
     );
diff --git a/ci/eval/outpaths.nix b/ci/eval/outpaths.nix
index 6c29ff403b47..577ecfc4d18a 100755
--- a/ci/eval/outpaths.nix
+++ b/ci/eval/outpaths.nix
@@ -108,6 +108,6 @@ in
 tweak (
   (removeAttrs nixpkgsJobs blacklist)
   // {
-    nixosTests = lib.filterAttrs (name: _: name == "simple") nixosJobs.tests;
+    nixosTests = lib.filterAttrs (name: _: name == "simple-vm") nixosJobs.tests;
   }
 )
diff --git a/ci/github-script/check-target-branch.js b/ci/github-script/check-target-branch.js
index cdb2670aeac0..8a3dd0456944 100644
--- a/ci/github-script/check-target-branch.js
+++ b/ci/github-script/check-target-branch.js
@@ -99,7 +99,7 @@ async function checkTargetBranch({ github, context, core, dry }) {
     ...Object.values(changed.rebuildCountByKernel),
   )
   const rebuildsAllTests =
-    changed.attrdiff.changed.includes('nixosTests.simple')
+    changed.attrdiff.changed.includes('nixosTests.simple-vm')
 
   // https://github.com/NixOS/nixpkgs/pull/481205#issuecomment-3790123921
   // These should go to staging-nixos instead of master,
diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 40eb4a0d34ae..faa47068e706 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -202,7 +202,7 @@ rec {
         (onFullSupported "nixos.tests.proxy")
         (onFullSupported "nixos.tests.sddm.default")
         (onFullSupported "nixos.tests.shadow")
-        (onFullSupported "nixos.tests.simple")
+        (onFullSupported "nixos.tests.simple-vm")
         (onFullSupported "nixos.tests.sway")
         (onFullSupported "nixos.tests.switchTest")
         (onFullSupported "nixos.tests.udisks2")
diff --git a/nixos/release-small.nix b/nixos/release-small.nix
index 461afb49d4db..a6a3addd3bfc 100644
--- a/nixos/release-small.nix
+++ b/nixos/release-small.nix
@@ -67,7 +67,7 @@ rec {
         php
         predictable-interface-names
         proxy
-        simple
+        simple-vm
         ;
       latestKernel = {
         inherit (nixos'.tests.latestKernel)
@@ -165,7 +165,7 @@ rec {
           "nixos.tests.predictable-interface-names.unpredictable"
           "nixos.tests.predictable-interface-names.unpredictableNetworkd"
           "nixos.tests.proxy"
-          "nixos.tests.simple"
+          "nixos.tests.simple-vm"
           "nixpkgs.jdk"
           "nixpkgs.tests.stdenv.tests-stdenv-gcc-stageCompare"
           "nixpkgs.opensshTest"
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3475d14e7f26..644dfc90e7e7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1508,7 +1508,7 @@ in
   shoko = import ./shoko.nix { inherit runTest; };
   signal-desktop = runTest ./signal-desktop.nix;
   silverbullet = runTest ./silverbullet.nix;
-  simple = runTest ./simple.nix;
+  simple-vm = runTest ./simple-vm.nix;
   sing-box = runTest ./sing-box.nix;
   sks = runTest ./sks.nix;
   slimserver = runTest ./slimserver.nix;
diff --git a/nixos/tests/nixos-test-driver/skip-typecheck.nix b/nixos/tests/nixos-test-driver/skip-typecheck.nix
index b36e4a819693..887cab290389 100644
--- a/nixos/tests/nixos-test-driver/skip-typecheck.nix
+++ b/nixos/tests/nixos-test-driver/skip-typecheck.nix
@@ -1,5 +1,5 @@
 /**
-  nixosTests.simple, but with skipTypeCheck.
+  nixosTests.simple-vm, but with skipTypeCheck.
   This catches regressions in the wiring, e.g.
   https://github.com/NixOS/nixpkgs/pull/511225
 */
diff --git a/nixos/tests/simple-vm.nix b/nixos/tests/simple-vm.nix
new file mode 100644
index 000000000000..51fe6b596d29
--- /dev/null
+++ b/nixos/tests/simple-vm.nix
@@ -0,0 +1,11 @@
+{
+  name = "simple-vm";
+
+  nodes.machine = { };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+    machine.shutdown()
+  '';
+}
diff --git a/nixos/tests/simple.nix b/nixos/tests/simple.nix
deleted file mode 100644
index f9b9db05302b..000000000000
--- a/nixos/tests/simple.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  name = "simple";
-
-  nodes.machine = { };
-
-  testScript = ''
-    start_all()
-    machine.wait_for_unit("multi-user.target")
-    machine.shutdown()
-  '';
-}
