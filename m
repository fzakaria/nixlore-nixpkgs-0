From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/tests/containers-imperative-no-daemon: init
Date: Tue, 08 Sep 2026 11:16:19 +0000
Message-ID: <561227.patch.e9292bf5a6ed@nixpkgs.nixlore.dev>
In-Reply-To: <561227@nixpkgs.nixlore.dev>
References: <561227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561227/commits/e9292bf5a6ed7f955fc6c69225f992f890228ad8
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 +
 .../tests/containers-imperative-no-daemon.nix | 17 ++++++++++
 nixos/tests/containers-imperative.nix         | 32 +++++++++++++++----
 3 files changed, 44 insertions(+), 6 deletions(-)
 create mode 100644 nixos/tests/containers-imperative-no-daemon.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7935904ddb11..c06783aefafb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -470,6 +470,7 @@ in
   containers-gateway = runTest ./containers-gateway.nix;
   containers-hosts = runTest ./containers-hosts.nix;
   containers-imperative = runTest ./containers-imperative.nix;
+  containers-imperative-no-daemon = runTest ./containers-imperative-no-daemon.nix;
   containers-ip = runTest ./containers-ip.nix;
   containers-ipv6-slaac = runTest ./containers-ipv6-slaac.nix;
   containers-macvlans = runTest ./containers-macvlans.nix;
diff --git a/nixos/tests/containers-imperative-no-daemon.nix b/nixos/tests/containers-imperative-no-daemon.nix
new file mode 100644
index 000000000000..d7432b72a53a
--- /dev/null
+++ b/nixos/tests/containers-imperative-no-daemon.nix
@@ -0,0 +1,17 @@
+{ lib, ... }: {
+  imports = [ ./containers-imperative.nix ];
+  name = lib.mkForce "containers-imperative-no-daemon";
+  test-nix-in-container = false;
+  nodes.machine =
+    { config, ... }:
+    {
+      nix.daemon.enable = false;
+      assertions = [
+        # no mkForce trickery
+        {
+          assertion = !config.nix.daemon.enable;
+          message = "test failed: nix.daemon.enable has override";
+        }
+      ];
+    };
+}
diff --git a/nixos/tests/containers-imperative.nix b/nixos/tests/containers-imperative.nix
index 67f6b1f7043b..c3943f8ef8d9 100644
--- a/nixos/tests/containers-imperative.nix
+++ b/nixos/tests/containers-imperative.nix
@@ -1,4 +1,9 @@
-{ pkgs, lib, ... }:
+test@{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
 {
   name = "containers-imperative";
   meta = {
@@ -6,6 +11,19 @@
       aszlig
     ];
   };
+  imports = [
+    {
+      options.test-nix-in-container = lib.mkOption {
+        type = lib.types.bool;
+        description = ''
+          Whether to test nix inside the container.
+          We also run this test without daemon, in which case that won't work.
+          Activated by `./containers-imperative-no-daemon.nix`.
+        '';
+        default = true;
+      };
+    }
+  ];
 
   nodes.machine =
     {
@@ -131,11 +149,13 @@
       with subtest("Execute commands via the root shell"):
           assert "Linux" in machine.succeed(f"nixos-container run {id1} -- uname")
 
-      with subtest("Execute a nix command via the root shell. (regression test for #40355)"):
-          machine.succeed(
-              f"nixos-container run {id1} -- nix-instantiate -E "
-              + '\'derivation { name = "empty"; builder = "false"; system = "false"; }\' '
-          )
+      ${lib.optionalString test.config.test-nix-in-container ''
+        with subtest("Execute a nix command via the root shell. (regression test for #40355)"):
+            machine.succeed(
+                f"nixos-container run {id1} -- nix-instantiate -E "
+                + '\'derivation { name = "empty"; builder = "false"; system = "false"; }\' '
+            )
+      ''}
 
       with subtest("Stop and start (regression test for #4989)"):
           machine.succeed(f"nixos-container stop {id1}")
