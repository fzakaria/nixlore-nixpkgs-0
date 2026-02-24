From: "gerwin3" <gerwin3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-open
Date: Tue, 24 Feb 2026 10:49:33 +0000
Message-ID: <493618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493618
X-GitHub-Login: gerwin3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Config for kernel:

```
boot.kernelPackages = pkgs.linuxPackages_latest;
```

Config for NVIDIA driver:

```
{ config, ... }:

{
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware = {
    graphics.enable = true;

    nvidia = {
      modesetting.enable = true;
      nvidiaSettings = true;
      open = true;
      package = config.boot.kernelPackages.nvidiaPackages.latest;
      powerManagement = {
        enable = false;
        finegrained = false;
      };
    };
  };
}
```

The combination of latest kernel and latest NVIDIA open driver currently fails to build.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
+ sudo nixos-rebuild switch
building the system configuration...
error: Cannot build '/nix/store/ajqw2fm73yw003fcicsc0v4jjk5pdf15-nvidia-open-6.19.3-590.48.01.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/y50zcqybxcdqgj4qqy9h1rv7yg5rp31f-nvidia-open-6.19.3-590.48.01
       Last 25 log lines:
       > make[5]: *** Waiting for unfinished jobs....
       > nvidia-uvm/uvm_hmm.c: In function 'fill_dst_pfn':
       > nvidia-uvm/uvm_hmm.c:2143:9: error: too few arguments to function 'zone_device_page_init'; expected 3, have 1
       >  2143 |         zone_device_page_init(dpage);
       >       |         ^~~~~~~~~~~~~~~~~~~~~
       > In file included from /nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/include/linux/mm.h:33,
       >                  from ././common/inc/nv-pgprot.h:30,
       >                  from ././common/inc/nv-linux.h:33,
       >                  from nvidia-uvm/uvm_linux.h:40,
       >                  from nvidia-uvm/uvm_common.h:43,
       >                  from nvidia-uvm/uvm_va_block_types.h:27,
       >                  from nvidia-uvm/uvm_hmm.h:29,
       >                  from nvidia-uvm/uvm_hmm.c:24:
       > /nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/include/linux/memremap.h:227:6: note: declared here
       >   227 | void zone_device_page_init(struct page *page, struct dev_pagemap *pgmap,
       >       |      ^~~~~~~~~~~~~~~~~~~~~
       > make[5]: *** [/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/scripts/Makefile.build:289: nvidia-uvm/uvm_hmm.o] Error 1
       > make[4]: *** [/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/Makefile:2055: .] Error 2
       > make[3]: *** [/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/kernel-open'
       > make[2]: *** [Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/m5ya7nan3zv38v0vzxchfcm0ryjnkmmh-linux-6.19.3-dev/lib/modules/6.19.3/source'
       > make[1]: *** [Makefile:138: modules] Error 2
       > make[1]: Leaving directory '/build/source/kernel-open'
       > make: *** [Makefile:59: modules] Error 2
       For full logs, run:
         nix log /nix/store/ajqw2fm73yw003fcicsc0v4jjk5pdf15-nvidia-open-6.19.3-590.48.01.drv
error: Cannot build '/nix/store/sv2xjjb01mzk69zbkz2p902zz6smpagp-linux-6.19.3-modules.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j9lcvg8584q5b3bbzz1y2dh41saadpr5-linux-6.19.3-modules
error: Build failed due to failed dependency
error: Cannot build '/nix/store/6chhln4mb0k0wyjksfiifw19mbccnizm-linux-6.19.3-modules-shrunk.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mpcs7a3gg24nhnrg92zhz6x6z6az9jwi-linux-6.19.3-modules-shrunk
error: Cannot build '/nix/store/h19gg2fyqk3c6sznhxsc01bmvphqbmjg-nixos-system-gerwin-desktop-26.05.20260223.2fc6539.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/539gvk48wqp4p6szmfnrij953rfyzv5x-nixos-system-gerwin-desktop-26.05.20260223.2fc6539
error: Build failed due to failed dependency
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."gerwin-desktop".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260204.00c21e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.33.1+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ih9vmk2a3mrk6vhmibqzji6kjc6parzp-source`

### Notify maintainers

@NickCao 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493618
