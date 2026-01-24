From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shadow: BTRFS Subvolume Home creation with useradd --btrfs-subvolume-home fails
Date: Sat, 24 Jan 2026 17:24:20 +0000
Message-ID: <483407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483407
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

shadow has the functionality to create nested BTRFS subvolumes as the Users Home Directory. However on NixOS it fails with failed to create BTRFS Subvolume <home dir> without any reason. Manually calling btrfs subvolume create works.

### Steps to reproduce

1. Be on a NixOS System on an BTRFS Home or create and mount a BTRFS Loop Device
2. call useradd with the --btrfs-subvolume-home flag (and more needed to actually trigger a home directory to be created as NixOS Defaults deny it)
3. Witness the Error

### Expected behaviour

Create an BTRFS Subvolume as the Users Home Directory

### Screenshots

https://github.com/user-attachments/assets/c214171c-c68b-4ec2-9459-61bd1bd996e6

### Relevant log output
```console

```
### Additional context

It seems to trigger this line.
https://github.com/shadow-maint/shadow/blob/6be13b2f84a2c1a0d0f4129b5258b4b443e7f86c/src/useradd.c#L2290C8-L2290C26

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.18.6, NixOS, 26.05 (Yarara), 26.05.20260121.88d3861`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/m6ji2a8jp7w4ck7vvrjh4grs4p3n7r26-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483407
