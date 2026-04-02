From: "rodrada" <rodrada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ncftp: fails to build in cross-compilation environment
Date: Thu, 02 Apr 2026 15:07:42 +0000
Message-ID: <506037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506037
X-GitHub-Login: rodrada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When trying to compile a `aarch64` system in a `x86_64` machine, `ncftp` fails to find `ar` and aborts the build process.

### Steps to reproduce

1. Add `ncftp` to `environment.systemPackages`
2. Set `nixpkgs.hostPlatform = "aarch64-linux"`
3. Set `nixpkgs.buildPlatform = "x86_64-linux"`
4. Run a system rebuild

### Expected behaviour

`ncftp` should build correctly and `nixos-rebuild` should not abort.

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/lkfrjp4syhlibb70jmx78jvihqgd27sa-ncftp-aarch64-unknown-linux-gnu-3.3.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/srmcb353pp7lk7gnc85ncxc1cmdgbcgm-ncftp-aarch64-unknown-linux-gnu-3.3.0
       Last 25 log lines:
       > make[1]: Entering directory '/build/ncftp-3.3.0/Strn'
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn DStrCat.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn DStrFree.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn Dynscpy.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn Strncpy.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn strtokc.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn DStrCatList.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn DStrInit.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn Dynsrecpy.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn Strnpcat.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn DStrCpy.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn DStrNew.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn StrFree.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn Strnpcpy.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn DStrCpyList.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn Dynscat.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn Strncat.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn Strntok.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn Strncpy_NoZeroPad.c -c
       > aarch64-unknown-linux-gnu-gcc -D_REENTRANT -g -O2 -D_LARGEFILE64_SOURCE -DLINUX=78020 -DLINUX_LIBC=5 -DHAVE_CONFIG_H -DLINUX=78020 -DLINUX_LIBC=5 -I/build/ncftp-3.3.0 -I/build/ncftp-3.3.0/libncftp -I/build/ncftp-3.3.0/sio -I/build/ncftp-3.3.0/Strn Strncat_NoZeroPad.c -c
       > ar r libStrn.a DStrCat.o      DStrFree.o  Dynscpy.o   Strncpy.o   strtokc.o DStrCatList.o  DStrInit.o  Dynsrecpy.o    Strnpcat.o DStrCpy.o      DStrNew.o   StrFree.o Strnpcpy.o DStrCpyList.o  Dynscat.o   Strncat.o Strntok.o Strncpy_NoZeroPad.o        Strncat_NoZeroPad.o
       > /nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash: line 1: ar: command not found
       > make[1]: *** [Makefile:56: libStrn.a] Error 127
       > make[1]: Leaving directory '/build/ncftp-3.3.0/Strn'
       > make: *** [Makefile:33: libs] Error 2
       For full logs, run:
         nix log /nix/store/lkfrjp4syhlibb70jmx78jvihqgd27sa-ncftp-aarch64-unknown-linux-gnu-3.3.0.drv
error: Cannot build '/nix/store/hwnrpg2wi7mqvdn4bv2s6ahycrx8h9rd-duplicity-3.0.7-aarch64-unknown-linux-gnu.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b1gg7iy8nv2wh7affghzyca0adlmpxwa-duplicity-3.0.7-aarch64-unknown-linux-gnu
         /nix/store/ygivqcndjby6g892b65kba6dh4m8g32n-duplicity-3.0.7-aarch64-unknown-linux-gnu-dist
error: Cannot build '/nix/store/hkhc4056wpk6r34wslqgfhqb6b96kdmx-unit-script-duplicity-start.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kl4kq5qav88i2bfll2vi8b2c3l28yrhl-unit-script-duplicity-start
error: Cannot build '/nix/store/4i7bvaw67hs9by6fw948cwjamhjr1bqp-unit-duplicity.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2n90wxjfgxlf0xl7d1ln2sfdjddd7faa-unit-duplicity.service
error: Cannot build '/nix/store/7c36d0rwyqgn0n0la52bdwfpmvrg9pg4-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0bb2jrkghqxyrha3844nv0xwzkm3a1fw-system-units
error: Cannot build '/nix/store/8wijprdhv2ws1sfswy8xfy6m3y3dv5p3-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3slmw6inyfvqsn46cx41sfcjf2ikymp8-etc
error: Cannot build '/nix/store/7mmagdic41nml1yzcnaa0li55wd5xr8q-nixos-system-server-26.05.20260328.8110df5.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/kmzlzs9cjv6wqj68zr8rzwd549m5b7iw-nixos-system-server-26.05.20260328.8110df5
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.20, NixOS, 26.05 (Yarara), 26.05.20260328.8110df5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/dj9rm8vy5k06wsy0793xa5q9whlf1rv5-source`

### Notify maintainers

@bjornfor 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/506037
