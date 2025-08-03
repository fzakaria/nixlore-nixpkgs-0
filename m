From: "Pheoxy" <Pheoxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?bcachefs-tools:_fs_usage/top_fail_with_=E2=80=9CInvalid_argumen?= =?utf-8?q?t=E2=80=9D?=
Date: Sun, 03 Aug 2025 13:22:47 +0000
Message-ID: <430637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430637
X-GitHub-Login: Pheoxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

On NixOS 25.05 with `linuxPackages_6_16` and `bcachefs-tools 1.25.1`, every
`bcachefs fs usage` or `bcachefs fs top` invocation fails:
```
sudo bcachefs fs usage /
error opening /sys/fs/bcachefs/*UUID*: No such file or directory
`/sys/fs/bcachefs/` contains **only `dm-0/`; no <UUID>/ directory**.
```
Pointing the CLI at that path instead gives:
```
sudo bcachefs fs usage /sys/fs/bcachefs/dm-0
bcachefs (/sys/fs/bcachefs/dm-0): error reading superblock:
error opening /sys/fs/bcachefs/dm-0: Invalid argument
```
### Steps to reproduce

In `configuration.nix`
 ```nix
 boot.kernelPackages = pkgs.linuxPackages_6_16;
 environment.systemPackages = [ pkgs.bcachefs-tools ];
```
```
sudo nixos-rebuild switch && reboot
```
Run any of:
```
sudo bcachefs fs usage /
sudo bcachefs fs usage /sys/fs/bcachefs/dm-0
```
or
```
sudo bcachefs fs top /
```
Observe `ENOENT` or `EINVAL` errors.

### Expected behaviour

`bcachefs fs usage/top` should print filesystem statistics when the FS is mounted.

### Screenshots

_No response_

### Relevant log output
```console
bcachefs (/sys/fs/bcachefs/dm-0): error reading superblock:
error opening /sys/fs/bcachefs/dm-0: Invalid argument
```
### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.05 (Warbler), 25.05.20250729.1f08a4d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/1l18ynbd52x2xq8asyqbdhdngwvhvich-source`

### Notify maintainers

@davidak @Madouura

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430637
