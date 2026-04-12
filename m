From: "wq9578" <wq9578@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: squashfsTools: fails to build
Date: Sun, 12 Apr 2026 15:52:17 +0000
Message-ID: <509294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509294
X-GitHub-Login: wq9578
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Build failure:

```
error: Cannot build '/nix/store/p3vqp1q712kpdc67638l21l7vw45ws4q-squashfs-4.7.5.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/cvy8186hbsk2aq0ksrhkframppp0h5iw-squashfs-4.7.5
       Last 21 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/h0np4v5vnxn209kznh1jlypnjdfzip48-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash XZ_SUPPORT=1 ZSTD_SUPPORT=1 LZ4_SUPPORT=1 LZMA_XZ_SUPPORT=1 LZO_SUPPORT=1
       > clang -O2  -I. -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_GNU_SOURCE -DCOMP_DEFAULT=\"gzip\" -Wall -DGZIP_SUPPORT -DLZO_SUPPORT -DLZ4_SUPPORT -DXZ_SUPPORT -DZSTD_SUPPORT -DLZMA_SUPPORT -DXATTR_SUPPORT -DXATTR_DEFAULT -DXATTR_OS_SUPPORT -DMAX_READER_THREADS=1024 -DSMALL_READER_THREADS=4 -DBLOCK_READER_THREADS=4 -DVERSION=\"4.7.5\" -DDATE=\"2026/03/01\" -DYEAR=\"2026\"   -c -o mksquashfs.o mksquashfs.c
       > mksquashfs.c:3376:16: error: no member named 'st_atim' in 'struct stat'
       >  3376 |                 memset(&buf->st_atim, 0, sizeof(buf->st_atim));
       >       |                         ~~~  ^
       > mksquashfs.c:3376:40: error: no member named 'st_atim' in 'struct stat'
       >  3376 |                 memset(&buf->st_atim, 0, sizeof(buf->st_atim));
       >       |                                                 ~~~  ^
       > mksquashfs.c:3376:16: error: no member named 'st_atim' in 'struct stat'
       >  3376 |                 memset(&buf->st_atim, 0, sizeof(buf->st_atim));
       >       |                         ~~~  ^
       > 3 errors generated.
```

### Steps to reproduce

Insert `squashfsTools` as system package in `flake.nix`:

```
      environment.systemPackages = with pkgs; [
        ...
        squashfsTools
      ];
```

This happened on a current Mac (macOS 26.3.1), but it is not known that it happens only there.

### Expected behaviour

Flawless build.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```  
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.3.0, macOS 26.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/mk2bkmc4lg6ndfd03qp030x6arjzq66h-nixpkgs-25.11/nixpkgs`
```

### Notify maintainers

@ruuda
@plougher ("nixpkgs stable 25.11" marked red [here](https://github.com/plougher/squashfs-tools))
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
GitHub: https://github.com/NixOS/nixpkgs/issues/509294
