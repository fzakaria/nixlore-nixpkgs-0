From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stdenv/linux on powerpc64le
Date: Mon, 23 Mar 2026 18:32:53 +0000
Message-ID: <501737.c4112839742@nixpkgs.nixlore.dev>
In-Reply-To: <501737@nixpkgs.nixlore.dev>
References: <501737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501737#issuecomment-4112839742
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running (with suitable `NIX_CONF_DIR` and `NIX_PATH` env var contents, since my machine is not natively NixOS) on top of d53327cc9eaecf2153a10c203e5bba54236c7582 (just what I happen to have checked out at the moment; should be close enough to HEAD to be meaningful?)
```
./maintainers/scripts/bootstrap-files/refresh-tarballs.bash --commit --targets=powerpc64le-unknown-linux-gnu
nix-build -A hello --argstr system powerpc64le-linux
```
ran to completion and had these towards the end:
```
Executing versionCheckPhase
Successfully managed to find version 2.12.3 in the output of the command /nix/store/rbcmh8qd37aa2iy6bq98pcv4x4qhq5ar-hello-2.12.3/bin/hello --version
hello (GNU Hello) 2.12.3
Copyright (C) 2026 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <https://gnu.org/licenses/gpl.html>.
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

Written by Karl Berry, Sami Kerola, Jim Meyering,
and Reuben Thomas.
Finished versionCheckPhase
```
and
```
  File: /nix/store/rbcmh8qd37aa2iy6bq98pcv4x4qhq5ar-hello-2.12.3/bin/hello
  Size: 80056           Blocks: 1          IO Block: 131072 regular file
Device: 0,153   Inode: 432441      Links: 1
Access: (0755/-rwxr-xr-x)  Uid: ( 1000/  nixbld)   Gid: (  100/  nixbld)
Access: 2026-03-23 18:30:34.948945369 +0000
Modify: 2026-03-23 18:30:35.024937712 +0000
Change: 2026-03-23 18:30:35.088931264 +0000
 Birth: 2026-03-23 18:30:34.948945369 +0000
```
I think that means everything worked?  If that's right, I'll raise the commit as a PR. :)
