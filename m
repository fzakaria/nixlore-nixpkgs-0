From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vowpal-wabbit: 9.10.0 -> 9.11.2
Date: Thu, 23 Apr 2026 05:18:16 +0000
Message-ID: <512640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512640
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #475479
- https://hydra.nixos.org/build/324352526
- Release note: https://github.com/VowpalWabbit/vowpal_wabbit/releases/tag/9.11.2
- Diff: https://github.com/VowpalWabbit/vowpal_wabbit/compare/9.10.0...9.11.2

Fixes the compilation error with gcc15:
```
In file included from /build/source/vowpalwabbit/config/include/vw/config/options.h:7,
                 from /build/source/vowpalwabbit/config/src/cli_help_formatter.cc:8:
/build/source/vowpalwabbit/config/include/vw/config/option.h:28:35: error: 'uint32_t' was not declared in this scope
   28 |   virtual void visit(typed_option<uint32_t>& /*option*/){};
      |                                   ^~~~~~~~
/build/source/vowpalwabbit/config/include/vw/config/option.h:12:1: note: 'uint32_t' is defined in header '<cstdint>'; this is probably fixable by adding '#include <cstdint>'
   11 | #include <set>
  +++ |+#include <cstdint>
   12 | #include <sstream>
...
```
Enabled basic unit tests. Our packaged `gtest` now requires C++17, which in combination with this project's default C++14 setting will cause ABI incompatibility issues in the bundled `string-view-lite` library. Changed to "-DUSE_LATEST_STD=ON" for more future proof.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/512640
base-commit: 98daa48cd16125d0b269bbaa4bf88ae4da147496
