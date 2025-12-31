From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: vampire, a dependency of isabelle
Date: Wed, 31 Dec 2025 10:37:06 +0000
Message-ID: <475553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475553
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

use nixos-unstable-small enable global cudaSupport on nixpkgs

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

hydra search doesn't work for me. 500

### Relevant log output
```console
from ./Lib/Environment.hpp:24,
                 from Lib/Sys/Multiprocessing.cpp:24:
./Lib/Hash.hpp: In static member function 'static typename std::enable_if<(! std::is_base_of<Kernel::Unit, T>::value), unsigned int>::type Lib::DefaultHash2::hash(T*)':
./Lib/Hash.hpp:299:51: error: 'uintptr_t' does not name a type [-Wtemplate-body]
  299 |     return static_cast<unsigned>(reinterpret_cast<uintptr_t>(ptr));
      |                                                   ^~~~~~~~~
./Lib/Hash.hpp:26:1: note: 'uintptr_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   25 | #include "Lib/Option.hpp"
  +++ |+#include <cstdint>
   26 | 
In file included from Lib/DHMap.hpp:29,
                 from Lib/Environment.hpp:24,
                 from Lib/Timer.cpp:27:
Lib/Hash.hpp: In static member function 'static typename std::enable_if<(! std::is_base_of<Kernel::Unit, T>::value), unsigned int>::type Lib::DefaultHash2::hash(T*)':
Lib/Hash.hpp:299:51: error: 'uintptr_t' does not name a type [-Wtemplate-body]
  299 |     return static_cast<unsigned>(reinterpret_cast<uintptr_t>(ptr));
      |                                                   ^~~~~~~~~
Lib/Hash.hpp:26:1: note: 'uintptr_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   25 | #include "Lib/Option.hpp"
  +++ |+#include <cstdint>
   26 | 
In file included from ./Lib/DHMap.hpp:29,
                 from ./Lib/Environment.hpp:24,
                 from Lib/Sys/SyncPipe.cpp:20:
./Lib/Hash.hpp: In static member function 'static typename std::enable_if<(! std::is_base_of<Kernel::Unit, T>::value), unsigned int>::type Lib::DefaultHash2::hash(T*)':
./Lib/Hash.hpp:299:51: error: 'uintptr_t' does not name a type [-Wtemplate-body]
  299 |     return static_cast<unsigned>(reinterpret_cast<uintptr_t>(ptr));
      |                                                   ^~~~~~~~~
./Lib/Hash.hpp:26:1: note: 'uintptr_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   25 | #include "Lib/Option.hpp"
  +++ |+#include <cstdint>
   26 | 
make: *** [Makefile:550: obj/35820X/Lib/Sys/SyncPipe.o] Error 1
make: *** [Makefile:550: obj/35820X/SAT/MinisatInterfacingNewSimp.o] Error 1
make: *** [Makefile:550: obj/35820X/Lib/Sys/Multiprocessing.o] Error 1
Lib/Timer.cpp: In function 'void timer_sigalrm_handler(int)':
Lib/Timer.cpp:134:11: warning: ignoring return value of 'ssize_t read(int, void*, size_t)' declared with attribute 'warn_unused_result' [-Wunused-result]
  134 |       read(perf_fd, &last_instruction_count_read, sizeof(long long));
      |       ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make: *** [Makefile:550: obj/35820X/Lib/Timer.o] Error 1
make: *** [Makefile:550: obj/35820X/Lib/Environment.o] Error 1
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

isabelle     @jwiegley @jvanbruegge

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475553
