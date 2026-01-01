From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_28: unbreak builds
Date: Thu, 01 Jan 2026 20:37:29 +0000
Message-ID: <475643.c3704086709@nixpkgs.nixlore.dev>
In-Reply-To: <475643@nixpkgs.nixlore.dev>
References: <475643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475643#issuecomment-3704086709
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, this seems to happen both with cppnix and lix when run as root / daemon:
```
nix-build test.nix
fetching path input 'path:/nix/store/6fzkz7pmhfwk0hdz1lss4ivkg39d9if2-source'
this derivation will be built:
  /nix/store/vs1szvi9py9ldaiiksvpd6fpr02rvw5d-aaa.drv

building '/nix/store/vs1szvi9py9ldaiiksvpd6fpr02rvw5d-aaa.drv'...
  File: /
  Size: 10              Blocks: 2          IO Block: 131072 directory
Device: 0,35    Inode: 3323552     Links: 10
Access: (0750/drwxr-x---)  Uid: (65534/  nobody)   Gid: (  100/  nixbld)
Access: 2026-01-01 20:35:59.290157022 +0000
Modify: 2026-01-01 20:35:59.322156992 +0000
Change: 2026-01-01 20:35:59.322156992 +0000
 Birth: 2026-01-01 20:35:59.290157022 +0000
chmod: changing permissions of '/': Operation not permitted
error: builder for '/nix/store/vs1szvi9py9ldaiiksvpd6fpr02rvw5d-aaa.drv' failed with exit code 1
```
```nix
cat test.nix
let
  pkgs = import <nixpkgs> { };
in
pkgs.runCommand "aaa" { } ''
  stat /
  chmod 555 /
''
```
```
nix --version
warning: unknown experimental feature 'blake3-hashes'
nix (Lix, like Nix) 2.93.3
```
Doesn't happen with a chroot store.
