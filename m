From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.aarch64-multiplatform.gcc
Date: Wed, 21 Oct 2026 22:15:55 +0000
Message-ID: <577062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577062
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build github:nixos/nixpkgs/master#pkgsCross.aarch64-multiplatform.gcc.cc`

### Can Hydra reproduce this build failure?

~~Hydra doesn’t try to build the package.~~ Yes. See below for correction.

### Link to Hydra build job

https://hydra.nixos.org/build/347461049

### Relevant log output

```console
libtool: compile:  aarch64-unknown-linux-gnu-gcc -O2 -I/nix/store/kk0f0dj4xi7mpwx9w6x3pfdbkmpql09b-glibc-aarch64-unknown-linux-gnu-2.44-57-dev/include -B/nix/store/a860f82sm242cqllfaxk25cwg9w82h8j-gl
ibc-aarch64-unknown-linux-gnu-2.44-57/lib/ -idirafter /nix/store/kk0f0dj4xi7mpwx9w6x3pfdbkmpql09b-glibc-aarch64-unknown-linux-gnu-2.44-57-dev/include -idirafter /nix/store/nhb0pc8m11q194igm0dim99iwlfak5ni-aarch64-unknown-linux-gnu-gcc-16.2.
0/lib/gcc/aarch64-unknown-linux-gnu/16.2.0/include-fixed -Wl,-rpath,/nix/store/ci92kz9r9hrxmn1cwch0xgrdmyc284h3-gcc-16.2.0-aarch64-unknown-linux-gnu-lib/lib -Wl,-L/nix/store/a860f82sm242cqllfaxk25cwg9w82h8j-glibc-aarch64-unknown-linux-gnu-2
.44-57/lib -Wl,-rpath -Wl,/nix/store/a860f82sm242cqllfaxk25cwg9w82h8j-glibc-aarch64-unknown-linux-gnu-2.44-57/lib -Wl,-dynamic-linker=/nix/store/a860f82sm242cqllfaxk25cwg9w82h8j-glibc-aarch64-unknown-linux-gnu-2.44-57/lib/ld-linux-aarch64.s
o.1 --sysroot=/ -DHAVE_CONFIG_H -I. -I../../../gcc-16.2.0/libgomp -I../../../gcc-16.2.0/libgomp/config/linux -I../../../gcc-16.2.0/libgomp/config/posix -I../../../gcc-16.2.0/libgomp -I../../../gcc-16.2.0/libgomp/../include -Wall -Werror -ft
ls-model=initial-exec -pthread -DUSING_INITIAL_EXEC_TLS -O2 -I/nix/store/kk0f0dj4xi7mpwx9w6x3pfdbkmpql09b-glibc-aarch64-unknown-linux-gnu-2.44-57-dev/include -B/nix/store/a860f82sm242cqllfaxk25cwg9w82h8j-glibc-aarch64-unknown-linux-gnu-2.44
-57/lib/ -idirafter /nix/store/kk0f0dj4xi7mpwx9w6x3pfdbkmpql09b-glibc-aarch64-unknown-linux-gnu-2.44-57-dev/include -idirafter /nix/store/nhb0pc8m11q194igm0dim99iwlfak5ni-aarch64-unknown-linux-gnu-gcc-16.2.0/lib/gcc/aarch64-unknown-linux-gn
u/16.2.0/include-fixed -Wl,-rpath,/nix/store/ci92kz9r9hrxmn1cwch0xgrdmyc284h3-gcc-16.2.0-aarch64-unknown-linux-gnu-lib/lib -Wl,-L/nix/store/a860f82sm242cqllfaxk25cwg9w82h8j-glibc-aarch64-unknown-linux-gnu-2.44-57/lib -Wl,-rpath -Wl,/nix/sto
re/a860f82sm242cqllfaxk25cwg9w82h8j-glibc-aarch64-unknown-linux-gnu-2.44-57/lib -Wl,-dynamic-linker=/nix/store/a860f82sm242cqllfaxk25cwg9w82h8j-glibc-aarch64-unknown-linux-gnu-2.44-57/lib/ld-linux-aarch64.so.1 -MT oacc-init.lo -MD -MP -MF .
deps/oacc-init.Tpo -c ../../../gcc-16.2.0/libgomp/oacc-init.c -o oacc-init.o >/dev/null 2>&1
../../../gcc-16.2.0/libgomp/target.c: In function 'gomp_get_uid_for_device.part.0':
../../../gcc-16.2.0/libgomp/target.c:5956:31: error: '__builtin___snprintf_chk' output may be truncated before the last format character [-Werror=format-truncation=]
 5956 |       snprintf (uid, ln, "%s%d", STR_OMP_DEV_PREFIX, device_num);
      |                               ^
In file included from /nix/store/nhb0pc8m11q194igm0dim99iwlfak5ni-aarch64-unknown-linux-gnu-gcc-16.2.0/aarch64-unknown-linux-gnu/sys-include/stdio.h:974,
                 from ../../../gcc-16.2.0/libgomp/target.c:39:
In function 'snprintf',
    inlined from 'gomp_get_uid_for_device.part.0' at ../../../gcc-16.2.0/libgomp/target.c:5956:7:
/nix/store/nhb0pc8m11q194igm0dim99iwlfak5ni-aarch64-unknown-linux-gnu-gcc-16.2.0/aarch64-unknown-linux-gnu/sys-include/bits/stdio2.h:68:10: note: '__builtin___snprintf_chk' output between 10 and 20 bytes into a destination of size 19
   68 |   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   69 |                                    __glibc_objsize (__s), __fmt,
      |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   70 |                                    __va_arg_pack ());
      |                                    ~~~~~~~~~~~~~~~~~
```

### Additional context

```
            └───/nix/store/6qrfz2g1cnvsfgfdqrak493r55l04n0j-php-with-extensions-8.5.12.drv
                └───/nix/store/szdnl7pfnsp7ckjddhp0g73gn0rwgv7h-php-aarch64-unknown-linux-gnu-8.5.12.drv
                    └───/nix/store/vhrslf44hv750nsz9ddy42b5jm7zvgxn-valgrind-aarch64-unknown-linux-gnu-3.27.1.drv
                        └───/nix/store/ym8pwjkli80sn5zwas1dy0hwhqxpy4rs-gdb-aarch64-unknown-linux-gnu-17.2.drv
                            └───/nix/store/psbjkhhld9mccji49fwx8c6yw2zsw9b2-gcc-16.2.0-aarch64-unknown-linux-gnu.drv
```

if we can break this dependency in any way I would also be satisfied with that

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/audrey/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/audrey/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/audrey/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/audrey/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/06j1ymvybr8z3ckwyxw1bh87ahx1i938-lix-2.95.3/share`
 - nixpkgs: `/nix/store/khpd3j1mg5ac4mgaqmhyci8kj872krxj-nixpkgs-src-patched`

### Notify maintainers

@vcunat @Ericson2314 @balsoft @andir @pyrox0

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577062
