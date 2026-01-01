From: "naotoo1" <naotoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lrzsz: fails to build with GCC 15 / C23 default
Date: Thu, 01 Jan 2026 22:44:14 +0000
Message-ID: <476064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476064
X-GitHub-Login: naotoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The lrzsz package fails to build with GCC 15 due to the compiler's new default C23 standard. The old C code (from 2001) uses outdated function prototypes and implicit declarations that are rejected by C23's stricter rules.

This is a different issue from #368867, which addressed GCC 14 compatibility (fixed in PR #367989). This is a new failure introduced when nixpkgs switched to GCC 15 around December 30, 2024.

### Steps to reproduce

1. Update nixpkgs to commit `cad22e7d996aea55ecab064e84834289143e44a0` or later (December 30, 2024)
2. Run: `nix-build -A lrzsz`
3. Build will fail with C23 compilation errors

### Expected behaviour

The package should build successfully, as it did with GCC 14 and earlier versions.

### Screenshots

_No response_

### Relevant log output
```console
long-options.h:8:6: error: prototype declaration
    8 | void parse_long_options __P ((int _argc, char **_argv,
      |      ^~~~~~~~~~~~~~~~~~
long-options.c:60:12: error: too many arguments to function 'usage'; expected 0, have 1
   60 |           (*usage) (0);
      |           ~^~~~~~~  ~
long-options.c:63:12: error: too many arguments to function 'version'; expected 0, have 1
   63 |           (*version) (0);
      |           ~^~~~~~~~~  ~
long-options.c:65:11: warning: implicit declaration of function 'exit' [-Wimplicit-function-declaration]
   65 |           exit (0);
      |           ^~~~
long-options.c:27:1: note: include '<stdlib.h>' or provide a declaration of 'exit'
   26 | #include "long-options.h"
  +++ |+#include <stdlib.h>
   27 |
long-options.c:65:11: warning: incompatible implicit declaration of built-in function 'exit' [-Wbuiltin-declaration-mismatch]
   65 |           exit (0);
      |           ^~~~
make[2]: *** [Makefile:157: long-options.o] Error 1
make[1]: *** [Makefile:172: all-recursive] Error 1
make: *** [Makefile:282: all-recursive-am] Error 2
```
### Additional context

Root cause: GCC 15 switched its default C standard from C17 to C23 in November 2024. C23 has stricter requirements for function prototypes and rejects implicit function declarations.

Affected packages (dependency chain):
lrzsz → minicom → man-paths → system-path → nixos-system

Other packages that depend on lrzsz: picocom, zssh, moserial, xmodem

Temporary workaround: Pin nixpkgs to commit c0b0e0fddf73fd517c3471e546c0df87a42d53f4 (before GCC 15 switch)

Possible fixes:
- Add compiler flag `-std=gnu17` to lrzsz build
- Patch lrzsz source code to fix C23 compatibility issues

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

### Notify maintainers

Package is orphaned (no maintainers listed).

Cc: @Emantor @linsui @peterhoeg (maintainers of dependent packages minicom, moserial, picocom)

---

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/476064
