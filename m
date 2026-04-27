From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Enable systemd stage 1 by default
Date: Mon, 27 Apr 2026 16:23:31 +0000
Message-ID: <435781.c4328656911@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781#issuecomment-4328656911
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like it broke the `system-shutdown` mechanism and thus the [`systemd` NixOS test](https://hydra.nixos.org/build/326940536).

Haven't dug into this thoroughly but in order to save others time debugging, this even fails if the test has a more robust mechanism to communicate success to the test driver via block device because I suspected it might be a race condition while filesystems are unmounted.

  Here is the diff using the block device method
```diff
diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
index 98cc88a0326f..bc1ec7760aa7 100644
--- a/nixos/tests/systemd.nix
+++ b/nixos/tests/systemd.nix
@@ -13,6 +13,7 @@
       virtualisation.emptyDiskImages = [
         512
         512
+        1 # Needed for communicating status for systemd-shutdown script.
       ];
 
       environment.systemPackages = [ pkgs.cryptsetup ];
@@ -40,18 +41,7 @@
 
       systemd.shutdown.test = pkgs.writeScript "test.shutdown" ''
         #!${pkgs.runtimeShell}
-        PATH=${
-          lib.makeBinPath (
-            with pkgs;
-            [
-              util-linux
-              coreutils
-            ]
-          )
-        }
-        mount -t 9p shared -o trans=virtio,version=9p2000.L /tmp/shared
-        touch /tmp/shared/shutdown-test
-        umount /tmp/shared
+        echo shutdown-action-done > /dev/vdd
       '';
 
       systemd.services.oncalendar-test = {
@@ -184,7 +174,10 @@
       with subtest("systemd-shutdown works"):
           machine.shutdown()
           machine.wait_for_unit("multi-user.target")
-          machine.succeed("test -e /tmp/shared/shutdown-test")
+          t.assertEqual(
+            "shutdown-action-done",
+            machine.succeed("head -c20 /dev/vdd"),
+          )
 
       # Test settings from /etc/sysctl.d/50-default.conf are applied
       with subtest("systemd sysctl settings are applied"):
```
When setting `boot.initrd.systemd.enable` to `false`, the test succeeds.
