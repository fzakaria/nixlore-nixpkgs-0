From: "rebizzz" <rebizzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ananicy-cpp: fix missing <cstring> include with glibc 2.42
Date: Thu, 13 Aug 2026 08:40:37 +0000
Message-ID: <552211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552211
X-GitHub-Login: rebizzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ananicy-cpp 1.2.0 fails to build when using glibc 2.42 because `argument.cpp` calls `std::memset` without including `<cstring>` directly. Prior to glibc 2.42 this worked via a transitive include, but that was removed as part of header dependency tightening.

The error from clang:
```
error: no member named 'memset' in namespace 'std'; did you mean simply 'memset'?
   24 |   std::memset(buffer.get(), 0, sz);
```
This patch adds `#include <cstring>` at the top of `argument.cpp`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

> **Automation disclosure**: This patch was identified and the fix was drafted with assistance from an AI tool (Claude Sonnet 4.6). The output was manually reviewed and verified by building locally before submission. The `Assisted-by:` trailer is present in the commit per policy.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552211
base-commit: 83b954ea1d2e014a4205e932685bf9517a43b3a6
