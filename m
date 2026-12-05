From: "Krauzer1121" <Krauzer1121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fastfetch-unwrapped: GPUs from vendors outside the embedded PCI ID list show as "Unknown Device" since #531869
Date: Sat, 05 Dec 2026 11:43:20 +0000
Message-ID: <597901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597901
X-GitHub-Login: Krauzer1121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Since fastfetch was split into `fastfetch` + `fastfetch-unwrapped` (#531869), the package is built with
`ENABLE_EMBEDDED_PCIIDS=ON` and no longer passes `CUSTOM_PCI_IDS_PATH`.

Upstream's embedded database is intentionally partial: `scripts/gen-pciids.py` keeps only a hardcoded
vendor list.
For any other vendor, fastfetch falls back to reading `pci.ids` from disk
(`src/detection/gpu/gpu_pci.c`, `loadPciIds()`), but without `FF_CUSTOM_PCI_IDS_PATH` it only tries
FHS paths like `/usr/share/hwdata/pci.ids`, which don't exist on NixOS. The lookup fails silently and
the GPU gets a synthesized name.

Example: the ASPEED BMC video controller (1a03:2000):

  nixos-26.11 (fastfetch 2.71.0): GPU 2: Unknown Device 2000 (VGA compatible)

`hwdata` 0.413 does contain the entry (`1a03  ASPEED Technology, Inc.` / `2000  ASPEED Graphics Family`),
so it is purely a packaging regression.

Before the upgrade from nixos-26.05 it was shown by name.

### Steps to reproduce

1. On a machine with a GPU whose PCI vendor is not in fastfetch's embedded list (e.g. ASPEED 1a03:2000),
   install `fastfetch` from nixos-26.11 or master.
2. Run `fastfetch -s gpu`.

### Minimal reproducer

```nix

```

### Expected behaviour

The GPU name is resolved from hwdata's pci.ids, as it was in nixos-26.05.

### Screenshots

_No response_

### Relevant log output

```console
$ fastfetch -s gpu
    GPU 1: AMD Radeon Vega Series / Radeon Vega Mobile Series [Integrated]
    GPU 2: Unknown Device 2000 (VGA compatible)

$ lspci -nnk -d 1a03:
27:00.0 PCI bridge [0604]: ASPEED Technology, Inc. AST1150 PCI-to-PCI Bridge [1a03:1150] (rev 04)
        Subsystem: ASRock Incorporation Device [1849:1150]
28:00.0 VGA compatible controller [0300]: ASPEED Technology, Inc. ASPEED Graphics Family [1a03:2000] (rev 41)
        Subsystem: ASPEED Technology, Inc. ASPEED Graphics Family [1a03:2000]
        Kernel driver in use: ast
        Kernel modules: ast
```

### Additional context

Possible fixes in pkgs/by-name/fa/fastfetch-unwrapped/package.nix:

1. `(lib.cmakeOptionType "filepath" "CUSTOM_PCI_IDS_PATH" "${hwdata}/share/hwdata/pci.ids")`
2. patch scripts/gen-pciids.py to call main(set(), ...) so all vendors are embedded

I noticed the regression on my server. An AI assistant (Claude Opus 5.5) helped me trace the cause in the nixpkgs/fastfetch sources and translate/draft this report; I reproduced the issue and ran the checks myself.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.937.dd3cfcafd316`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.11, nixos-unstable"`
 - nixpkgs: `/nix/store/13yr0nvhaqg4ary9wc90xd2vkdn7ms7y-nixos-26.11/nixos`

### Notify maintainers

@Defelo @khaneliman @luftmensch-luftmensch 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597901
