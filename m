From: "tgross35" <tgross35@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/modules/virtualisation/virtualbox-guest.nix: Failure to build on aarch64
Date: Sat, 11 Jul 2026 11:46:56 +0000
Message-ID: <540722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540722
X-GitHub-Login: tgross35
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When attempting to install guest additions on an aarch64 host, a build error `# error "Not on AMD64 or x86"` from `include/iprt/asm-amd64-x86.h` is hit.

Relevant source: https://github.com/VirtualBox/virtualbox/blob/e84552e83064818736e4fb5bd56b3e7f846ad885/include/iprt/asm-amd64-x86.h#L46

### Steps to reproduce

* Install NixOS on an arm64 host in virtualbox
* Set `virtualisation.virtualbox.guest.enable = true;`
* Rebuild

### Expected behaviour

No build errors.

### Screenshots

Since I can't easily copy+paste:

https://github.com/user-attachments/assets/6e4ce5d1-ac16-4dbb-b85d-190dac84b5f7

### Relevant log output
```console

```
### Additional context

Arm should be supported, but it seems like `RT_ARCH_AMD64` must be getting defined rather than `RT_ARCH_ARM64` for some reason.

### System metadata

- system: `"aarch64-linux"`
- host os: `Linux 7.1.2, NixOS, 26.05 (Yarara), 26.05.4193.a50de1b7d8a5`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.7`
- nixpkgs: `/nix/store/2xr3bz918kpp8nhdqvbacn40hl9sjbhi-nixos-26.05.4193.a50de1b7d8a5/nixos`

### Notify maintainers

@svanderburg @FriedrichAltheide @blitz from various virtualbox packages

Cc also @ahbrosha who authored the initial arm support in https://github.com/NixOS/nixpkgs/pull/420556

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540722
