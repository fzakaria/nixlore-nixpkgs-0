From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zfs: boot fails if encrypted subdataset's encryption key isn't available
Date: Sun, 17 Aug 2025 18:35:15 +0000
Message-ID: <434524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434524
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When an encrypted (sub)dataset exists with `keylocation` set to `file://...` and the file is missing, boot fails dropping to emergency shell (which doesn't work due to `user root is locked` but that's a different issue).

Consider this layout:
```
tank      keylocation=prompt
tank/dir  encryptionroot=tank mountpoint=/dir
tank/enc  keylocation=file:///dir/key
```
In this case `tank` and `tank/dir` are "imported" after the encryption password prompt but `tank/enc` just fails decryption because the `/dir/key` file doesn't exist.

The reason is that the `zfs-import-<pool>` unit fails because of the missing key and the whole boot fails with "missing dependency".

The problem is that the import unit doesn't discriminate between datasets which are hard dependencies for the system and datasets which are not important.

In my case I was doing some experiments with zfs and left the experimental `tank/enc` dataset encrypted without even a mountpoint set. That, however, completely prevented my machine from booting. Had to boot a live system and destroy the dataset.

### Steps to reproduce

1. create encrypted dataset and a child dataset with the parent's `encryptionroot`
2. add the `child` dataset to `fileSystems` to be included in the ramdisk
3. create another child dataset with different `encryptionroot` and a nonexistent `keylocation`
4. rebuild, reboot

### Expected behaviour

system boots (even in a degraded state) so long as the dataset failing decryption is not absolutely essential to the system (basically anything but `/` and `/nix/*` imho)

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

This _might_ be relevant, tho it afaik doesn't deal with boot deps: https://github.com/NixOS/nixpkgs/issues/388354

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.05 (Warbler), 25.05.20250815.ad7196a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/fbnlawcsvls3033n9ddi81grgw030881-source`
```
### Notify maintainers

@infinisil @FliegendeWurst  (two major contributors according to `git blame`, sorry if the ping is off)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/434524
