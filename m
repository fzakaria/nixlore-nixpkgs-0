From: "sincorchetes" <sincorchetes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxKernel.packages.linux_zen.nvidia_x11_vulkan_beta: Failed to compile
Date: Mon, 29 Sep 2025 08:59:10 +0000
Message-ID: <447119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447119
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I cannot compile the driver with the following options:

```

{
  
  services = {
    xserver = {
      videoDrivers = [ "nvidia" ];
    };
  };

  hardware= {
    nvidia = {
      package = pkgs.linuxPackages_zen.nvidia_x11_vulkan_beta; 
      modesetting = {
        enable = true;
      };
      powerManagement = {
        enable = true;
        finegrained = false;
      };
      open = true;
      nvidiaSettings = true;
    };
  };
}
```

### Steps to reproduce

Run the switch to perform changes in the system with the new NVIDIA Open Drivers 

### Expected behaviour

Finish the compile

### Screenshots

_No response_

### Relevant log output

```console
building the system configuration...
error: builder for '/nix/store/1ln1si7941i0gs2lrhysx4j9ajfixyjg-nvidia-open-6.16.7-570.123.14.drv' failed with exit code 2;
       last 25 log lines:
       > compilation terminated.
       > make[5]: *** [/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source/scripts/Makefile.build:287: nvidia/nv.o] Error 1
       > nvidia/nv-dmabuf.c:24:10: fatal error: nv-dmabuf.h: No such file or directory
       >    24 | #include "nv-dmabuf.h"
       >       |          ^~~~~~~~~~~~~
       > compilation terminated.
       > make[5]: *** [/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source/scripts/Makefile.build:287: nvidia/nv-dmabuf.o] Error 1
       > nvidia/nv-pci.c:25:10: fatal error: nv-pci-types.h: No such file or directory
       >    25 | #include "nv-pci-types.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[5]: *** [/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source/scripts/Makefile.build:287: nvidia/nv-pci.o] Error 1
       > nvidia/nv-i2c.c:28:10: fatal error: os-interface.h: No such file or directory
       >    28 | #include "os-interface.h"
       >       |          ^~~~~~~~~~~~~~~~
       > compilation terminated.
       > make[5]: *** [/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source/scripts/Makefile.build:287: nvidia/nv-i2c.o] Error 1
       > make[4]: *** [/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source/Makefile:2001: .] Error 2
       > make[3]: *** [/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/kernel-open'
       > make[2]: *** [Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/i5y91kd6d2wag0imgcx74lxb5l3ci334-linux-zen-6.16.7-dev/lib/modules/6.16.7-zen1/source'
       > make[1]: *** [Makefile:115: modules] Error 2
       > make[1]: Leaving directory '/build/source/kernel-open'
       > make: *** [Makefile:59: modules] Error 2
       For full logs, run:
         nix log /nix/store/1ln1si7941i0gs2lrhysx4j9ajfixyjg-nvidia-open-6.16.7-570.123.14.drv
error: 1 dependencies of derivation '/nix/store/0gh6c6pfjmcvkbfbkwn355ln7iixq340-linux-zen-6.16.7-modules.drv' failed to build
error (ignored): error: cannot unlink "/tmp/nix-build-nvidia-x11-570.123.14-6.16.7.drv-0/build/NVIDIA-Linux-x86_64-570.123.14/kernel": Directory not empty
error: 1 dependencies of derivation '/nix/store/fkxs2qndqvnhmg6fvvnqjn4dhiq8d6n2-nixos-system-tank0-25.05.20250925.25e53aa.drv' failed to build
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.05 (Warbler), 25.05.20250925.25e53aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/vsa2x9ddj2gw260mj0v2ww4iwfny17vf-source`
```

### Notify maintainers


@NickCao 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/447119
