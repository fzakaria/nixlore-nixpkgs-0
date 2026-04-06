From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/crash: init
Date: Mon, 06 Apr 2026 05:41:01 +0000
Message-ID: <507180.patch.03b04e9a2863@nixpkgs.nixlore.dev>
In-Reply-To: <507180@nixpkgs.nixlore.dev>
References: <507180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507180/commits/03b04e9a286368a819a3814f572f9468f63484ba
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a basic test which runs crash on the running kernel and verifies
that the release string printed by GDB matches `uname -r`.
---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/crash.nix             | 37 +++++++++++++++++++++++++++++++
 pkgs/by-name/cr/crash/package.nix |  6 ++++-
 3 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/crash.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a02c12f93e92..0e8935b6ebc4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -516,6 +516,7 @@ in
   };
   coturn = runTest ./coturn.nix;
   couchdb = runTest ./couchdb.nix;
+  crash = runTest ./crash.nix;
   credentials-fwcfg = runTest {
     imports = [ ./credentials.nix ];
     _module.args.mechanism = "fw_cfg";
diff --git a/nixos/tests/crash.nix b/nixos/tests/crash.nix
new file mode 100644
index 000000000000..9d2a76aab659
--- /dev/null
+++ b/nixos/tests/crash.nix
@@ -0,0 +1,37 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  name = "crash";
+  meta.maintainers = with lib.maintainers; [ al3xtjames ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      boot.crashDump.enable = true;
+
+      environment.systemPackages = with pkgs; [
+        crash
+      ];
+    };
+
+  testScript =
+    let
+      vmlinux = "${config.nodes.machine.boot.kernelPackages.kernel.dev}/vmlinux";
+      crashrc = pkgs.writeText "crashrc" ''
+        printf "%s\n", init_uts_ns.name.release > release.txt
+        exit
+      '';
+    in
+    ''
+      machine.start(allow_reboot=True)
+
+      with subtest("Live debugging succeeds"):
+        machine.succeed("crash /proc/kcore ${vmlinux} -i ${crashrc}")
+        assert machine.succeed("cat release.txt") == machine.succeed("uname -r")
+    '';
+}
diff --git a/pkgs/by-name/cr/crash/package.nix b/pkgs/by-name/cr/crash/package.nix
index 7b966c7816a0..1cb07808c5e7 100644
--- a/pkgs/by-name/cr/crash/package.nix
+++ b/pkgs/by-name/cr/crash/package.nix
@@ -27,6 +27,7 @@
   zlib,
   zstd,
   nix-update-script,
+  nixosTests,
 }:
 
 let
@@ -118,7 +119,10 @@ stdenv.mkDerivation (finalAttrs: {
     installManPage crash.8
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.crash = nixosTests.crash;
+  };
 
   meta = {
     description = "Linux kernel crash utility";
