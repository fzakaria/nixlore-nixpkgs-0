From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: shrink bootstrap closure
Date: Mon, 11 May 2026 06:10:26 +0000
Message-ID: <513872.c4417999196@nixpkgs.nixlore.dev>
In-Reply-To: <513872@nixpkgs.nixlore.dev>
References: <513872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513872#issuecomment-4417999196
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll try to get something that fails on multiple machines. It has something to do a bit more with the `/nix/store` filesystem, than anything else.

Here is my reproducer (requires inode numbers to exceed `2^32`):

```
# create a filesystem with 2**32 inode numbers. takes about a day:

$ fallocate -l 10GiB btrfs.img
$ mkfs.btrfs btrfs.img
$ mkdir i
$ sudo mount btrfs.img i/
$ sudo chown $USER i
$ cd i
$ perl -e 'for (1..4400000000) { open $my, ">", "foo"; close $my; unlink "foo"; }'

# trigger the build failure:
$ nix build github:NixOS/nixpkgs/staging#pkgsi686Linux.minimal-bootstrap.coreutils-musl --store $PWD --eval-store $PWD -L
$ nix build github:NixOS/nixpkgs/staging#pkgsi686Linux.minimal-bootstrap.coreutils-musl --store $PWD --eval-store $PWD -L --rebuild
...
bootstrap-coreutils-musl> + rm -rf /nix/store/b9s7wmfj5znh9dgjbdghin1gn9cak1z2-bootstrap-coreutils-musl-9.10/share/info /nix/store/b9s7wmfj5znh9dgjbdghin1gn9cak1z2-bootstrap-coreutils-musl-9.10/share/man
bootstrap-coreutils-musl> rm: `/nix/store/b9s7wmfj5znh9dgjbdghin1gn9cak1z2-bootstrap-coreutils-musl-9.10/share/man' changed dev/ino
```
