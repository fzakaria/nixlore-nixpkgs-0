From: "zwang20" <zwang20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `i686-linux.xwayland`
Date: Sun, 28 Jun 2026 11:30:15 +0000
Message-ID: <536264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536264
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```bash
nix build nixpkgs#legacyPackages.i686-linux.xwayland
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
FAILED: [code=1] os/liblibxserver_os.a.p/backtrace.c.o 
gcc -Ios/liblibxserver_os.a.p -Ios -I../os -I. -I.. -IXext -I../Xext -IXi -I../Xi -Icomposite -I../composite -Idamageext -I../damageext -Ifb -I../fb -Iglamor -I../glamor -Imi -I../mi -Imiext/damage -I../miext/damage -Imiext/sync -I../miext/sync -Idbe -I../dbe -Idix -I../dix -Idri3 -I../dri3 -Iinclude -I../include -Ipresent -I../present -Irandr -I../randr -Irender -I../render -Ixfixes -I../xfixes -I/nix/store/645nn5zz1q04bkz4kkby6xwi9ia99fsv-xorgproto-2025.1/include -I/nix/store/k6j0d3arp5fapmgfjiy2mifmvsa42wxw-xtrans-1.6.0/include -I/nix/store/dry6vgf7mca08h86sgq618d3rw48ab03-systemd-260.2-dev/include -I/nix/store/498bh82a97h3g93fl1akzw8067g6ga4k-pixman-0.46.4/include/pixman-1 -I/nix/store/k5f9yjq3l16mrrbn1p5n6grfrwvdkwsm-libxkbfile-1.1.3-dev/include -I/nix/store/2rp8nz9sy261nqgm2vixw6zm5wmyvwyz-libxfont_2-2.0.7-dev/include -I/nix/store/23500qxcqmcy4l43rg9l36fliyd06kdz-libxdmcp-1.1.5-dev/include -I/nix/store/2jrfl1hakx0b860brm0b223s30fhib98-libunwind-1.8.3-dev/include -I/nix/store/7ncbjan6n4chinx1x6hq7yhag5gigg52-libxau-1.0.12-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -std=gnu99 -DHAVE_DIX_CONFIG_H -fno-strict-aliasing -fvisibility=hidden -Wall -Wpointer-arith -Wmissing-declarations -Wformat=2 -Wstrict-prototypes -Wmissing-prototypes -Wnested-externs -Wbad-function-cast -Wold-style-definition -Wunused -Wuninitialized -Wshadow -Wmissing-noreturn -Wmissing-format-attribute -Wredundant-decls -Werror=implicit -Werror=nonnull -Werror=init-self -Werror=main -Werror=missing-braces -Werror=sequence-point -Werror=return-type -Werror=trigraphs -Werror=array-bounds -Werror=write-strings -Werror=address -Werror=int-to-pointer-cast -Werror=pointer-to-int-cast -fPIC -isystem/nix/store/fwb167gz8ri1ayb0qqrvxdxkf0hsyiwi-libtirpc-1.3.7-dev/include/tirpc -D_DEFAULT_SOURCE -D_BSD_SOURCE -DHAS_FCHOWN -DHAS_STICKY_DIR_BIT -DCLIENTIDS -MD -MQ os/liblibxserver_os.a.p/backtrace.c.o -MF os/liblibxserver_os.a.p/backtrace.c.o.d -o os/liblibxserver_os.a.p/backtrace.c.o -c ../os/backtrace.c
../os/backtrace.c: In function 'print_registers':
../os/backtrace.c:96:52: error: passing argument 3 of '_ULx86_get_reg' from incompatible pointer type [-Wincompatible-pointer-types]
   96 |         ret = unw_get_reg(&cursor, regs[i].regnum, &val);
      |                                                    ^~~~
      |                                                    |
      |                                                    uint64_t * {aka long long unsigned int *}
In file included from /nix/store/2jrfl1hakx0b860brm0b223s30fhib98-libunwind-1.8.3-dev/include/libunwind-x86.h:184,
                 from /nix/store/2jrfl1hakx0b860brm0b223s30fhib98-libunwind-1.8.3-dev/include/libunwind.h:23,
                 from ../os/backtrace.c:41:
/nix/store/2jrfl1hakx0b860brm0b223s30fhib98-libunwind-1.8.3-dev/include/libunwind-common.h:329:46: note: expected 'unw_word_t *' {aka 'unsigned int *'} but argument is of type 'uint64_t *' {aka 'long long unsigned int *'}
  329 | extern int unw_get_reg (unw_cursor_t *, int, unw_word_t *);
      |                                              ^~~~~~~~~~~~
```

### Additional context

[inbrvsdazhy1ayvxqcp39sz8f94n8xdz-xwayland-24.1.12.drv](https://github.com/user-attachments/files/29435938/inbrvsdazhy1ayvxqcp39sz8f94n8xdz-xwayland-24.1.12.log)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

@Emantor @K900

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
GitHub: https://github.com/NixOS/nixpkgs/issues/536264
