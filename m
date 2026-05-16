From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Enable systemd stage 1 by default
Date: Sat, 16 May 2026 16:47:06 +0000
Message-ID: <435781.c4467493439@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781#issuecomment-4467493439
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisecting the failure of `nixosTests.systemd` (https://hydra.nixos.org/build/328796380) points to 5620d245adf03c58b74f803031ba2a85d204db31.

~~As far as i can tell, shutdown scripts are simply not being executed with systemd initrd at all, i am unsure about how to repair this. It is a regression, so we should *probably* do something about it.~~

@aszlig reportedthis in https://github.com/NixOS/nixpkgs/pull/435781#issuecomment-4328656911.

I also attempted switching success detection to a simple log message:
Details
```diff
diff --git a/nixos/tests/systemd.nix b/nixos/tests/systemd.nix
index 98cc88a0326f..8f5ece1eb2ed 100644
--- a/nixos/tests/systemd.nix
+++ b/nixos/tests/systemd.nix
@@ -40,18 +40,8 @@
 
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
+        PATH=${lib.makeBinPath [ pkgs.systemd ]}
+        echo "nixos shutdown script executed" | systemd-cat -t nixos-test
       '';
 
       systemd.services.oncalendar-test = {
@@ -182,9 +172,11 @@
           machine.fail("hostnamectl set-hostname machine-all")
 
       with subtest("systemd-shutdown works"):
+          machine.succeed("test -e /etc/systemd/system-shutdown/test") # shutdown script exists
           machine.shutdown()
           machine.wait_for_unit("multi-user.target")
-          machine.succeed("test -e /tmp/shared/shutdown-test")
+          console_log = machine.get_console_log()
+          assert "nixos shutdown script executed" in console_log
 
       # Test settings from /etc/sysctl.d/50-default.conf are applied
       with subtest("systemd sysctl settings are applied"):

```
After discussion on matrix:
Related to https://github.com/systemd/systemd/pull/38767
Apparently only really relevant in tests, because of weirdness with 9p and MNT_FORCE.
