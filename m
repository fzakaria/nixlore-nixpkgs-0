From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/refind: Broken with boot.loader.efi.canTouchEfiVariables = false
Date: Tue, 14 Oct 2025 21:47:23 +0000
Message-ID: <452075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452075
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

NixOS generations don't get shown I can boot into NixOS only because systemd-boot files weren't cleaned up:

### Steps to reproduce
```
boot.loader.grub.enable = false;
boot.loader.refind.enable = true;
boot.loader.efi.canTouchEfiVariables = false;
```
### Expected behaviour

NixOS generations are shown and I can boot into NixOS

### Screenshots

https://github.com/user-attachments/assets/bbe84921-4043-4a90-8f2d-2a27bb16b364

### Relevant log output
```console

```
### Additional context

I suspect the cause is refind.conf being installed to `EFI/refind` while the .efi file is in `EFI/BOOT`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.0-cachyos, NixOS, 25.11 (Xantusia), 25.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/pwvh4pv94rxnjcdqc9b8rg5kinki91ak-nixpkgs`

### Notify maintainers

@johnrtitor
@RossComputerGuy

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/452075
