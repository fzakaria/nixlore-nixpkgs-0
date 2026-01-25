From: "Sk7Str1p3" <Sk7Str1p3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/grub: `memtest86.enable` produces invalid bootloader entry
Date: Sun, 25 Jan 2026 17:20:07 +0000
Message-ID: <483695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483695
X-GitHub-Login: Sk7Str1p3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Installer puts `memtest.bin` to ESP, but grub searches it on another partition

### Steps to reproduce

- Enable memtest86+
- boot to grub and catch `no such file or directory` error

### Expected behaviour

memtest86 boots successfully

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I have 3 partitions: 
- ESP, `/boot/efi`, only `grubx64.efi` there
- additional boot partition, `/boot`, contains bootloader files and kernels
- root, LUKS2 encrypted

Grub searches all materials on `/boot` partition, but `memtest.bin` is being installed to `/boot/efi`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7, NixOS, 26.05 (Yarara), 26.05.20260123.a1bab9e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/c9sa43ck4afar6y2mq2rc1qgi35j968b-source`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483695
