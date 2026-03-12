From: "nullcopy" <nullcopy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/luksroot: Backup Yubikey invalidated after first boot
Date: Thu, 12 Mar 2026 15:41:15 +0000
Message-ID: <499289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499289
X-GitHub-Login: nullcopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The luksroot module enables registering Yubikeys for use in full-disk encryption. Unfortunately, registering multiple Yubikeys (e.g. one primary and one backup) does not work. As soon as either Yubikey is used to boot the system, the other Yubikey becomes invalidated.

### Steps to reproduce

1) Configure your system to use Yubikey challenge response for FDE, [as described in the Wiki](https://nixos.wiki/wiki/Yubikey_based_Full_Disk_Encryption_(FDE)_on_NixOS)
1) Register two Yubikeys
1) Boot with one Yubikey (should succeed)
1) Reboot and try again with the other key

When attempting to boot with the second key, you will get an error saying no LUKS key was found.

### Expected behaviour

The system should boot with either key

### Screenshots

_No response_

### Additional context

This is due to how the luksboot module handles salt rotation. Because a successful boot changes the salt stored on disk, the other Yubikey will no longer be able to generate a useful response to derive the new LUKS key.

Salt rotation actually accomplishes nothing here. It does not help mitigate any attacker. It does, however, cause this bug as well as [other bugs](https://github.com/NixOS/nixpkgs/issues/141786) that have been reported.

### System metadata

Can't run this, as my system won't boot 🙃

### Notify maintainers

The luksroot module did not have any listed maintainers that I could see. Maybe I'm looking in the wrong place?

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499289
