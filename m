From: "hyblocker" <hyblocker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: wineasio
Date: Fri, 13 Feb 2026 12:45:00 +0000
Message-ID: <490101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490101
X-GitHub-Login: hyblocker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Use `winasio` in a derivation to install into a wineprefix.



### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/321722603

### Relevant log output

```console
evaluation warning: 'wineWowPackages' is deprecated as it is no longer preferred by upstream. Use wineWow64Packages instead
error: Cannot build '/nix/store/409hqmbcx2bw7znzf53m9xrj0qjyglm6-wineasio-1.3.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/z8jpsr10h2m8s23gijnywxa2d6xzbj4m-wineasio-1.3.0
       Last 25 log lines:
       > make[1]: Entering directory '/build/source'
       > gcc -c -I. -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine/windows -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine-development -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine-development/wine/windows -I/opt/wine-stable/include -I/opt/wine-stable/include/wine/windows -I/opt/wine-staging/include -I/opt/wine-staging/include/wine/windows  -m32 -D_REENTRANT -fPIC -Wall -pipe -fno-strict-aliasing -Wdeclaration-after-statement -Wwrite-strings -Wpointer-arith -Werror=implicit-function-declaration -O2 -DNDEBUG -fvisibility=hidden -o build32/asio.c.o asio.c
       > gcc -c -I. -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine/windows -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine-development -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine-development/wine/windows -I/opt/wine-stable/include -I/opt/wine-stable/include/wine/windows -I/opt/wine-staging/include -I/opt/wine-staging/include/wine/windows  -m32 -D_REENTRANT -fPIC -Wall -pipe -fno-strict-aliasing -Wdeclaration-after-statement -Wwrite-strings -Wpointer-arith -Werror=implicit-function-declaration -O2 -DNDEBUG -fvisibility=hidden -o build32/jackbridge.c.o jackbridge.c
       > gcc -c -I. -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine/windows -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine-development -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine-development/wine/windows -I/opt/wine-stable/include -I/opt/wine-stable/include/wine/windows -I/opt/wine-staging/include -I/opt/wine-staging/include/wine/windows  -m32 -D_REENTRANT -fPIC -Wall -pipe -fno-strict-aliasing -Wdeclaration-after-statement -Wwrite-strings -Wpointer-arith -Werror=implicit-function-declaration -O2 -DNDEBUG -fvisibility=hidden -o build32/main.c.o main.c
       > gcc -c -I. -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine/windows -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine-development -I/nix/store/3f8f2fijzc6498j0nk4p2n5xv7g5r5y5-wine-wow64-11.0/include/wine-development/wine/windows -I/opt/wine-stable/include -I/opt/wine-stable/include/wine/windows -I/opt/wine-staging/include -I/opt/wine-staging/include/wine/windows  -m32 -D_REENTRANT -fPIC -Wall -pipe -fno-strict-aliasing -Wdeclaration-after-statement -Wwrite-strings -Wpointer-arith -Werror=implicit-function-declaration -O2 -DNDEBUG -fvisibility=hidden -o build32/regsvr.c.o regsvr.c
       > winebuild -m32 --dll --fake-module -E wineasio.dll.spec build32/asio.c.o build32/jackbridge.c.o build32/main.c.o build32/regsvr.c.o -o build32/wineasio32.dll
       > winegcc build32/asio.c.o build32/jackbridge.c.o build32/main.c.o build32/regsvr.c.o -shared -m32 wineasio.dll.spec -L/usr/lib32/wine -L/usr/lib/wine -L/usr/lib/i386-linux-gnu/wine -L/usr/lib/i386-linux-gnu/wine-development -L/opt/wine-stable/lib -L/opt/wine-stable/lib/wine -L/opt/wine-stable/lib32 -L/opt/wine-stable/lib32/wine -L/opt/wine-staging/lib -L/opt/wine-staging/lib/wine -L/opt/wine-staging/lib32 -L/opt/wine-staging/lib32/wine \
       >         -lodbc32 -lole32 -luuid -lwinmm -o build32/wineasio32.dll.so
       > /nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: cannot find -lodbc32: No such file or directory
       > /nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: cannot find -lole32: No such file or directory
       > /nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: cannot find -luuid: No such file or directory
       > /nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: cannot find -lwinmm: No such file or directory
       > /nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: cannot find -ladvapi32: No such file or directory
       > /nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: cannot find -luser32: No such file or directory
       > /nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: cannot find -lwinecrt0: No such file or directory
       > /nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: cannot find -lkernel32: No such file or directory
       > /nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: cannot find -lntdll: No such file or directory
       > /nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: skipping incompatible /nix/store/fk5m2lbwjkld3cgk53wzmdp8crcgzi7c-glibc-multi-2.42-47/lib/libdl.so when searching for -ldl
       > /nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: skipping incompatible /nix/store/fk5m2lbwjkld3cgk53wzmdp8crcgzi7c-glibc-multi-2.42-47/lib/libm.so when searching for -lm
       > /nix/store/47mn80zqpygykqailwzw8zlag4cgl75q-binutils-2.44/bin/ld: skipping incompatible /nix/store/fk5m2lbwjkld3cgk53wzmdp8crcgzi7c-glibc-multi-2.42-47/lib/libc.so when searching for -lc
       > collect2: error: ld returned 1 exit status
       > winegcc: /nix/store/s6kvx73nh6v9gyz0lkfxijw1lnwcz8qg-gcc-wrapper-15.2.0/bin/gcc failed
       > make[1]: *** [Makefile.mk:103: build32/wineasio32.dll.so] Error 2
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:17: 32] Error 2

...

Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/lux/nixos-config#nixosConfigurations."fartwork".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

I suspect that the deprecation of 32-bit Wine may be related to the failing WineASIO build.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7-zen1, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

### Notify maintainers

@lovesegfault 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490101
