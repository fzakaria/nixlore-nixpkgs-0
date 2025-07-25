From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.s390x.hello
Date: Fri, 25 Jul 2025 08:32:00 +0000
Message-ID: <428260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428260
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix build github:nixos/nixpkgs/nixpkgs-unstable#pkgsCross.s390x.hello -L

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
glibc-nolibgcc-s390x-unknown-linux-gnu> s390x-unknown-linux-gnu-gcc   -shared -static-libgcc  -Wl,-dynamic-linker=/nix/store/n7m8x0i7xdcwh5wjz4lij2gxplspgi2s-glibc-nolibgcc-s390x-unknown-linux-gnu-2.40-66/lib/ld64.so.1 -Wl,-z,defs  -B/build/build/csu/ -Wl,--version-script=gconv.map -Wl,-z,relro -Wl,--hash-style=both -Wl,-z,now -Wl,-rpath,'$ORIGIN'  -L/build/build -L/build/build/math -L/build/build/elf -L/build/build/dlfcn -L/build/build/nss -L/build/build/nis -L/build/build/rt -L/build/build/resolv -L/build/build/mathvec -L/build/build/support -L/build/build/nptl -Wl,-rpath-link=/build/build:/build/build/math:/build/build/elf:/build/build/dlfcn:/build/build/nss:/build/build/nis:/build/build/rt:/build/build/resolv:/build/build/mathvec:/build/build/support:/build/build/nptl -o /build/build/iconvdata/ISO-2022-JP-3.so /build/build/csu/abi-note.o -Wl,--as-needed /build/build/iconvdata/iso-2022-jp-3.os /build/build/iconvdata/libJIS.so /build/build/iconvdata/libJISX0213.so  -Wl,--no-as-needed -Wl,--start-group /build/build/libc.so /build/build/libc_nonshared.a -Wl,--as-needed /build/build/elf/ld.so -Wl,--no-as-needed -Wl,--end-group
glibc-nolibgcc-s390x-unknown-linux-gnu> In file included from ../sysdeps/s390/utf16-utf32-z9.c:501,
glibc-nolibgcc-s390x-unknown-linux-gnu>                  from ../sysdeps/s390/multiarch/utf16-utf32-z9.c:20:
glibc-nolibgcc-s390x-unknown-linux-gnu> ../iconv/loop.c: In function '__from_utf16_loop_vx_cu':
glibc-nolibgcc-s390x-unknown-linux-gnu> ../iconv/loop.c:274:1: error: %r11 cannot be used in 'asm' here
glibc-nolibgcc-s390x-unknown-linux-gnu>   274 | }
glibc-nolibgcc-s390x-unknown-linux-gnu>       | ^
glibc-nolibgcc-s390x-unknown-linux-gnu> ../iconv/loop.c:274:1: error: %r11 cannot be used in 'asm' here
glibc-nolibgcc-s390x-unknown-linux-gnu> In file included from ../sysdeps/s390/utf8-utf16-z9.c:327,
glibc-nolibgcc-s390x-unknown-linux-gnu>                  from ../sysdeps/s390/multiarch/utf8-utf16-z9.c:20:
glibc-nolibgcc-s390x-unknown-linux-gnu> ../iconv/loop.c: In function '__from_utf8_loop_vx':
glibc-nolibgcc-s390x-unknown-linux-gnu> ../iconv/loop.c:274:1: error: %r11 cannot be used in 'asm' here
glibc-nolibgcc-s390x-unknown-linux-gnu>   274 | }
glibc-nolibgcc-s390x-unknown-linux-gnu>       | ^
glibc-nolibgcc-s390x-unknown-linux-gnu> ../iconv/loop.c:274:1: error: %r11 cannot be used in 'asm' here
glibc-nolibgcc-s390x-unknown-linux-gnu> In file included from ../sysdeps/s390/utf8-utf32-z9.c:581,
glibc-nolibgcc-s390x-unknown-linux-gnu>                  from ../sysdeps/s390/multiarch/utf8-utf32-z9.c:20:
glibc-nolibgcc-s390x-unknown-linux-gnu> ../iconv/loop.c: In function '__from_utf8_loop_vx':
glibc-nolibgcc-s390x-unknown-linux-gnu> ../iconv/loop.c:274:1: error: %r11 cannot be used in 'asm' here
glibc-nolibgcc-s390x-unknown-linux-gnu>   274 | }
glibc-nolibgcc-s390x-unknown-linux-gnu>       | ^
glibc-nolibgcc-s390x-unknown-linux-gnu> ../iconv/loop.c:274:1: error: %r11 cannot be used in 'asm' here
glibc-nolibgcc-s390x-unknown-linux-gnu> make[2]: *** [/build/build/sysd-rules:637: /build/build/iconvdata/utf16-utf32-z9.os] Error 1
glibc-nolibgcc-s390x-unknown-linux-gnu> make[2]: *** Waiting for unfinished jobs....
glibc-nolibgcc-s390x-unknown-linux-gnu> make[2]: *** [/build/build/sysd-rules:637: /build/build/iconvdata/utf8-utf16-z9.os] Error 1
glibc-nolibgcc-s390x-unknown-linux-gnu> make[2]: *** [/build/build/sysd-rules:637: /build/build/iconvdata/utf8-utf32-z9.os] Error 1
glibc-nolibgcc-s390x-unknown-linux-gnu> make[2]: Leaving directory '/build/glibc-2.40/iconvdata'
glibc-nolibgcc-s390x-unknown-linux-gnu> make[1]: *** [Makefile:484: iconvdata/others] Error 2
glibc-nolibgcc-s390x-unknown-linux-gnu> make[1]: Leaving directory '/build/glibc-2.40'
glibc-nolibgcc-s390x-unknown-linux-gnu> make: *** [Makefile:9: all] Error 2
error: builder for '/nix/store/585w8a3pgdxl70nqli7k5lxrzf05qx78-glibc-nolibgcc-s390x-unknown-linux-gnu-2.40-66.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/cjzch99fs4scy4vqz5ra2c87rq3mpvsn-libgcc-s390x-unknown-linux-gnu-14.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g5afi1h82260p11nxk6rv4a6sav53ab7-glibc-s390x-unknown-linux-gnu-2.40-66.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q87ac624i3qh6ld4zm224ama55k2z0qs-s390x-unknown-linux-gnu-gcc-wrapper-14.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0zk9vg51q1x9p8lg9ic4rcb0krcsc11g-stdenv-linux.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zlwhd8chj1aral1w309203nirnj741g5-hello-s390x-unknown-linux-gnu-2.12.2.drv' failed to build
```

### Additional context

It was working fine few month ago. It builds fine with nixos-25.05.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 24.11 (Vicuna), 24.11.20250105.cbd8ec4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/g3jyakqb3ipnr6gz5rw10fb17ckr2z00-source`

### Notify maintainers

cc: @trofi best guy ❤️ 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/428260
