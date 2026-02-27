From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: erofs-utils: invalid argument error when mounting erofs image
Date: Fri, 27 Feb 2026 09:13:45 +0000
Message-ID: <494653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494653
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Trying to mount an erofs image created with `mkfs.erofs` results in

```
Failed to mount erofs: [Error 22] Invalid argument
```

This does work with versions prior to 1.9

### Steps to reproduce

```
mkdir foo
mkfs.erofs foo.erofs.img foo/
mount -t erofs foo.erofs.img /mnt
```

### Expected behaviour

Mount succeeds

### Screenshots

_No response_

### Relevant log output

```console
# mkdir foo

# mkfs.erofs foo.erofs.img foo/
mkfs.erofs 1.9
Build completed.
------
Filesystem UUID: 79dc30e0-3bc6-4450-97e0-4e14e445f01c
Filesystem total blocks: 1 (of 4096-byte blocks)
Filesystem total inodes: 1
Filesystem total metadata blocks: 1
Filesystem total deduplicated bytes (of source files): 0

# mount -t erofs foo.erofs.img /mnt
Failed to mount erofs: [Error 22] Invalid argument
```

### Additional context

```
# mkfs.erofs --version
mkfs.erofs (erofs-utils) 1.9
available compressors: lz4, lz4hc, lzma, deflate, libdeflate, zstd
```

### System metadata

```
# nix-shell -p nix-info --run "nix-info -m"
-bash: nix-shell: command not found
```

### Notify maintainers

@nikstur @jmbaur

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
GitHub: https://github.com/NixOS/nixpkgs/issues/494653
