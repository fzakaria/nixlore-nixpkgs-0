From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.qemu-user
Date: Tue, 25 Nov 2025 05:01:48 +0000
Message-ID: <464805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464805
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build the package

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
/nix/store/2hqmis5mggb8vz56c9d09z1aw7vh1cif-nettle-static-aarch64-unknown-linux-musl-3.10.2/lib/libnettle.a(fat-arm64.o): in function `fat_init':
(.text.startup+0x15c): relocation truncated to fit: R_AARCH64_LD64_GOTPAGE_LO15 against symbol `_nettle_aes256_decrypt_arm64' defined in .text section in /nix/store/2hqmis5mggb8vz56c9d09z1aw7vh1cif-nettle-static-aarch64-unknown-linux-musl-3.10.2/lib/libnettle.a(aes256-decrypt-2.o)
/nix/store/1p0kwdn3f8zr5drzf1fcwg1jsng8whrj-aarch64-unknown-linux-musl-binutils-2.44/bin/aarch64-unknown-linux-musl-ld: (.text.startup+0x15c): warning: too many GOT entries for -fpic, please recompile with -fPIC
/nix/store/1p0kwdn3f8zr5drzf1fcwg1jsng8whrj-aarch64-unknown-linux-musl-binutils-2.44/bin/aarch64-unknown-linux-musl-ld: final link failed
collect2: error: ld returned 1 exit status
[2450/2451] Compiling C object libqemu-aarch64_be-linux-user.a.p/target_arm_tcg_sve_helper.c.o
ninja: build stopped: subcommand failed.
```

### Additional context

Found this with `imageOptions.enableBinfmt = true;` in disko while cross compiling from aarch64-linux to riscv64-linux

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11.20251119.6c634f7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.13.2) 2.32.4`
 - nixpkgs: `/nix/store/hbmffmfg8gnp2ahfw29w1y4avzqsliyn-source`

### Notify maintainers

@alyssais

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464805
