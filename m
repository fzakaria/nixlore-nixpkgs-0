From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The `hardeningDisable` environment variable does nothing
Date: Wed, 28 Oct 2020 22:16:23 +0000
Message-ID: <101979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101979
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

The `hardeningDisable` argument to `stdenv.mkDerivation` should also be able to be used as an environment variable. This is  according to the official [documentation](https://nixos.org/manual/nixpkgs/stable/#sec-hardening-in-nixpkgs). However this flags seems to be ignored by the gcc wrapper.

> Both parameters take a list of flags as strings. The special "all" flag can be passed to hardeningDisable to turn off all hardening.         **These flags can also be used as environment variables for testing or development purposes.**

### How to reproduce
```
tom@pctom ~/nixpkgs (master) > nix-shell -I nixpkgs=./. --pure -p stdenv.cc --run 'hardeningDisable=all cc -Wall -Werror -g -O0 ./test.c'
In file included from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/stdio.h:27,
                 from ./test.c:1:
/nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/features.h:397:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror=cpp]
  397 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
cc1: all warnings being treated as errors
```
and with `NIX_DEBUG=1`
```
tom@pctom ~/nixpkgs (master) [1]> nix-shell -I nixpkgs=./. --pure -p stdenv.cc --run 'NIX_DEBUG=1 hardeningDisable=all cc -Wall -Werror -g -O0 ./test.c'
HARDENING: disabled flags: pie
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling fortify
HARDENING: enabling stackprotector
HARDENING: enabling strictoverflow
HARDENING: enabling format
HARDENING: enabling pic
extra flags before to /nix/store/shs8kax43dk69fh94g5w4bc1ra3nv2j2-gcc-9.3.0/bin/gcc:
  -O2
  -D_FORTIFY_SOURCE=2
  -fstack-protector-strong
  --param
  ssp-buffer-size=4
  -fno-strict-overflow
  -Wformat
  -Wformat-security
  -Werror=format-security
  -fPIC
  -Wl\,-dynamic-linker
  -Wl\,/nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib/ld-linux-x86-64.so.2
original flags to /nix/store/shs8kax43dk69fh94g5w4bc1ra3nv2j2-gcc-9.3.0/bin/gcc:
  -Wall
  -Werror
  -g
  -O0
  ./test.c
extra flags after to /nix/store/shs8kax43dk69fh94g5w4bc1ra3nv2j2-gcc-9.3.0/bin/gcc:
  -B/nix/store/fym51l26jrpzhlvaj607wd3im9511j2q-gcc-9.3.0-lib/lib
  -B/nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib/
  -idirafter
  /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include
  -idirafter
  /nix/store/shs8kax43dk69fh94g5w4bc1ra3nv2j2-gcc-9.3.0/lib/gcc/x86_64-unknown-linux-gnu/9.3.0/include-fixed
  -B/nix/store/8madhhcxhxlf0rrc5hdsk65l206r3cc6-gcc-wrapper-9.3.0/bin/
  -Wl\,-rpath
  -Wl\,/nix/store/kpkldkdmwr47g5mbgskssfn7xkhwagfg-shell/lib64
  -Wl\,-rpath
  -Wl\,/nix/store/kpkldkdmwr47g5mbgskssfn7xkhwagfg-shell/lib
  -L/nix/store/bdf8iipzya03h2amgfncqpclf6bmy3a1-glibc-2.32/lib
  -L/nix/store/fym51l26jrpzhlvaj607wd3im9511j2q-gcc-9.3.0-lib/lib
In file included from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/stdio.h:27,
                 from ./test.c:1:
/nix/store/a2n8nrsf215x01a7fv8l94crdjwf69pa-glibc-2.32-dev/include/features.h:397:4: error: #warning _FORTIFY_SOURCE requires compiling with optimization (-O) [-Werror=cpp]
  397 | #  warning _FORTIFY_SOURCE requires compiling with optimization (-O)
      |    ^~~~~~~
cc1: all warnings being treated as errors
```
Note that you need the following in `test.c`
```c
#include <stdio.h>

int main(int argc, const char *argv[]) {
    printf("hello world %d\n", argc);
    return 0;
}
```
### Expected behavior
I expect to be able to compile the above c code without optimizations, this means that i want the hardening flags to be disabled. I remember that it used to work before with just the environment variable.

### Investigation
After performing a git bisect, it pointed me to the following commit: https://github.com/NixOS/nixpkgs/commit/0884027ef56c0e7cac94e1c0a42c2a1610c8ef5c

This commit seems to be the issue here. Take a look at these changes to inside that commit.
This part removes the `hardeningDisable` check in the shell script: https://github.com/NixOS/nixpkgs/commit/0884027ef56c0e7cac94e1c0a42c2a1610c8ef5c#diff-dce60f05a7abed8baa6f406188356f22b814b9fae359281dd6ff599fe1ada6c9L12-L15

and this portion implements the check inside nix: https://github.com/NixOS/nixpkgs/commit/0884027ef56c0e7cac94e1c0a42c2a1610c8ef5c#diff-282a02cc3871874f16401347d8fadc90d59d7ab11f6a99eaa5173c3867e1a160R77-R81

**Notify maintainers**
@Ericson2314 (created the relevant commit)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 21.03pre248170.007126eef72 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre249162.1dc37370c48"`
 - channels(tom): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - stdenv.cc
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101979
