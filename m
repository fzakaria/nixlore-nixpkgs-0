From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/installer/tools: nixos-generate-config fails if btrfs mountpoints contain spaces
Date: Wed, 18 Feb 2026 11:31:13 +0000
Message-ID: <491738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491738
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Attempting to run `nixos-generate-config` when one of the mounted filesystems uses btrfs and has a space in the mount path produces an error.

### Steps to reproduce

Transcript from a simple repro below.

```
$ mkdir 'Bad Idea'

$ truncate -s 128M badidea.img

$ mkfs.btrfs badidea.img
btrfs-progs v6.17.1
See https://btrfs.readthedocs.io for more information.

Label:              (null)
UUID:               ecf0ba38-8447-43e8-981b-e41091aa7e31
Node size:          16384
Sector size:        4096        (CPU page size: 4096)
Filesystem size:    128.00MiB
Block group profiles:
  Data:             single            8.00MiB
  Metadata:         DUP              32.00MiB
  System:           DUP               8.00MiB
SSD detected:       no
Zoned device:       no
Features:           extref, skinny-metadata, no-holes, free-space-tree
Checksum:           crc32c
Number of devices:  1
Devices:
   ID        SIZE  PATH
    1   128.00MiB  badidea.img

$ sudo losetup -fP --show badidea.img
/dev/loop0

$ sudo mount /dev/loop0 Bad\ Idea/

$ sudo nixos-generate-config --show-hardware-config
Failed to retrieve subvolume info for /home/adam/Bad Idea
```

### Expected behaviour

`nixos-generate-config` generates hardware configuration including details of the mount, rather than erroring out

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I have a PR I'm about to submit for this problem, but I wanted to track the bug as a bug before submitting the PR.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 26.05 (Yarara), 26.05.20260213.a82ccc3`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/4ggd0kb8as38xa0kr730qpnsa89df0x7-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/491738
