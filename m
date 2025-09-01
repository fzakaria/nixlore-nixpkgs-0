From: "papanito" <papanito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evdi: builder for '/nix/store/nlr8dsf7glg4x46acv7ls38pmb8dcvck-evdi-1.14.10.drv' failed with exit code 2;
Date: Mon, 01 Sep 2025 05:40:27 +0000
Message-ID: <439073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439073
X-GitHub-Login: papanito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

` nixos-rebuild`  fails with `builder for '/nix/store/nlr8dsf7glg4x46acv7ls38pmb8dcvck-evdi-1.14.10.drv' failed with exit code 2;` 

### Steps to reproduce

Run ` nixos-rebuild` after updating flakes using `nix flake update` 

Relevant part of my config

```nix
 boot = {
    extraModulePackages = [ config.boot.kernelPackages.evdi ];
    kernelPackages = pkgs.linuxPackages_latest;
    initrd = {
      # The set of kernel modules in the initial ramdisk used during the boot process.
      availableKernelModules = [
        "xhci_pci"
        "thunderbolt"
        "nvme"
        "usb_storage"
        "usbhid"
        "sd_mod"
      ];
      # List of modules that are always loaded by the initrd.
      kernelModules = [
        "evdi"
      ];
   ....

```

### Expected behaviour

No build error

### Screenshots

_No response_

### Relevant log output

```console
warning: Git tree '/home/papanito/Workspaces/papanito/nixos-configuration' is dirty
unpacking 2 channels...
building the system configuration...
warning: Git tree '/home/papanito/Workspaces/papanito/nixos-configuration' is dirty
error: builder for '/nix/store/nlr8dsf7glg4x46acv7ls38pmb8dcvck-evdi-1.14.10.drv' failed with exit code 2;
       last 25 log lines:
       > cc1: all warnings being treated as errors
       > make[4]: *** [/nix/store/f9iw1zgqhhxkgf863xrsxkcirfx4yf6a-linux-6.12.44-dev/lib/modules/6.12.44/source/scripts/Makefile.build:229: /build/source/module/evdi_fb.o] Error 1
       > cc1: all warnings being treated as errors
       > make[4]: *** [/nix/store/f9iw1zgqhhxkgf863xrsxkcirfx4yf6a-linux-6.12.44-dev/lib/modules/6.12.44/source/scripts/Makefile.build:229: /build/source/module/evdi_cursor.o] Error 1
       > cc1: all warnings being treated as errors
       > make[4]: *** [/nix/store/f9iw1zgqhhxkgf863xrsxkcirfx4yf6a-linux-6.12.44-dev/lib/modules/6.12.44/source/scripts/Makefile.build:229: /build/source/module/evdi_modeset.o] Error 1
       > cc1: all warnings being treated as errors
       > make[4]: *** [/nix/store/f9iw1zgqhhxkgf863xrsxkcirfx4yf6a-linux-6.12.44-dev/lib/modules/6.12.44/source/scripts/Makefile.build:229: /build/source/module/evdi_painter.o] Error 1
       > make[3]: *** [/nix/store/f9iw1zgqhhxkgf863xrsxkcirfx4yf6a-linux-6.12.44-dev/lib/modules/6.12.44/source/Makefile:1945: /build/source/module] Error 2
       > make[2]: *** [/nix/store/f9iw1zgqhhxkgf863xrsxkcirfx4yf6a-linux-6.12.44-dev/lib/modules/6.12.44/source/Makefile:224: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/f9iw1zgqhhxkgf863xrsxkcirfx4yf6a-linux-6.12.44-dev/lib/modules/6.12.44/build'
       > make[1]: *** [Makefile:87: module] Error 2
       > make[1]: Leaving directory '/build/source/module'
       > make: *** [Makefile:13: module] Error 2
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > g++ Buffer.o Card.o PyEvdi.o Stats.o -L../library -Wl,--no-undefined $(python3-config --ldflags --embed) -shared -levdi -Wl,-soname,PyEvdi$(python3-config --extension-suffix).so.1 -o PyEvdi$(python3-config --extension-suffix)
       > /nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: cannot find -levdi: No such file or directory
       > /nix/store/xrwdb41dqi2ia6lr2s61w5bzfg2m71pi-binutils-2.44/bin/ld: cannot find -levdi: No such file or directory
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:36: PyEvdi$(--extension-suffix)] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > collect2: error: ld returned 1 exit status
       > make[1]: *** [Makefile:36: PyEvdi$(python3-config)] Error 1
       > make[1]: Leaving directory '/build/source/pyevdi'
       > make: *** [Makefile:19: pyevdi] Error 2
       For full logs, run:
         nix log /nix/store/nlr8dsf7glg4x46acv7ls38pmb8dcvck-evdi-1.14.10.drv
error: 1 dependencies of derivation '/nix/store/rr5gyn23jrw8yz1m53k6w038k9q0639k-displaylink-6.1.0-17.drv' failed to build
error: 1 dependencies of derivation '/nix/store/byzzz782rb9z5yq1k8sdid3i10p6a454-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/drxrvbr6zbm3l70jvshbf1057bigjlis-nixos-system-clawfinger-25.11.20250830.d7600c7.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/papanito/Workspaces/papanito/nixos-configuration#nixosConfigurations."clawfinger".config.system.build.toplevel' --no-link' returned non-zero exit status 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250814.fbcf476`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"agenix, nixos"`
 - nixpkgs: `/nix/store/75d0qr8zvhv921ili0y2fqxa5drk9xpi-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/439073
