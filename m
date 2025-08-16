From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-initrd: silence various warnings
Date: Sat, 16 Aug 2025 00:20:05 +0000
Message-ID: <432704.c3193051896@nixpkgs.nixlore.dev>
In-Reply-To: <432704@nixpkgs.nixlore.dev>
References: <432704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432704#issuecomment-3193051896
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue. We set `console=tty0` in the test framework, which means a lot of super early systemd messages get swallowed. In principle this is supposed to be ok because we redirect the journal to the serial console, but in this case the error is too early for the journal to have started. That error says:

```
[!!!!!!] Refusing to run in unsupported envi…ment where /usr/ is not populated.
```

So this fixes it.

```diff
diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 394cbb487b..ffce5e7e0d 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -506,6 +506,8 @@
 
         "/bin".source = "${initrdBinEnv}/bin";
         "/sbin".source = "${initrdBinEnv}/sbin";
+        "/usr/bin".source = "${initrdBinEnv}/bin";
+        "/usr/sbin".source = "${initrdBinEnv}/sbin";
 
         "/etc/sysctl.d/nixos.conf".text = "kernel.modprobe = /sbin/modprobe";
         "/etc/modprobe.d/systemd.conf".source = "${cfg.package}/lib/modprobe.d/systemd.conf";
diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
index e0a415a09b..35fd66e89d 100644
--- a/pkgs/build-support/kernel/make-initrd-ng.nix
+++ b/pkgs/build-support/kernel/make-initrd-ng.nix
@@ -100,7 +100,7 @@
     ++ lib.optional makeUInitrd ubootTools;
   })
   ''
-    mkdir -p ./root/{run,tmp,usr,var/empty}
+    mkdir -p ./root/{run,tmp,var/empty}
     ln -s ../run ./root/var/run
     make-initrd-ng "$contentsPath" ./root
     mkdir "$out"
```
