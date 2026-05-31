From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avfs: migrate to fuse3
Date: Sun, 31 May 2026 05:40:47 +0000
Message-ID: <526219.c4585838301@nixpkgs.nixlore.dev>
In-Reply-To: <526219@nixpkgs.nixlore.dev>
References: <526219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526219#issuecomment-4585838301
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526219`
Commit: [`74849db3cb8d418a784fef8347c768892c1ee9c6`](https://github.com/NixOS/nixpkgs/commit/74849db3cb8d418a784fef8347c768892c1ee9c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/74849db3cb8d418a784fef8347c768892c1ee9c6..pull/526219/head))
Merge: [`468c6d7f43fd16f7da2c1e67f9cdef3b732be91b`](https://github.com/NixOS/nixpkgs/commit/468c6d7f43fd16f7da2c1e67f9cdef3b732be91b)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26704319296

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526219-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3rw9sz2hry2r6m1z51jh5cygmfvzg2ja-avfs-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526219-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3r7r11qf2vwi55kr5vmfm4hwidahxkpj-avfs-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- avfs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- avfs

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- avfs

---

avfs
<pre>      |     ^~~~~~~~
      |     .release =
avfsd.c:352:5: warning: use of GNU old-style field designator extension [-Wgnu-designator]
  352 |     access:     avfsd_access,
      |     ^~~~~~~
      |     .access =
avfsd.c:353:5: warning: use of GNU old-style field designator extension [-Wgnu-designator]
  353 |     create:     avfsd_create,
      |     ^~~~~~~
      |     .create =
avfsd.c:334:14: error: incompatible function pointer types initializing &#x27;typeof(int (*)(const char *, struct fuse_darwin_attr *, struct fuse_file_info *))&#x27; (aka &#x27;int (*)(const char *, struct fuse_darwin_attr *, struct fuse_file_info *)&#x27;) with an expression of type &#x27;int (const char *, struct stat *, struct fuse_file_info *)&#x27; [-Wincompatible-function-pointer-types]
  334 |     getattr:    avfsd_getattr,
      |                 ^~~~~~~~~~~~~
avfsd.c:336:14: error: incompatible function pointer types initializing &#x27;typeof(int (*)(const char *, void *, fuse_darwin_fill_dir_t, off_t, struct fuse_file_info *, enum fuse_readdir_flags))&#x27; (aka &#x27;int (*)(const char *, void *, int (*)(void *, const char *, const struct fuse_darwin_attr *, long long, enum fuse_fill_dir_flags), long long, struct fuse_file_info *, enum fuse_readdir_flags)&#x27;) with an expression of type &#x27;int (const char *, void *, fuse_fill_dir_t, off_t, struct fuse_file_info *, enum fuse_readdir_flags)&#x27; (aka &#x27;int (const char *, void *, int (*)(void *, const char *, const struct stat *, long long, enum fuse_fill_dir_flags), long long, struct fuse_file_info *, enum fuse_readdir_flags)&#x27;) [-Wincompatible-function-pointer-types]
  336 |     readdir:    avfsd_readdir,
      |                 ^~~~~~~~~~~~~
20 warnings and 2 errors generated.
make[1]: *** [Makefile:439: avfsd.o] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-8391-3939754895/avfs-1.3.0/fuse&#x27;
make: *** [Makefile:442: all-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- avfs

---

avfs
<pre>      |     ^~~~~~~~
      |     .release =
avfsd.c:352:5: warning: use of GNU old-style field designator extension [-Wgnu-designator]
  352 |     access:     avfsd_access,
      |     ^~~~~~~
      |     .access =
avfsd.c:353:5: warning: use of GNU old-style field designator extension [-Wgnu-designator]
  353 |     create:     avfsd_create,
      |     ^~~~~~~
      |     .create =
avfsd.c:334:14: error: incompatible function pointer types initializing &#x27;typeof(int (*)(const char *, struct fuse_darwin_attr *, struct fuse_file_info *))&#x27; (aka &#x27;int (*)(const char *, struct fuse_darwin_attr *, struct fuse_file_info *)&#x27;) with an expression of type &#x27;int (const char *, struct stat *, struct fuse_file_info *)&#x27; [-Wincompatible-function-pointer-types]
  334 |     getattr:    avfsd_getattr,
      |                 ^~~~~~~~~~~~~
avfsd.c:336:14: error: incompatible function pointer types initializing &#x27;typeof(int (*)(const char *, void *, fuse_darwin_fill_dir_t, off_t, struct fuse_file_info *, enum fuse_readdir_flags))&#x27; (aka &#x27;int (*)(const char *, void *, int (*)(void *, const char *, const struct fuse_darwin_attr *, long long, enum fuse_fill_dir_flags), long long, struct fuse_file_info *, enum fuse_readdir_flags)&#x27;) with an expression of type &#x27;int (const char *, void *, fuse_fill_dir_t, off_t, struct fuse_file_info *, enum fuse_readdir_flags)&#x27; (aka &#x27;int (const char *, void *, int (*)(void *, const char *, const struct stat *, long long, enum fuse_fill_dir_flags), long long, struct fuse_file_info *, enum fuse_readdir_flags)&#x27;) [-Wincompatible-function-pointer-types]
  336 |     readdir:    avfsd_readdir,
      |                 ^~~~~~~~~~~~~
20 warnings and 2 errors generated.
make[1]: *** [Makefile:439: avfsd.o] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-92311-3913548722/avfs-1.3.0/fuse&#x27;
make: *** [Makefile:442: all-recursive] Error 1</pre>
