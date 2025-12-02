From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-open
Date: Tue, 02 Dec 2025 14:34:24 +0000
Message-ID: <467145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467145
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

enable nvidia with open drivers, rebuild

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
nvidia-open> make[4]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:2010: .] Error 2
nvidia-open> make[3]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:248: __sub-make] Error 2
nvidia-open> make[3]: Leaving directory '/build/source/kernel-open'
nvidia-open> make[2]: *** [Makefile:248: __sub-make] Error 2
nvidia-open> make[2]: Leaving directory '/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source'
nvidia-open> make[1]: *** [Makefile:138: modules] Error 2
nvidia-open> make[1]: Leaving directory '/build/source/kernel-open'
nvidia-open> make: *** [Makefile:59: modules] Error 2
error: builder for '/nix/store/c6h4i71833akq51rppr88ws9kfm0xzyh-nvidia-open-6.18-580.105.08.drv' failed with exit code 2;
       last 25 log lines:
       >   CC [M]  nvidia-uvm/uvm_perf_events.o
       >   CC [M]  nvidia-uvm/uvm_perf_module.o
       > nvidia-uvm/uvm_va_range_device_p2p.c: In function 'alloc_device_p2p_mem':
       > nvidia-uvm/uvm_va_range_device_p2p.c:363:13: error: too many arguments to function 'get_dev_pagemap'
       >   363 |             get_dev_pagemap(page_to_pfn(page), NULL);
       >       |             ^~~~~~~~~~~~~~~
       > In file included from /nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/include/linux/mm.h:33,
       >                  from ././common/inc/nv-pgprot.h:30,
       >                  from ././common/inc/nv-linux.h:33,
       >                  from nvidia-uvm/uvm_linux.h:40,
       >                  from nvidia-uvm/uvm_common.h:43,
       >                  from nvidia-uvm/uvm_va_range_device_p2p.c:24:
       > /nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/include/linux/memremap.h:214:21: note: declared here
       >   214 | struct dev_pagemap *get_dev_pagemap(unsigned long pfn);
       >       |                     ^~~~~~~~~~~~~~~
       > make[5]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/scripts/Makefile.build:287: nvidia-uvm/uvm_va_range_device_p2p.o] Error 1
       > make[5]: *** Waiting for unfinished jobs....
       > make[4]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:2010: .] Error 2
       > make[3]: *** [/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source/Makefile:248: __sub-make] Error 2
       > make[3]: Leaving directory '/build/source/kernel-open'
       > make[2]: *** [Makefile:248: __sub-make] Error 2
       > make[2]: Leaving directory '/nix/store/pyix2bwixdp8yw4qlhqv5xsxygyf6nhy-linux-6.18-dev/lib/modules/6.18.0/source'
       > make[1]: *** [Makefile:138: modules] Error 2
       > make[1]: Leaving directory '/build/source/kernel-open'
       > make: *** [Makefile:59: modules] Error 2
       For full logs, run:
        nix log /nix/store/c6h4i71833akq51rppr88ws9kfm0xzyh-nvidia-open-6.18-580.105.08.drv
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/jvnng29zlymijsna49wqma0hfx49zhx7-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9, NixOS, 26.05 (Yarara), 26.05.20251201.0d70460`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/emenel/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/emenel/.config/guix/current/etc/xdg/nix/nix.conf:/home/emenel/.guix-home/profile/etc/xdg/nix/nix.conf:/home/emenel/.guix-profile/etc/xdg/nix/nix.conf:/home/emenel/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/emenel/.nix-profile/etc/xdg/nix/nix.conf:/home/emenel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/emenel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/emenel/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gr2f1x406db7yqymv5s9bml47shnyj7k-lix-2.94.0/share`
 - nixpkgs: `/nix/store/jvnng29zlymijsna49wqma0hfx49zhx7-source`

### Notify maintainers

@NickCao 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/467145
