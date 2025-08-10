From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/systemd/{homed,userdbd}: add module options, SSH integration support
Date: Sun, 10 Aug 2025 05:25:20 +0000
Message-ID: <432439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432439
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improves support for systemd-homed by adding SSH integration support and a few basic module options.

It includes 5 commits:

- One to add systemd NSS module to the shadow database:
  - This is part of integrating homed and userdb with NSS and is documented in `nss-systemd(8)` as being needed for a correct setup.
- One to add OpenSSH integration to userdb:
  - OpenSSH calls `userdbctl ssh-authorized-keys <username>` to retrieve keys from userdb when no other keys are found (see Integration with SSH section in `userdbctl(1)`)
  - A wrapper is needed because the executable needs to be owned by root/root, and OpenSSH throws an error when using it directly from the Nix store, complaining about `/nix/store` permissions
  - A warning is added as a reminder that this causes SSH keys to be modifiable at runtime, whether through systemd-homed users modifying their own key, or for any user by creating a drop-in file at `/run/userdb/<username>.user-privileged` with something like `{"privileged": "sshAuthorizedKeys": ["ssh-ed25519 AAAAC3..."]}`
- One to add configuration and OpenSSH integration to homed:
  - The initial module options allow setting options in `homed.conf(5)`, which is only two options: default storage type and filesystem for LUKS
  - I enabled Btrfs, ext4, and XFS to allow mounting and manipulating home areas with all filesystems supported by systemd. Since users can define the filesystem using `homectl create --fs-type` anyway, it made more sense to me to allow all 3 filesystems by default than to have the command fail with errors.
  - The SSH integration is enabled by default if homed and OpenSSH are enabled. Note that after authentication, when the home area is not active, the user will still be required to enter their password (if they didn't authenticate with one). This works even with OpenSSH password authentication disabled.
  - Also I added support for `systemd-homed-firstboot` which should prompt for creation of a homed user on first boot, if no other non-system account (homed or not) exists. This requires no users with UID >= 1000 to exist during the system's first boot.
- One to add a warning when `userdb` is active and system users with UIDs above 1000 exist:
  - This is to inform users that these users will be mistakenly treated as "regular" disposition instead of "system" disposition, and that it will completely break the `systemd-homed-firstboot` service (it will simply exit saying that a regular user already exists).
- One to update the `systemd-homed` tests with the new functionality.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/432439
base-commit: 4acdc758690beaf9b37b0608074f757618f4c9d3
