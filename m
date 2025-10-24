From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/image/repart: btrfs filesystems have wrong file permissions
Date: Fri, 24 Oct 2025 18:53:48 +0000
Message-ID: <455331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455331
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

This is #361903 again: images with `btrfs` filesystems have wrong file permissions. The previous fix (#378579) was incomplete/didn't really work.

### Steps to reproduce

1. Build image through `image.repart` with `btrfs` as filesystem
```nix
nix build --expr '((builtins.getFlake "github:nixos/nixpkgs?rev=01f116e4df6a15f4ccdffb1bcd41096869fb385c").lib.nixosSystem {
 system = "x86_64-linux";
 modules = [
   ({ pkgs
    , modulesPath
    , ...
    }:

     {
       imports = [ "${modulesPath}/image/repart.nix" ];

       image.repart = {
         name = "bug-repro";

         partitions."rootfs" = {
           storePaths = [ pkgs.hello ];
           repartConfig = {
             Format = "btrfs";
             Minimize = "guess";
             Type = "root";
           };
         };
       };
     })
 ];
}).config.system.build.image'
```
2. Inspect image (e.g. with `systemd-dissect` or `guestfish`): files/directories in `/nix/store` are writable

### Expected behaviour

Files should have correct permissions (e.g. non-writable in `/nix/store`)

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

`mkfs.btrfs` uses `nftw` to traverse the rootdir and fakeroot doesn't fake the stats passed to `nftw` callbacks.

Two potential fixes:

* Use [`pseudo`](https://git.yoctoproject.org/pseudo) (not packaged) instead of `fakeroot`, [which has support for `nftw`](https://git.yoctoproject.org/pseudo/tree/ports/unix/guts/nftw_wrapper_base.c)
* Use a patched `mkfs.btrfs`: call `lstat` in the `nftw` callback. `fakeroot` will intercept the `lstat` call:
  ```patch
  diff --git a/mkfs/rootdir.c b/mkfs/rootdir.c
  index 7bdd6245..e940ef73 100644
  --- a/mkfs/rootdir.c
  +++ b/mkfs/rootdir.c
  @@ -1631,7 +1631,7 @@ out:
   	return ret;
   }
   
  -static int ftw_add_inode(const char *full_path, const struct stat *st,
  +static int ftw_add_inode(const char *full_path, const struct stat *ftw_st,
   			 int typeflag, struct FTW *ftwbuf)
   {
   	struct btrfs_fs_info *fs_info = g_trans->fs_info;
  @@ -1639,9 +1639,16 @@ static int ftw_add_inode(const char *full_path, const struct stat *st,
   	struct btrfs_inode_item inode_item = { 0 };
   	struct inode_entry *parent;
   	struct rootdir_subvol *rds;
  -	const bool have_hard_links = (!S_ISDIR(st->st_mode) && st->st_nlink > 1);
  +	const bool have_hard_links = (!S_ISDIR(ftw_st->st_mode) && ftw_st->st_nlink > 1);
   	u64 ino;
   	int ret;
  +	struct stat statbuf;
  +	const struct stat *st = &statbuf;
  +
  +	if (lstat(full_path, &statbuf) < 0) {
  +		error("lstat() returned error for path %s", full_path);
  +		statbuf = *ftw_st;
  +	}
   
   	/* The rootdir itself. */
   	if (unlikely(ftwbuf->level == 0)) {
 
  ```
### System metadata
```sh
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`
```
### Notify maintainers

@nikstur
@WilliButz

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455331
