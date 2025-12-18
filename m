From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bambu-studio: fix build with gcc15
Date: Thu, 18 Dec 2025 21:38:57 +0000
Message-ID: <472188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472188
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch from merged upstream PR:
https://www.github.com/bambulab/BambuStudio/pull/8555
https://github.com/bambulab/BambuStudio/commit/434752bf643933f22348d78335abe7f60550e736

Fixes build failure with gcc15:
```
/build/source/src/mcut/source/math.cpp:660:15: error: 'uint32_t' does
not name a type
  660 |         const uint32_t N = polygon_vertices.size();
      |               ^~~~~~~~
/build/source/src/mcut/source/math.cpp:25:1: note: 'uint32_t' is
defined in header '<cstdint>'; this is probably fixable by
adding '#include <cstdint>'
   24 | #include <algorithm> // std::sort
  +++ |+#include <cstdint>
   25 | #include <cstdlib>
/build/source/src/mcut/source/math.cpp:661:20: error: 'N' was not
declared in this scope
  661 |         out.resize(N);
      |                    ^
/build/source/src/mcut/source/math.cpp:669:13: error: 'uint32_t' was not
declared in this scope
  669 |         for(uint32_t i =0; i < N; ++i)
      |             ^~~~~~~~
/build/source/src/mcut/source/math.cpp:669:13: note: 'uint32_t' is
defined in header '<cstdint>'; this is probably fixable by
adding '#include <cstdint>'
```
---

Part of fixes for gcc15 update:
https://github.com/NixOS/nixpkgs/pull/440456

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/472188
base-commit: 3b37e90216a6143a89ed92b9853cc6dfa841f8c7
