From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Tue, 11 Nov 2025 23:10:16 +0000
Message-ID: <439314.c3519071864@nixpkgs.nixlore.dev>
In-Reply-To: <439314@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3519071864
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke cross-compiled gcc for x86_64-cygwin, which unfortunately is not reproducible on master.

host=linux/target=cygwin works, but host=cygwin/target=cygwin is broken.

PIC is disabled when building libiberty, but enabled when building c++tools.  This makes the latter fail to link:

```
x86_64-pc-cygwin-g++ -static-libstdc++ -static-libgcc -Wl,--stack,12582912 -fPIE  -o g++-mapper-server.exe server.o resolver.o ../libcody/libcody.a ../libiberty/pic/libiberty.a
/nix/store/88pzg489jr5x8pzzz0y7dp3pljpmvmay-x86_64-pc-cygwin-binutils-2.44/bin/x86_64-pc-cygwin-ld: cannot find ../libiberty/pic/libiberty.a: No such file or directory
collect2: error: ld returned 1 exit status
make: *** [Makefile:102: g++-mapper-server.exe] Error 1
```

This may be an upstream bug, but I thought I'd make a note of it.
