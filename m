From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: System.map in kernel.dev makes external modules run depmod, breaking aggregateModules (v4l2loopback)
Date: Tue, 20 Oct 2026 13:35:56 +0000
Message-ID: <576406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576406
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Since a43236f0859d `kernel.dev` ships `System.map`. The kernel's `scripts/depmod.sh` only skips depmod when `System.map` is missing, so out-of-tree modules that install through `make modules_install INSTALL_MOD_PATH=$out` now run depmod and write `modules.dep`, `modules.symbols.bin`, `modules.alias` and so on into their own output.

`aggregateModules` then fails because those files collide with the kernel's:

```
pkgs.buildEnv error: two given paths contain a conflicting subpath:
  `/nix/store/93n5879v79ljfdhaglr8p4kxndrgmq0d-v4l2loopback-0.15.4/lib/modules/7.2.11/modules.symbols.bin' and
  `/nix/store/36c6ybh6gv1mbnfq5n5sbqy2ghbdcgsa-linux-7.2.11-modules/lib/modules/7.2.11/modules.symbols.bin'
```

v4l2loopback runs `sed -i '/depmod/d' Makefile`, but that only removes its own depmod call. The kernel's `Makefile.modinst` still runs `DEPMOD`:

```
  INSTALL /nix/store/...-v4l2loopback-0.15.4/lib/modules/7.2.11/updates/v4l2loopback.ko
  DEPMOD  /nix/store/...-v4l2loopback-0.15.4/lib/modules/7.2.11
depmod: WARNING: could not open modules.order at ...
```

Any other external module that installs through `modules_install` probably hits the same thing.

### Steps to reproduce

```nix
boot.kernelPackages = pkgs.linuxPackages_latest; # 7.2.11
boot.extraModulePackages = [ config.boot.kernelPackages.v4l2loopback ];
```

### Minimal reproducer

```nix

```

### Expected behaviour

External module outputs contain only the modules, and `aggregateModules` regenerates the depmod files itself, as it did before.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.2.10, NixOS, 26.11 (Zokor), 26.11pre1093333.fe13242281a6`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.9`
- channels(root): `"nixos"`
- nixpkgs: `/nix/store/f79iqhh0yh5z6czs4qfsk9inrd0snh6l-nixos/nixos`

### Notify maintainers

@emilazY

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
GitHub: https://github.com/NixOS/nixpkgs/issues/576406
