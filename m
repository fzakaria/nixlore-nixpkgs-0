From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/grub: grub only re-installing at version change causes security updates to be ineffective
Date: Mon, 02 Feb 2026 16:18:15 +0000
Message-ID: <486315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486315
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The nixos grub module does not write an updated version of the package contents to disk (/boot, MBR) unless the version or other parameters change. This is at least true for GRUB without EFI support. The code path involved is https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/install-grub.pl#L745C5-L745C22.

This leads to the various security patches only fixing new installations of grub and not existing ones. This has been like this for over a decade, but it remains unclear why the implementation decision has been to be overly cautious with modifying boot loader side effects.

Turns out that also the WIP rust re-implementation *install-grub-ng* in #317026 [maintains that behaviour](https://github.com/NixOS/nixpkgs/pull/317026/changes#diff-293493737f046beb155daeab92172efa9ae37e8f8c81692c51bda72a53b7ced1) and needs to be adjusted as well.

### Steps to reproduce

- `ls -l /boot/grub/i386-pc`
- modify the grub2 package derivation, e.g. by adding additional patches, while maintaining the same version number
- `nixos-rebuild boot`
- observe `ls -l /boot/grub/i386-pc` still showing the same time stamps, the files have not been updated. The nixos-rebuild output shows no indication about grub being (re)installed.

### Expected behaviour

grub shall be re-installed each time the package store path changes, to maintain sync of the installed package and the actually used system state.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

n/a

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
GitHub: https://github.com/NixOS/nixpkgs/issues/486315
