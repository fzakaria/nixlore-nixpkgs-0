From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.31 -> 1.32
Date: Sat, 19 Sep 2026 08:00:41 +0000
Message-ID: <564776.c5740350662@nixpkgs.nixlore.dev>
In-Reply-To: <564776@nixpkgs.nixlore.dev>
References: <564776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564776#issuecomment-5740350662
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A test defined in passthru.tests did not pass.

sigh.. are logs available somewhere?

FWIW I've always complained about rebuilding kernel for nixosTests after pahole upgrades, this ought to allow me to build a smaller kernel that actually doesn't blow up my /tmp:
```
diff --git a/nixos/tests/bpf.nix b/nixos/tests/bpf.nix
index 3419dc2aa715..a54369c29557 100644
--- a/nixos/tests/bpf.nix
+++ b/nixos/tests/bpf.nix
@@ -8,6 +8,17 @@
     {
       programs.bcc.enable = true;
       environment.systemPackages = with pkgs; [ bpftrace ];
+      boot = {
+        kernelPackages = pkgs.linuxPackagesFor (
+          pkgs.linuxManualConfig {
+            version = pkgs.linux_latest.version;
+            src = pkgs.linux_latest.src;
+            configfile = ./config-virt;
+          }
+        );
+        initrd.availableKernelModules = lib.mkForce [ ];
+        initrd.kernelModules = lib.mkForce [ ];
+      };
     };
 
   testScript = ''
```
and after 3 iterations at the config-virt content I was able to boot into that, but we really ought to have such a custom minimal base kernel somewhere, the result is simple but it's silly how long it took me to come up with...
ugh..??
```
vm-test-run-bpf> machine: must succeed: bpftrace -e 'kprobe:schedule {     printf("tgid: %d\n", ((struct task_struct*) curtask)->tgid); exit() }'
vm-test-run-bpf> machine # systemd-coredump[599]: Process 595 (bpftrace) of user 0 terminated abnormally with signal 11/SEGV, processing...
```

time to dig a bit more into that..
