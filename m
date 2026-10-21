From: "alphaxleonidas" <alphaxleonidas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/virtualisation.virtualbox.host.enable: VirtualBox host kernel modules fail to build on Linux 7.3.0: cat: misc/vboxdrv.ko.cer: No such file or directory
Date: Wed, 21 Oct 2026 23:51:50 +0000
Message-ID: <577116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577116
X-GitHub-Login: alphaxleonidas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When attempting to rebuild my NixOS system with VirtualBox host enabled (`virtualisation.virtualbox.host.enable = true`), the build fails during the kernel modules derivation step for Linux 7.3.0. The build script looks for module signature certificate (`.cer`) files that do not exist or fail to generate, resulting in exit code 123.

### Steps to reproduce

1. Set `virtualisation.virtualbox.host.enable = true;` in your NixOS configuration.
2. Use Linux kernel version 7.3.0 (`boot.kernelPackages = pkgs.linuxPackages_latest;` or equivalent).
3. Run `sudo nixos-rebuild switch`.

### Expected behaviour

The VirtualBox host kernel modules (`vboxdrv`, `vboxnetflt`, `vboxnetadp`) should compile and sign successfully without missing `.cer` file errors.

### Screenshots

_No response_

### Relevant log output

```console
nix log /nix/store/3hhj41gzzqvvl04zff16w2jgqdg00icj-linux-7.3-modules.drv
structuredAttrs is enabled
created 155 symlinks in user environment
structuredAttrs is enabled
kernel version is 7.3.0
cat: misc/vboxnetflt.ko.cer: No such file or directory
cat: misc/vboxnetadp.ko.cer: No such file or directory
cat: misc/vboxdrv.ko.cer: No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/fkrgkr1glraxczxx0i9gm9zqjd118i2p-source`


### Notify maintainers

@FriedrichAltheide  @parthy 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/577116
