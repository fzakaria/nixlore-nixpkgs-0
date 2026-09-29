From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests: remove kvm support from virtualbox test
Date: Tue, 29 Sep 2026 08:55:46 +0000
Message-ID: <568184.patch.af302a75a53c@nixpkgs.nixlore.dev>
In-Reply-To: <568184@nixpkgs.nixlore.dev>
References: <568184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568184/commits/af302a75a53cbc4b19bc7ee0dba9af1d35241986
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This represents no functional change, because the test in question was
never enabled by default.
---
 nixos/tests/virtualbox.nix | 37 ++++---------------------------------
 1 file changed, 4 insertions(+), 33 deletions(-)

diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
index ad82fb2da7f4..6e38a25581f0 100644
--- a/nixos/tests/virtualbox.nix
+++ b/nixos/tests/virtualbox.nix
@@ -4,7 +4,6 @@
   pkgs ? import ../.. { inherit system config; },
   debug ? false,
   enableUnfree ? false,
-  enableKvm ? false,
   use64bitGuest ? true,
 }:
 
@@ -410,16 +409,10 @@ let
             ++ vmConfigs;
           virtualisation.memorySize = 2048;
 
-          virtualisation.qemu.options =
-            let
-              # IvyBridge is reasonably ancient to be compatible with recent
-              # Intel/AMD hosts and sufficient for the KVM flavor.
-              guestCpu = if config.virtualisation.virtualbox.host.enableKvm then "IvyBridge" else "kvm64";
-            in
-            [
-              "-cpu"
-              "${guestCpu},svm=on,vmx=on"
-            ];
+          virtualisation.qemu.options = [
+            "-cpu"
+            "kvm64,svm=on,vmx=on"
+          ];
 
           test-support.displayManager.auto.user = "alice";
           users.users.alice.extraGroups =
@@ -483,27 +476,6 @@ let
       destroy_vm_testExtensionPack()
     '';
   };
-
-  kvmTests =
-    mapAttrs
-      (mkVBoxTest {
-        enableKvm = true;
-
-        # Once the KVM version supports these, we can enable them.
-        addNetworkInterface = false;
-        enableHardening = false;
-      } vboxVMs)
-      {
-        kvm-headless = ''
-          create_vm_headless()
-          machine.succeed(ru("VBoxHeadless --startvm headless >&2 & disown %1"))
-          wait_for_startup_headless()
-          wait_for_vm_boot_headless()
-          shutdown_vm_headless()
-          destroy_vm_headless()
-        '';
-      };
-
 in
 mapAttrs (mkVBoxTest { } vboxVMs) {
   simple-gui = ''
@@ -616,5 +588,4 @@ mapAttrs (mkVBoxTest { } vboxVMs) {
     destroy_vm_test2()
   '';
 }
-// (optionalAttrs enableKvm kvmTests)
 // (optionalAttrs enableUnfree unfreeTests)
