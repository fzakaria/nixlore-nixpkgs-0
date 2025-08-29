From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: enable pie
Date: Fri, 29 Aug 2025 11:39:16 +0000
Message-ID: <437366.c3236744720@nixpkgs.nixlore.dev>
In-Reply-To: <437366@nixpkgs.nixlore.dev>
References: <437366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437366#issuecomment-3236744720
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, I might have confused that with another ongoing Python build and not noticed the mistake.

The issue is probably the missing glibc startup script for PIE in the glibc passed to the intermediary build on aarch64-linux.

```
configure:5317: checking whether the C compiler works
configure:5339: gcc    conftest.c  >&5
/nix/store/dpga1m1nig9kkx86yrpm4fm05h4x31vy-binutils-2.44/bin/ld: cannot find Scrt1.o: No such file or directory
collect2: error: ld returned 1 exit status
configure:5343: $? = 1
configure:5383: result: no
configure: failed program was:
| /* confdefs.h */
| #define _NETBSD_SOURCE 1
| #define __BSD_VISIBLE 1
| #define _DARWIN_C_SOURCE 1
| #define _PYTHONFRAMEWORK ""
| #define _XOPEN_SOURCE 700
| #define _XOPEN_SOURCE_EXTENDED 1
| #define _POSIX_C_SOURCE 200809L
| /* end confdefs.h.  */
| 
| int
| main (void)
| {
| 
|   ;
|   return 0;
| }
configure:5388: error: in `/build/Python-3.13.7':
configure:5390: error: C compiler cannot create executables
