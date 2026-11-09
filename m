From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musl: move libc.a to a separate static output
Date: Mon, 09 Nov 2026 00:15:21 +0000
Message-ID: <568099.c6729187131@nixpkgs.nixlore.dev>
In-Reply-To: <568099@nixpkgs.nixlore.dev>
References: <568099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568099#issuecomment-6729187131
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i checked out this PR locally, hit some build failures:
```
$ git show
commit 6dbf885085e964f0af3b7a176b2df912cda62efc (HEAD -> pr-568099)
Author: Gavin John <gavinnjohn@gmail.com>
Date:   2026-09-28 19:01:00 -0400

    musl: split libc.a into separate static output

    musl's libc.a is ~3MB and is never used in dynamically-linked pkgsMusl. Splitting this
    into a seperate output allows for this to only be fetched when actually needed.

    Context: I have a ~31MB image using dynamically linked musl, meaning that libc.a here
    is actually ~10% of the entire image.

    (cherry picked from commit 1bb94dd13ad388c6b279a046afaa292e56312491)
$ nix-build -A pkgsMusl.stdenv.cc.cc
...
error: builder for '/nix/store/wb9f2czlz39gjxd6zxi9zlxyz50kv63h-gcc-16.2.0.drv' failed with exit code 2;
       last 30 log lines:
       > checking whether strnlen is declared... x86 SHA1
       > checking for stdlib.h... (cached) yes
       > checking for unistd.h... (cached) yes
       > checking for sys/param.h... (cached) yes
       > checking for getpagesize... (cached) yes
       > checking for working mmap... yes
       > checking whether canonicalize_file_name must be declared... yes
       > checking for SHA1 HW acceleration support... yes
       > checking for working strncmp... yes
       > configure: updating cache ./config.cache
       > configure: creating ./config.status
       > config.status: creating Makefile
       > config.status: creating testsuite/Makefile
       > config.status: creating config.h
       > config.status: executing default commands
       > x86 SHA1
       > checking for stdlib.h... (cached) yes
       > checking for unistd.h... (cached) yes
       > checking for sys/param.h... (cached) yes
       > checking for getpagesize... (cached) yes
       > checking for working mmap... yes
       > checking for working strncmp... yes
       > configure: updating cache ./config.cache
       > configure: creating ./config.status
       > config.status: creating Makefile
       > config.status: creating testsuite/Makefile
       > config.status: creating config.h
       > config.status: executing default commands
       > make[1]: Leaving directory '/build/build'
       > make: *** [Makefile:1098: all] Error 2
       For full logs, run:
          nix log /nix/store/wb9f2czlz39gjxd6zxi9zlxyz50kv63h-gcc-16.2.0.drv
```
totally in support of the idea though: happy to help move it along if you're still interested in this. there's also  similar work happening over here, in case you missed it: https://github.com/NixOS/nixpkgs/pull/577666
