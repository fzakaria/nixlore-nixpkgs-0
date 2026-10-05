From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linphonePackages.bc-ispell: fix build with glibc 2.44, fix static build
Date: Mon, 05 Oct 2026 19:05:56 +0000
Message-ID: <570584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570584
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two fixes for `linphonePackages.bc-ispell`, which currently fails to build on master.

- **glibc 2.44:** ispell's `config.h` does `#define index strchr`. With glibc 2.44 in C23 mode `strchr` is a `_Generic` macro, so glibc's own declaration of `index()` expands into it and fails to parse (`config.h:554:15: error: expected identifier or '(' before '_Generic'`). Build with `-std=gnu17`, as the `ispell` package already does.
- **Static:** `CMakeLists.txt` hardcodes `add_library(... SHARED ...)`, so the `ENABLE_STATIC`/`BUILD_SHARED_LIBS` flags were no-ops and `pkgsStatic` failed to link a shared library against static musl. Drop the `SHARED` keyword so `BUILD_SHARED_LIBS` decides, and set it from `isStatic`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570584
base-commit: 0b348c6b5541e8b3ac13db6682447d0bbfc5696d
