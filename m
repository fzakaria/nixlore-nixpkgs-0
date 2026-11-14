From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mac-fdisk: vendor patches & fix build
Date: Sat, 14 Nov 2026 18:18:29 +0000
Message-ID: <588253.r5906297587@nixpkgs.nixlore.dev>
In-Reply-To: <588253@nixpkgs.nixlore.dev>
References: <588253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588253#pullrequestreview-5906297587
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

ppc64 is still not happy with the state of things:
```
gcc    -c -o fdisk.o fdisk.c
fdisk.c:105:30: error: conflicting types for '__vector128'; have 'struct <anonymous>'
  105 | } __attribute((aligned(16))) __vector128;
      |                              ^~~~~~~~~~~
In file included from /nix/store/a8awipln39w0pzg5syp9d9mcjy3jiw9s-glibc-2.44-57-dev/include/linux/types.h:5,
                 from /nix/store/a8awipln39w0pzg5syp9d9mcjy3jiw9s-glibc-2.44-57-dev/include/linux/openat2.h:5,
                 from /nix/store/a8awipln39w0pzg5syp9d9mcjy3jiw9s-glibc-2.44-57-dev/include/bits/fcntl-linux.h:469,
                 from /nix/store/a8awipln39w0pzg5syp9d9mcjy3jiw9s-glibc-2.44-57-dev/include/bits/fcntl.h:68,
                 from /nix/store/a8awipln39w0pzg5syp9d9mcjy3jiw9s-glibc-2.44-57-dev/include/fcntl.h:35,
                 from fdisk.c:66:
/nix/store/a8awipln39w0pzg5syp9d9mcjy3jiw9s-glibc-2.44-57-dev/include/asm/types.h:36:32: note: previous declaration of '__vector128' with type '__vector128'
   36 | } __attribute__((aligned(16))) __vector128;
      |                                ^~~~~~~~~~~
```
…, but it's better than before I suppose.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
