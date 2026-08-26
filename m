From: "kwinz" <kwinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/system/boot/loader/generic-extlinux-compatible: useGenerationDeviceTree should not affect all generations
Date: Wed, 26 Aug 2026 21:31:30 +0000
Message-ID: <556832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556832
X-GitHub-Login: kwinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I just had an extremely frustrating bug/experience where a change to `hardware.deviceTree.name` in a new NixOS generatin also broke all  previous NixOS generations rending my host unbootable and leaving me questioning why various attempts at rollbacks or hunting for problems with U-boot or FAT boot partition didn't fix it.

To be fair this behavior is actually documented in a source code comment I wasn't aware of [/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix#L51
](https://github.com/NixOS/nixpkgs/blob/374e6bcc403e02a35e07b650463c01a52b13a7c8/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix#L51)

```
          Note that this affects all generations, regardless of the
          setting value used in their configurations.
```

But the behavior is so unexpected that it should be viewed as a usability bug in any case.

### Steps to reproduce

Change `hardware.deviceTree.name` in a way that renders nixos unbootable. Also all previous generations break.

### Expected behaviour

Change only affects new generation, old generation should stay immutable.

Instead of overwriting `FDT`/`FDTDIR` for all generations in `/boot/extlinux/extlinux.conf` only the `FDT`/`FDTDIR` value of the new generation should change!

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.46, NixOS, 26.05 (Yarara), 26.05.20260825.f4f6986`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-25.05.806304.dfcd5b901dba"`
 - nixpkgs: `/nix/store/pspa3balgpvp6p7vfm8f9yqvmi5gsfyc-source`

### Notify maintainers

@sorki @georgewhewell @kwohlfahrt @flokli 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/556832
