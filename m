From: "dozed-dev" <dozed-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: linux-rpi armv7l (for Raspberry Pi 2)
Date: Mon, 24 Nov 2025 09:48:49 +0000
Message-ID: <464515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464515
X-GitHub-Login: dozed-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```bash
nix build nixpkgs#pkgsCross.armv7l-hf-multiplatform.linux_rpi2
```
for aarch64 it builds fine:
```bash
nix build nixpkgs#pkgsCross.aarch64-multiplatform.linux_rpi3
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
...
CC [M]  drivers/iio/adc/xilinx-xadc-events.o
  LD [M]  drivers/iio/adc/xilinx-xadc.o
  AR      built-in.a
  AR      vmlinux.a
  LD      vmlinux.o
  OBJCOPY modules.builtin.modinfo
  GEN     modules.builtin
  GEN     .vmlinux.objs
  MODPOST Module.symvers
ERROR: modpost: "__aeabi_uldivmod" [drivers/pwm/pwm-rp1.ko] undefined!
ERROR: modpost: "__aeabi_uldivmod" [drivers/i2c/busses/i2c-designware-core.ko] undefined!
ERROR: modpost: "__aeabi_uldivmod" [drivers/media/platform/raspberrypi/rp1_cfe/rp1-cfe.ko] undefined!
ERROR: modpost: "__aeabi_ldivmod" [drivers/media/platform/raspberrypi/rp1_cfe/rp1-cfe.ko] undefined!
make[2]: *** [../scripts/Makefile.modpost:145: Module.symvers] Error 1
make[1]: *** [/build/source/Makefile:1897: modpost] Error 2
make: *** [../Makefile:224: __sub-make] Error 2
```

### Additional context

Hi, I'm trying to cross-compile linux-rpi for armv7l-unknown-linux-gnueabihf (Raspberry Pi 2), from an x86-64 system. However, it errors out with some compiler error.
I can build it successfully from official sources in a basic nix dev shell, using the same version of rpi kernel (stable_20250916).
I suspect this is due to nixos-specific kernel config.

Also, a failed build of linux-rpi from nixpkgs takes around 30 minutes on my machine, while a successful build from rpi sources takes ~10 minutes. Maybe nix builds more (unneccesary) kernel modules than rpi?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.54, NixOS, 25.11 (Xantusia), 25.11.20251020.cb82756`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-23.11.tar.gz, nixos"`
 - nixpkgs: `/nix/store/pv11fms46b44vv50nvi3l1ckjdlrm6lf-source`

### Notify maintainers

I'm gonna mentions codeowners of the kernel, hope that's okay

@alyssais @K900 @Ma27 @NeQuissimus @TredwellGit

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464515
