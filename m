From: "rptb1" <rptb1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install: Installing NixOS makes other NixOS installation unbootable
Date: Thu, 04 Jun 2026 21:03:54 +0000
Message-ID: <528133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528133
X-GitHub-Login: rptb1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Installing NixOS twice makes the first one unbootable because nixos-install overwrites /EFI/nixos and /loader/entries/nixos-generation-*.conf in the ESP.

Fundamentally, NixOS isn't following the https://uapi-group.org/specifications/specs/boot_loader_specification/ and using a random number machine ID as part of the paths it creates in the ESP.  Compare with e.g. Debian 13.

Ironically, the first and second installations *do* get unique initrd names, but the second one deletes the first.  But this feature may somehow be useful in solving the problem.

### Steps to reproduce

tl;dr Follow the manual twice with two roots.

1. Boot an installation image
2. sgdisk -n1::+1G -t1:ef00 -c1:esp /dev/sda
3. sgdisk -n2::+8G -c2:nixos1 /dev/sda
4. mkfs.fat -F 32 /dev/sda1
5. mkfs.ext4 /dev/sda2
6. mount /dev/sda2 /mnt
7. mkdir /mnt/boot
8. mount /dev/sda1 /mnt/boot
9. nixos-generate-config --root /mnt
10. nixos-install
11. Reboot and check things work.
12. Reboot to installation image again
13. sgdisk -n3::+8G -c3:nixos2 /dev/sda
14. mkfs.ext4 /dev/sda3
15. mount /dev/sda3 /mnt
16. mkdir /mnt/boot
17. mount /dev/sda1 /mnt/boot
18. nixos-generate-config --root /mnt
19. nixos-install
20. Reboot and now first install is not bootable (it's gone from the boot menu)


### Expected behaviour

1. The installer shouldn't destroy ESP contents without warning.
2. Each NixOS installation should be uniquely identified in the menu and in the ESP.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I happen to run a multi-root system using ZFS with several Linux and BSD distros sharing the same ESP, which is how this bit me.

See also https://www.freedesktop.org/software/systemd/man/latest/kernel-install.html

### System metadata

nixos-minimal-26.05.1183.6b316287bae2-x86_64-linux.iso was used in the repro above.

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/528133
