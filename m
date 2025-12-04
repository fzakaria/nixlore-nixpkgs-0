From: "naotoo1" <naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxKernel.packages.linux_6_18.nvidia_x11: Fails to build due to get_dev_pagemap API change
Date: Thu, 04 Dec 2025 12:10:11 +0000
Message-ID: <467814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467814
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

25.11 and unstable (26.05)

### Describe the bug

The NVIDIA open kernel module (580.105.08) fails to build against kernel 6.18 due to a `get_dev_pagemap()` API change.


### Steps to reproduce


1. Use kernel 6.18:
```nix
boot.kernelPackages = pkgs.linuxPackages_latest;
```

2. Enable NVIDIA open drivers:
```nix
hardware.nvidia.open = true;
```

3. Run `sudo nixos-rebuild switch --flake .`

### Expected behaviour

Build succeeds.

### Screenshots

_No response_

### Relevant log output

```console
Build fails:


nvidia-uvm/uvm_va_range_device_p2p.c:363:13: error: too many arguments to function 'get_dev_pagemap'
  363 |             get_dev_pagemap(page_to_pfn(page), NULL);
      |             ^~~~~~~~~~~~~~~
In file included from /nix/store/.../linux-6.18-dev/lib/modules/6.18.0/source/include/linux/mm.h:33,
/nix/store/.../linux-6.18-dev/lib/modules/6.18.0/source/include/linux/memremap.h:214:21: note: declared here
  214 | struct dev_pagemap *get_dev_pagemap(unsigned long pfn);
      |                     ^~~~~~~~~~~~~~~
```

### Additional context

**Root cause:** Kernel 6.18 changed `get_dev_pagemap()` signature from 2 arguments to 1 as part of Alistair Popple's (NVIDIA) ZONE_DEVICE reference counting rework:
- Old signature: `get_dev_pagemap(unsigned long pfn, struct dev_pagemap *pgmap)`  
- New signature: `get_dev_pagemap(unsigned long pfn)`

This change removes the need for pgmap refcounting as part of a larger patch series that was merged in kernel 6.18.

**Upstream references:**
- Patch series: https://lore.kernel.org/linux-mm/cover.95ff0627bc727f2bae44bea4c00ad7a83fbbcfac.1739941374.git-series.apopple@nvidia.com/
- API removal patch: [PATCH v6 24/26] mm: Remove devmap related functions


### System metadata

```
- system: "x86_64-linux"
- host os: Linux 6.18, NixOS, 26.05 (Xantusia), 26.05.20251202.418468a
- multi-user?: yes
- sandbox: yes
- version: nix-env (Nix) 2.x.x
- channels(root): "nixos"
- nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos
```

### Notify maintainers

```nix
linuxKernel.packages.linux_6_18.nvidia_x11
linuxKernel.packages.linux_6_18.nvidia_x11_production_open
linuxKernel.packages.linux_6_18.nvidia_x11_latest_open
```

@Kiskae @NickCao 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467814
