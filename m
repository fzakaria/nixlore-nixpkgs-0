From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux kernel: zram / zswap module should default to upstream default algorithm
Date: Sat, 14 Mar 2026 06:13:54 +0000
Message-ID: <499759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499759
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

# nixpkgs should not change upstream kernel compression defaults for zram/zswap

NixOS generally aims to mirror upstream kernel performance defaults unless there is a clear reason to diverge. Changing these defaults effectively introduces a distribution‑level policy choice, so it may be worth considering whether this behavior should instead follow the upstream kernel.

Relevant lines in nixpkgs:

https://github.com/NixOS/nixpkgs/blob/5d6b69b5ce9a26351f82d622544c5cabbbfe7653/pkgs/os-specific/linux/kernel/common-config.nix#L1039-L1054

```
ZRAM_DEF_COMP_ZSTD = whenAtLeast "5.11" yes;
ZSWAP_COMPRESSOR_DEFAULT_ZSTD = lib.mkOptionDefault yes;
```

These change upstream kernel compression defaults for **zram** and **zswap**.

## ZRAM

`ZRAM_DEF_COMP_ZSTD` changes the kernel compile‑time default compressor used when the `zram` module loads.

Upstream default:

```
lzo-rle
```

Reference:

[https://github.com/torvalds/linux/blob/1c9982b4961334c1edb0745a04cabd34bc2de675/drivers/block/zram/Kconfig#L62](https://github.com/torvalds/linux/blob/1c9982b4961334c1edb0745a04cabd34bc2de675/drivers/block/zram/Kconfig#L62)

Most distributions that prefer another compressor override it in **userspace** (e.g. `systemd-zram-generator`) rather than modifying the kernel default.

When zram is enabled via the NixOS module, the compressor is also configured in userspace ([zramSwap.algorithm](https://search.nixos.org/options?channel=unstable&query=zram&show=zramSwap.algorithm)). If the goal is to follow upstream behavior, the userspace default should remain **unset (null)** so the kernel default is used instead of forcing `zstd`.

## ZSWAP

`ZSWAP_COMPRESSOR_DEFAULT_ZSTD` changes the default compressor for zswap.

Upstream default: `lzo`

Reference:

[https://github.com/torvalds/linux/blob/1c9982b4961334c1edb0745a04cabd34bc2de675/mm/Kconfig#L62](https://github.com/torvalds/linux/blob/1c9982b4961334c1edb0745a04cabd34bc2de675/mm/Kconfig#L62)

As with zram, modifying this in kernel config introduces a distro policy choice rather than preserving upstream behavior.

## Rationale

If NixOS prefers different defaults for these subsystems, it may be helpful to support that choice with benchmarks, testing across hardware classes, or an upstream discussion proposing the change.

Otherwise, keeping the kernel defaults aligned with upstream and avoiding a userspace default compressor would allow the upstream kernel behavior to apply unless a user explicitly overrides it.

If there is historical context or prior discussion explaining why these defaults were changed in nixpkgs, I would be very interested to learn about it.

🤝

### Steps to reproduce

> cat /sys/block/zram0/comp_algorithm
cat: /sys/block/zram0/comp_algorithm: No such file or directory

> sudo modprobe zram

> cat /sys/block/zram0/comp_algorithm
lzo-rle lzo lz4 lz4hc [zstd] deflate 842



### Expected behaviour

[lzo-rle] lzo lz4 lz4hc zstd deflate 842

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.74, NixOS, 25.11 (Xantusia), 25.11.20260306.71caefc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/3x925rhb3gjikmqkyqigjcdfqm1hsn6a-source`


### Notify maintainers

@NixOS/linux-kernel 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499759
