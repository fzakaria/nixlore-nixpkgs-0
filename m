From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/testing: separate driver and runner package sets
Date: Tue, 15 Sep 2026 02:22:17 +0000
Message-ID: <563416.patch.eb45ae27d5e7@nixpkgs.nixlore.dev>
In-Reply-To: <563416@nixpkgs.nixlore.dev>
References: <563416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563416/commits/eb45ae27d5e74b1758032c38fc1fac227383a28f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow test driver to use a package set different from hostPkgs. This is
necessary to be able to run test driver inside a linux VM on darwin.
---
 nixos/lib/testing/driver-configuration.nix |  5 ++---
 nixos/lib/testing/driver.nix               | 24 ++++++++++++++++------
 2 files changed, 20 insertions(+), 9 deletions(-)

diff --git a/nixos/lib/testing/driver-configuration.nix b/nixos/lib/testing/driver-configuration.nix
index 222332d51fad..849ed95cdb43 100644
--- a/nixos/lib/testing/driver-configuration.nix
+++ b/nixos/lib/testing/driver-configuration.nix
@@ -1,7 +1,6 @@
 {
   config,
   lib,
-  hostPkgs,
   ...
 }:
 let
@@ -75,9 +74,9 @@ in
         ) (lib.attrValues config.nodes ++ lib.attrValues config.containers)
       );
       global_timeout = config.globalTimeout;
-      test_script = hostPkgs.writeText "test-script" config.testScriptString;
+      test_script = config.testDriverPkgs.writeText "test-script" config.testScriptString;
       enable_ssh_backdoor = config.sshBackdoor.enable;
     };
-    driverConfigurationFile = hostPkgs.writers.writeJSON "driverConfiguration.json" config.driverConfiguration;
+    driverConfigurationFile = config.testDriverPkgs.writers.writeJSON "driverConfiguration.json" config.driverConfiguration;
   };
 }
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index 2cdbb72bc5fe..755e60a357bd 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -13,6 +13,7 @@ let
     ;
 
   inherit (config) sshBackdoor;
+  inherit (config) testDriverPkgs;
 
   inherit (hostPkgs.stdenv.hostPlatform) isLinux;
 
@@ -59,14 +60,14 @@ let
   withChecks = lib.warnIf config.skipLint "Linting is disabled";
 
   driver =
-    hostPkgs.runCommand "nixos-test-driver-${config.name}"
+    testDriverPkgs.runCommand "nixos-test-driver-${config.name}"
       {
         # inherit testName; TODO (roberth): need this?
         nativeBuildInputs = [
-          hostPkgs.makeWrapper
+          testDriverPkgs.makeWrapper
         ]
-        ++ lib.optionals (!config.skipTypeCheck) [ hostPkgs.ty ]
-        ++ lib.optionals (!config.skipLint) [ hostPkgs.ruff ];
+        ++ lib.optionals (!config.skipTypeCheck) [ testDriverPkgs.ty ]
+        ++ lib.optionals (!config.skipLint) [ testDriverPkgs.ruff ];
         buildInputs = [ testDriver ];
         preferLocalBuild = true;
         passthru = config.passthru // {
@@ -125,8 +126,8 @@ in
     pythonTestDriverPackage = mkOption {
       description = "Package containing the python NixOS test driver implementation";
       type = types.package;
-      default = hostPkgs.nixos-test-driver;
-      defaultText = literalExpression "hostPkgs.nixos-test-driver";
+      default = config.testDriverPkgs.nixos-test-driver;
+      defaultText = literalExpression "testDriverPkgs.nixos-test-driver";
       readOnly = true;
     };
 
@@ -144,6 +145,17 @@ in
       '';
     };
 
+    testDriverPkgs = mkOption {
+      description = ''
+        Nixpkgs attrset used to build the test driver. This may differ from
+        `hostPkgs` when the test driver is executed inside a virtual machine.
+      '';
+      type = types.raw;
+      default = hostPkgs;
+      defaultText = literalExpression "hostPkgs";
+      internal = true;
+    };
+
     qemu.package = mkOption {
       description = "Which qemu package to use for the virtualisation of [{option}`nodes`](#test-opt-nodes).";
       type = types.package;
