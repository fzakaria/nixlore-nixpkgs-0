From: "DavZeus" <DavZeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lvm2: unable to resize logical volume with resizefs option
Date: Thu, 27 Nov 2025 14:58:21 +0000
Message-ID: <465633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465633
X-GitHub-Login: DavZeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

lvreduce fails with the resizefs option passed. lvreduce fails even without the resizefs option if the filesystem is btrfs. I haven't tested the behavior with other filesystems.
lvextend doesn't fail, but it displays a message stating that the filesystem could not be resized.

### Steps to reproduce

Reduce fails.

`lvreduce --resizefs -L (size) (volume group)/(logical volume)`

Reduce without resizefs also fails, at least with btrfs.

`lvreduce -L (size) (volume group)/(logical volume)`

Extend succeeds but does not change the filesystem size.

`lvextend --resizefs -L (size) (volume group)/(logical volume)`

### Expected behaviour

Resize both the logical volume and the underlying filesystem.

### Screenshots

_No response_

### Relevant log output

```console
lvreduce --resizefs -L -1G vg/dzhome

  File system btrfs found on vg/dzhome mounted at /home.
  Skipping check used device size for btrfs.
  File system reduce is required using btrfs-progs.
  Reducing file system btrfs to 1.17 TiB (1288490188800 bytes) on vg/dzhome...
  /nix/store/8vhzc1c2abrxlinspgf1f80kj76pwji1-lvm2-2.03.35-lib/libexec/lvresize_fs_helper: execvp failed: No such file or directory
  Failed to reduce file system with lvresize_fs_helper.

lvextend --resizefs -L +1G vg/dzhome

  File system btrfs found on vg/dzhome mounted at /home.
  Size of logical volume vg/dzhome changed from 1.17 TiB (307456 extents) to 1.17 TiB (307712 extents).
  Extending file system btrfs to 1.17 TiB (1290637672448 bytes) on vg/dzhome...
  /nix/store/8vhzc1c2abrxlinspgf1f80kj76pwji1-lvm2-2.03.35-lib/libexec/lvresize_fs_helper: execvp failed: No such file or directory
  Failed to extend file system with lvresize_fs_helper.
  File system extend error.
  Logical volume vg/dzhome successfully resized.
```

### Additional context

I guess it has to do with the `libexecdir` and `with-libexecdir` flags.
https://github.com/NixOS/nixpkgs/blob/15fec50a73e9de27d2be4bcbcb09d546a53ee06e/pkgs/os-specific/linux/lvm2/common.nix#L90
Here lvm is configured to look for scripts in lib output, but later lvresize_fs_helper is moved to scripts output.
https://github.com/NixOS/nixpkgs/blob/15fec50a73e9de27d2be4bcbcb09d546a53ee06e/pkgs/os-specific/linux/lvm2/common.nix#L207


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251108.b6a8526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/js3h59i67va69xbf90pdvcabd0ddqkcg-source`

### Notify maintainers

@ajs124 @raskin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/465633
