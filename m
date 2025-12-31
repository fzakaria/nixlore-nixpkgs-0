From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libmspub
Date: Wed, 31 Dec 2025 10:00:04 +0000
Message-ID: <475540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475540
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libmspub is a dependency of scribus
### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

use nixos-unstable-small enable global cudaSupport on nixpkgs
```

error: Cannot build '/nix/store/gqyzcjp7c2kdn8qg0qjpx18s9ydw4phr-libmspub-0.1.4.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/axm05fnchdcpyj25q0xvknpv6kbwrs0l-libmspub-0.1.4
copying path '/nix/store/3vzqgd2jnbhr1d7h7mdhr32k1p4lx4yx-dependent-map-0.4.0.1-doc' from 'https://cache.nixos.org'
error: Cannot build '/nix/store/zxyak31knhwy20dvi52akjr5n9i44kbb-scribus-1.7.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hrvig4vskhnbipn4c04cs5x1pjh3vrp4-scribus-1.7.0
```
### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

hydra search doesn't work for me. 500

### Relevant log output
```console
In file included from PolygonUtils.h:19,
                 from PolygonUtils.cpp:10:
Coordinate.h: In member function 'double libmspub::Coordinate::getWidthIn() const':
Coordinate.h:32:19: error: 'int64_t' was not declared in this scope
   32 |     return double(int64_t(m_xe) - m_xs) / EMUS_IN_INCH;
      |                   ^~~~~~~
Coordinate.h:14:1: note: 'int64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   13 | #include "MSPUBConstants.h"
  +++ |+#include <cstdint>
   14 | 
Coordinate.h: In member function 'double libmspub::Coordinate::getHeightIn() const':
Coordinate.h:36:19: error: 'int64_t' was not declared in this scope
   36 |     return double(int64_t(m_ye) - m_ys) / EMUS_IN_INCH;
      |                   ^~~~~~~
Coordinate.h:36:19: note: 'int64_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
make[3]: *** [Makefile:547: PolygonUtils.lo] Error 1
make[3]: Leaving directory '/build/source/src/lib'
make[2]: *** [Makefile:386: all-recursive] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:492: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:403: all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2-cachyos, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

### Notify maintainers

@arthsmn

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475540
