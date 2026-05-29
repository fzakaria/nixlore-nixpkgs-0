From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfs3g: modernize, adopt, stop using fuse2
Date: Fri, 29 May 2026 23:27:55 +0000
Message-ID: <523159.c4580636104@nixpkgs.nixlore.dev>
In-Reply-To: <523159@nixpkgs.nixlore.dev>
References: <523159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523159#issuecomment-4580636104
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this breaks on darwin.

```
libtool: compile:  clang -std=gnu23 -std=gnu23 -DHAVE_CONFIG_H -I. -I.. -I../include/fuse-lite -g -O2 -Wall -c fuse_kern_chan.c  -fno-common -DPIC -o .libs/libfuse_lite_la-fuse_kern_chan.o
fuse.c:1463:31: error: no member named 'st_atim' in 'struct stat'
 1463 |                 tv[0] = attr->st_atim;
      |                         ~~~~  ^
fuse.c:1468:31: error: no member named 'st_mtim' in 'struct stat'
 1468 |                 tv[1] = attr->st_mtim;
      |                         ~~~~  ^
2 errors generated.
```
