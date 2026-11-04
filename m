From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/limine,refind,systemd-boot: fail to install from live USB when configuration uses Lix
Date: Wed, 04 Nov 2026 11:11:52 +0000
Message-ID: <583148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583148
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Installing or reinstalling the bootloader of an existing NixOS installation from a standard NixOS live USB fails when the installed system is configured to use Lix (`nix.package = pkgs.lix`).

The affected bootloader installation scripts use `nix-env --list-generations` to enumerate NixOS system generations. However, they invoke the `nix-env` executable specified by the installed system's nix.package, rather than using the Nix executable available in the recovery environment.

When the installed system uses Lix but the live USB uses standard Nix, the invoked Lix executable expects its daemon socket to be available. Since the live environment does not have the expected Lix daemon running, generation enumeration fails and bootloader installation aborts.

I used this [GitHub search](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+path%3Anixos%2Fmodules%2Fsystem+content%3Alist-generations&type=code) to find which bootloaders were affected, and tested each of them on a live USB. nixPath/NIX are set within the bootloaders' respective modules :

- [Limine](https://github.com/NixOS/nixpkgs/blob/007efe64940495be62be4f79a97e6a03df88debb/nixos/modules/system/boot/loader/limine/limine-install.py#L87-L105) ([nixPath definition](https://github.com/NixOS/nixpkgs/blob/007efe64940495be62be4f79a97e6a03df88debb/nixos/modules/system/boot/loader/limine/limine.nix#L13))
- [rEFInd](https://github.com/NixOS/nixpkgs/blob/007efe64940495be62be4f79a97e6a03df88debb/nixos/modules/system/boot/loader/refind/refind-install.py#L50-L61) ([nixPath definition](https://github.com/NixOS/nixpkgs/blob/007efe64940495be62be4f79a97e6a03df88debb/nixos/modules/system/boot/loader/refind/refind.nix#L21))
- [systemd-boot](https://github.com/NixOS/nixpkgs/blob/007efe64940495be62be4f79a97e6a03df88debb/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L434-L455) ([NIX definition](https://github.com/NixOS/nixpkgs/blob/007efe64940495be62be4f79a97e6a03df88debb/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix#L50))

### Steps to reproduce

1. Set `nix.package = pkgs.lix`;
2. Set one of `boot.loader.limine.enable = true;`, `boot.loader.refind.enable = true;`, or `boot.loader.systemd-boot.enable = true;`
3. Boot into one of the official NixOS installation ISO
4. Mount your drives
5. Try to install or update your mounted system using `nixos-install`

### Expected behaviour

Bootloader should install.

### Screenshots
https://github.com/user-attachments/assets/174fb2e3-b342-4bb0-a6e9-e7de70cb3d54
https://github.com/user-attachments/assets/359f3dce-530f-4a80-9603-66c55041b79a
https://github.com/user-attachments/assets/9ca6952b-30cc-4e98-b804-c99043fe81d4

### Additional context

_No response_

### System metadata

❯ nix shell n#nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 26.11 (Zokor), 26.11pre1106360.0bb2eedc20e4`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36pre20261020_f3f18483`
 - nixpkgs: `not found`

### Notify maintainers

Limine :
@JohnRTitor
@lzcunt
@Prince213
@programmerlexi
@ryand56

rEFInd :
@JohnRTitor
@RossComputerGuy

systemd-boot :
@JulienMalka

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583148
