From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.tasty: set -j value matching $NIX_BUILD_CORES
Date: Tue, 07 Apr 2026 11:55:57 +0000
Message-ID: <507578.patch.51c7c92226dd@nixpkgs.nixlore.dev>
In-Reply-To: <507578@nixpkgs.nixlore.dev>
References: <507578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507578/commits/51c7c92226dd357f4bdb58118b33190f6b3f75a1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tasty-1.5.4 automatically enables test suite parallelism when the test
suite is compiled with -threaded. This is a good opportunity to make
sure (as we should with other test frameworks) that we don't use more
threads than we should. (On Hydra builders we typically have
$NIX_BUILD_CORES set to 2 while the machines have more than 32 cores.)
---
 .../haskell-modules/configuration-nix.nix     | 20 +++++++++++++++++++
 .../haskell-modules/generic-builder.nix       |  4 +++-
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index f88ad83dd957..d9ad578917d7 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -876,6 +876,26 @@ builtins.intersectAttrs super {
       ++ lib.optionals (!(pkgs.stdenv.hostPlatform.isAarch64 || pkgs.stdenv.hostPlatform.isx86_64)) [
         self.unbounded-delays
       ];
+
+    setupHooks = drv.setupHooks or [ ] ++ [
+      (pkgs.makeSetupHook
+        {
+          name = "tasty-set-parallelism-hook";
+          substitutions.shell = pkgs.bash + pkgs.bash.shellPath;
+        }
+        (
+          pkgs.writeScript "tasty-set-parallelism-hook.sh" ''
+            #!@shell@
+
+            _tastySetParallelismHook() {
+              prependToVar checkFlagsArray -j$NIX_BUILD_CORES
+            }
+
+            preCheckHooks+=(_tastySetParallelismHook)
+          ''
+        )
+      )
+    ];
   }) super.tasty;
 
   tasty-discover = overrideCabal (drv: {
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 4d12e580a9c5..abaa78dffc41 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -202,6 +202,7 @@ in
   preFixup ? null,
   postFixup ? null,
   shellHook ? "",
+  setupHooks ? [ ],
   coreSetup ? false, # Use only core packages to build Setup.hs.
   useCpphs ? false,
   hardeningDisable ? null,
@@ -1063,7 +1064,7 @@ lib.fix (
             ghcCommandCaps = lib.toUpper ghcCommand';
           in
           runCommandCC name {
-            inherit shellHook;
+            inherit shellHook setupHooks;
 
             depsBuildBuild = lib.optional isCross ghcEnvForBuild;
             nativeBuildInputs = [
@@ -1137,5 +1138,6 @@ lib.fix (
     // optionalAttrs (__darwinAllowLocalNetworking || args ? __darwinAllowLocalNetworking) {
       inherit __darwinAllowLocalNetworking;
     }
+    // optionalAttrs (args ? setupHooks) { inherit setupHooks; }
   )
 )
