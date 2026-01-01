From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_28: unbreak builds
Date: Thu, 01 Jan 2026 20:42:56 +0000
Message-ID: <475643.c3704090333@nixpkgs.nixlore.dev>
In-Reply-To: <475643@nixpkgs.nixlore.dev>
References: <475643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475643#issuecomment-3704090333
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a chroot store:

```
building '/nix/store/a2yf1y4p8czx6fcdijhqg21kzhch2cin-aaa.drv'...
  File: /
  Size: 10              Blocks: 2          IO Block: 131072 directory
Device: 0,31    Inode: 2325268     Links: 10
Access: (0750/drwxr-x---)  Uid: ( 1000/  nixbld)   Gid: (  100/  nixbld)
Access: 2026-01-01 20:41:19.257846517 +0000
Modify: 2026-01-01 20:41:19.285846489 +0000
Change: 2026-01-01 20:41:19.285846489 +0000
 Birth: 2026-01-01 20:41:19.257846517 +0000
UID: 1000
```

Without:

```
building '/nix/store/a2yf1y4p8czx6fcdijhqg21kzhch2cin-aaa.drv'...
  File: /
  Size: 10              Blocks: 2          IO Block: 131072 directory
Device: 0,35    Inode: 3326204     Links: 10
Access: (0750/drwxr-x---)  Uid: (65534/  nobody)   Gid: (  100/  nixbld)
Access: 2026-01-01 20:39:20.477963224 +0000
Modify: 2026-01-01 20:39:20.503963199 +0000
Change: 2026-01-01 20:39:20.503963199 +0000
 Birth: 2026-01-01 20:39:20.477963224 +0000
UID: 1000
chmod: changing permissions of '/': Operation not permitted
```

The owner is different then so the permission error makes sense.
