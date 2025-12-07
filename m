From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swift: fix build with gcc15
Date: Sun, 07 Dec 2025 21:34:20 +0000
Message-ID: <468796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468796
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patches from merged upstream commits:
https://github.com/llvm/llvm-project/commit/7e44305041d96b064c197216b931ae3917a34ac1
https://github.com/llvm/llvm-project/commit/7abf44069aec61eee147ca67a6333fc34583b524 (does not apply with `fetchpatch`)
https://github.com/swiftlang/swift/commit/a5c727125e952839c373fe47e9f9e359db3d4d38

Fixes build failure with gcc15:
```
/build/src/llvm-project/llvm/include/llvm/ADT/SmallVector.h:109:62:
error: use of undeclared identifier 'uint64_t'
  109 |     std::conditional_t<sizeof(T) < 4 && sizeof(void *) >= 8, uint64_t,
      |                                                              ^~~~~~~~
...
/build/src/llvm-project/llvm/lib/Target/X86/MCTargetDesc/X86MCTargetDesc.h:86:50:
error: unknown type name 'uint64_t'
   86 |                               int MemoryOperand, uint64_t TSFlags);
      |                                                  ^
...
/build/src/swift/stdlib/include/llvm/ADT/SmallVector.h:93:69:
error: use of undeclared identifier 'uint64_t'
    typename std::conditional<sizeof(T) < 4 && sizeof(void *) >= 8, uint64_t,                                                                    ^
```
---

Part of fixes for gcc15 update:
https://github.com/NixOS/nixpkgs/pull/440456

---

Currently does not build on linux because of #462451
Patches included in PR fix header errors that come up before, but it stops on same errors as on `master`:
```text
/build/src/llvm-project/llvm/include/llvm/Support/type_traits.h:35:13: error: missing '#include <type_traits>'; 'is_class' must be defined before it is used
      !std::is_class<UnderlyingT>::value && // Filter conversion operators.
            ^
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/468796
base-commit: d0af1f97891d0c8b2d81b15e8a330f1cce331da8
