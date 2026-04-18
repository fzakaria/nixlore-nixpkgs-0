From: "DCR95" <DCR95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: boot.initrd.luks.cryptoModules: aes_generic not found with Linux 7.0
Date: Sat, 18 Apr 2026 08:03:05 +0000
Message-ID: <511100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511100
X-GitHub-Login: DCR95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug


**Nixpkgs version:** Stable (25.11)
**NixOS version:** 25.11.9418.c7f47036d3df

**Error:**
modprobe: FATAL: Module aes_generic not found in directory
/nix/store/.../linux-7.0-modules/lib/modules/7.0.0

error: Cannot build 'linux-7.0-modules-shrunk.drv'
error: Cannot build 'initrd-linux-7.0.drv'

**Context:**
- Disk encrypted with LUKS
- Default boot.initrd.luks.cryptoModules includes aes_generic
- Module absent du kernel Linux 7.0

**Workaround:**
boot.kernelPackages = pkgs.linuxPackages_6_12;

### Steps to reproduce

**Steps to reproduce:**
sudo nix-channel --update
sudo nixos-rebuild switch --upgrade


### Expected behaviour

The system update should complete successfully with the default 
`boot.initrd.luks.cryptoModules` configuration on Linux 7.0, 
as it does on previous kernel versions.

The `aes_generic` module listed in the default crypto modules 
should either be present in the Linux 7.0 kernel tree, or the 
default list in `boot.initrd.luks.cryptoModules` should be 
updated to reflect modules actually available in Linux 7.0.

### Screenshots

See output file enclodes

[bug.txt](https://github.com/user-attachments/files/26850874/bug.txt)

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.12, NixOS, 25.11 (Xantusia), 25.11.9320.1766437c5509`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/nq2kprkhs57f9fn31rwmkwmssrr941z9-nixos-25.11/nixos`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/511100
