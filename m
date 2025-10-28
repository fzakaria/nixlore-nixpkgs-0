From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] double-conversion: add pkg-config and testing
Date: Tue, 28 Oct 2025 17:54:46 +0000
Message-ID: <456507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456507
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-opened the PR after https://github.com/NixOS/nixpkgs/pull/456027 so we can merge it into staging.

* Add pkg-config generation
* Enable testing
* Create dev output
```console
tree result-dev
result-dev
├── include
│   └── double-conversion
│       ├── bignum-dtoa.h
│       ├── bignum.h
│       ├── cached-powers.h
│       ├── diy-fp.h
│       ├── double-conversion.h
│       ├── double-to-string.h
│       ├── fast-dtoa.h
│       ├── fixed-dtoa.h
│       ├── ieee.h
│       ├── string-to-double.h
│       ├── strtod.h
│       └── utils.h
├── lib
│   ├── cmake
│   │   └── double-conversion
│   │       ├── double-conversionConfig.cmake
│   │       ├── double-conversionConfigVersion.cmake
│   │       ├── double-conversionTargets.cmake
│   │       └── double-conversionTargets-release.cmake
│   └── pkgconfig
│       └── double-conversion.pc
└── nix-support
    └── propagated-build-inputs

cat result-dev/lib/pkgconfig/double-conversion.pc 
includedir=/02qcpld1y6xhs5gz9bchpxaw0xdhmsp5dv88lh25r2ss44kh8dxz/include
libdir=/nix/store/v6zsf9xqxv12shsr10j0bjdxv8w81b05-double-conversion-3.3.1/lib

Cflags: -I/02qcpld1y6xhs5gz9bchpxaw0xdhmsp5dv88lh25r2ss44kh8dxz/include
Description: Binary-decimal and decimal-binary routines for IEEE doubles
Libs: -L/nix/store/v6zsf9xqxv12shsr10j0bjdxv8w81b05-double-conversion-3.3.1/lib
Name: double-conversion
Version: 3.3.1
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/456507
base-commit: 708d21374164b9990c0fdf571383ac754201f7ef
