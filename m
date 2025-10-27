From: "gfriloux" <gfriloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make-single-disk-zfs-image.nix: Unable to build image - Kernel module 9p missing
Date: Mon, 27 Oct 2025 09:42:38 +0000
Message-ID: <455144.c3450357966@nixpkgs.nixlore.dev>
In-Reply-To: <455144@nixpkgs.nixlore.dev>
References: <455144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455144#issuecomment-3450357966
X-GitHub-Login: gfriloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
In order to make progress on this issue, I made a few steps that I am able to make alone:
1. fork nixpkgs
2. modify `make-single-disk-zfs-image.nix` to remove both `9p` modules from `rootModules`.
3. rebuild

It was a good thing because even if the original error is true (having an error saying the `9p` module is missing), my small analysis is completely wrong (the issue is not `9p` alone).

Even the `zfs` module throws an error.

Error logs:
```
nix build .#nixosConfigurations.build-qcow2.config.system.build.qcow2
error: builder for '/nix/store/iwlrn4nvz7rkp54j0ssi9iyrg7qf6yaq-kernel-modules-shrunk.drv' failed with exit code 1;
       last 3 log lines:
       > kernel version is 6.12.55
       > root module: zfs
       > modprobe: FATAL: Module zfs not found in directory /nix/store/wmj73pghlkkvp67kyhwfr2wgh7596b4p-kernel-modules/lib/modules/6.12.55
       For full logs, run:
         nix-store -l /nix/store/iwlrn4nvz7rkp54j0ssi9iyrg7qf6yaq-kernel-modules-shrunk.drv
error: 1 dependencies of derivation '/nix/store/phmvi9ymjm43i167w31myyhpcfbpg4yr-vm-run-stage1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jzfjaikdrin5szjpy3j875f8vaz72yfp-initrd.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yw5ncvskghnm8j9rkzqszmdjvabznpij-vm-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5a82bbqsjdzllcd08mcvi507p4fvhwqk-nixos-disk-image.drv' failed to build
error: Recipe `build` failed on line 2 with exit code 1
```

```
 kuri@Nomad  nix-vm  2-impermanence  10:08  ls -alh /nix/store/wmj73pghlkkvp67kyhwfr2wgh7596b4p-kernel-modules/lib/modules/6.12.55/extra/
dr-xr-xr-x root root  36 B  Thu Jan  1 01:00:01 1970  .
dr-xr-xr-x root root  10 B  Thu Jan  1 01:00:01 1970  ..
.r--r--r-- root root  48 KB Thu Jan  1 01:00:01 1970  spl.ko.xz
.r--r--r-- root root 1.6 MB Thu Jan  1 01:00:01 1970  zfs.ko.xz
```

The `zfs` module is in the `extra` dir.

If I rebuild with and empty  `rootModules`:
```
nix build .#nixosConfigurations.build-qcow2.config.system.build.qcow2
error: builder for '/nix/store/l31n5f8cjxv0inp930mnk2hb1q2aqz31-kernel-modules-shrunk.drv' failed with exit code 1;
       last 3 log lines:
       > kernel version is 6.12.55
       > lib/firmware/edid not found, skipping.
       > cp: cannot stat '/nix/store/wmj73pghlkkvp67kyhwfr2wgh7596b4p-kernel-modules/lib/modules/6.12.55/modules.order': No such file or directory
       For full logs, run:
         nix-store -l /nix/store/l31n5f8cjxv0inp930mnk2hb1q2aqz31-kernel-modules-shrunk.drv
error: 1 dependencies of derivation '/nix/store/5wnvlapi6gy6203rsjf4j5xsz52g33ml-vm-run-stage1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wmmhlkr148k2rwylcl1wa1hpbx9qgr86-initrd.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z6dyd8lirwmvn8q5m1a2496h2i28gx8a-vm-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s6mspfvc6vgd784bdn2d95vfddi9vwzc-nixos-disk-image.drv' failed to build
error: Recipe `build` failed on line 2 with exit code 1
```

So I don't understand what is the issue actually, but I am unable to use this code.
