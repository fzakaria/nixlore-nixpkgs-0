From: "GideonWolfe" <GideonWolfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/lib: make-ext4-fs.nix creates FS with insufficient size
Date: Mon, 22 Dec 2025 01:52:42 +0000
Message-ID: <473135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473135
X-GitHub-Login: GideonWolfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Old Stable (25.05)

### Describe the bug

I am using the standard `sd-image.nix` import to generate an SD card image for NixOS (ARM for Raspberry pi). This has been working fine, until I started adding my personal configs (dotfiles, packages, etc).

Now when I try and generate that image, I get errors like

```
error: builder for '/nix/store/ysqwhfb32wxk5rk9cayi4q0xv4d8w14l-ext4-fs.img.zst.drv' failed with exit code 1;
       last 15 log lines:
       > Preparing store paths for image...
       > Creating an EXT4 image of 50665000960 bytes (numInodes=1090610, numDataBlocks=10188165)
       > mke2fs 1.47.3 (8-Jul-2025)
       > Discarding device blocks: done             
       > Creating filesystem with 12369408 4k blocks and 3096576 inodes
       > Filesystem UUID: 44444444-4444-4444-8888-888888888888
       > Superblock backups stored on blocks:
       >         32768, 98304, 163840, 229376, 294912, 819200, 884736, 1605632, 2654208,
       >         4096000, 7962624, 11239424
       >
       > Allocating group tables: done   
       > Writing inode tables: done   
       > Creating journal (65536 blocks): done
       > Copying files into the device: java.base.jmod: No space left on device while looking up "java.base.jmod"
       > mkfs.ext4: No space left on device while populating file system
       For full logs, run:
         nix log /nix/store/ysqwhfb32wxk5rk9cayi4q0xv4d8w14l-ext4-fs.img.zst.drv
       note: build failure may have been caused by lack of free disk space
```

A helpful user on IRC was able to suggest the following culprit:

- When the SD image generation occurs, it uses `du` in calculations
- but it does `du -B 4096 --apparent-size`
- `--apparent-size` counts the bytes in each file, not the usage on the host FS
- `-B 4096` says to convert it to blocks of 4kb
- The issue, is that du susms before converting to 4k blocks
- so a pair of 200 byte files, come in at 400 bytes, which is a single 4k block
- but ext4 needs 2 x 4k or 8kb to hold the two files
- The current build script adds a 20% overhead to account for this, but when an image has many small files (like mine apparently), the overhead isn't enough.

Here's the line in question: https://github.com/NixOS/nixpkgs/blob/04ffdb20944759b9f235ef763d49e7cf280666e7/nixos/lib/make-ext4-fs.nix#L67

### Steps to reproduce

My repo for reference: https://github.com/GideonWolfe/nix/tree/main/configs/hosts/uconsole

1. Create flake target for SD image
2. Confirm it builds, flashes, and boots
3. Start importing stuff
4. Image fails to build

### Expected behaviour

The helper scripts should generate a FS of an appropriate size

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.20251110.c244830`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11"`
 - nixpkgs: `/nix/store/y49qqnpqd04nkkanxrq1x637qa61ckpg-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/473135
