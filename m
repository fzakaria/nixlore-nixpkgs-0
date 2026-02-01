From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: herbstluftwm: failure to build
Date: Sun, 01 Feb 2026 21:37:19 +0000
Message-ID: <486045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486045
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Build fails at 98%, uint8_t and ch were not declared

### Steps to reproduce

1. nix build -L nixpkgs/nixos-unstable#herbsluftwm
2. Build fails at 98%

### Expected behaviour

Build should succeed

### Screenshots

_No response_

### Relevant log output
```console
[ 98%] Building CXX object src/CMakeFiles/herbstluftwm.dir/xmainloop.cpp.o
/build/herbstluftwm-0.9.5/src/xconnection.cpp: In function 'std::string iso_8859_1>
/build/herbstluftwm-0.9.5/src/xconnection.cpp:295:9: error: 'uint8_t' was not decl>
  295 |         uint8_t ch = source[i];
      |         ^~~~~~~
/build/herbstluftwm-0.9.5/src/xconnection.cpp:15:1: note: 'uint8_t' is defined in >
   14 | #include "globals.h"
  +++ |+#include <cstdint>
   15 | 
/build/herbstluftwm-0.9.5/src/xconnection.cpp:296:13: error: 'ch' was not declared>
  296 |         if (ch < 0x80) {
      |             ^~
make[2]: *** [src/CMakeFiles/herbstluftwm.dir/build.make:891: src/CMakeFiles/herbs>
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:225: src/CMakeFiles/herbstluftwm.dir/all] Error>
make: *** [Makefile:136: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.64, NixOS, 26.05 (Yarara), 26.05.20260111.ffbc9f8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/ln4j1iqnnzs2ynx2cr88bdh65fmds2aq-source`

### Notify maintainers

@ThibautMarty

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
GitHub: https://github.com/NixOS/nixpkgs/issues/486045
