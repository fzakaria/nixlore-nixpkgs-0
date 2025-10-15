From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [perl-updates] Fix cross compilations of perl and modules required for nixos-container
Date: Wed, 15 Oct 2025 11:09:19 +0000
Message-ID: <452218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452218
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary

This patch improves compatibility of Perl’s bundled modules when running under **miniperl** — both during bootstrap and as a build environment for Perl-based tooling used in cross-compilation.

---

### Motivation

The primary goal is to enable **cross-compilation of the `nixos-container` package and its dependencies**.

During cross builds, `miniperl` is not just a bootstrap tool — it also serves as the execution environment for pure-Perl build systems such as `Module::Build` and `Module::Build::Tiny`.
These build systems are used by many of Perl’s bundled modules (including `CPAN::Meta` and `CPAN::Meta::YAML`) and in turn depend on functionality from `Encode` and `B`, which are not available in `miniperl`.

This patch ensures that `miniperl` can execute these build scripts successfully, enabling the full cross-build chain for `nixos-container`.

---

### Changes

- **`Parse::CPAN::Meta::_slurp`**
  Replaced `Encode::decode` (unavailable under `miniperl`) with a pure-Perl fallback using `utf8::decode`.
  This ensures reliable UTF-8 decoding without relying on XS modules.

- **`Parse::CPAN::Meta::_find_magic_vstring`**
  Reimplemented to avoid dependency on the XS-based `B` module.
  The new version:
  - uses `B` when available (native builds),
  - falls back to a pure-Perl heuristic for vstring detection under `miniperl`.

---

### Context

When cross-compiling Perl (e.g. in `pkgsCross`), `miniperl` is used to run `Module::Build`-style setup scripts for core and bundled CPAN modules.
Because `miniperl` lacks compiled extensions (`Encode.so`, `B.so`), these scripts would previously fail during parsing of `META.json` and related metadata.

---

### Open question: rebuild impact

The related change that adds an explicit `perl ./Build` invocation in the build logic currently triggers a large number of rebuilds across dependent packages.
Avoiding this would require introducing conditional logic that makes the code significantly less readable and maintainable.

Possible options:

1. **Keep as is** – cleaner code, but causes more rebuilds initially.
2. **Add conditional logic** – less readable but minimizes rebuild impact.
3. **Do (2) temporarily**, then follow up with a clean refactor in a separate PR targeting `staging`.

Feedback from maintainers on the preferred trade-off would be appreciated.

---

### Result

- `Module::Build` and `Module::Build::Tiny` now work correctly under `miniperl`.
- `CPAN::Meta` and its dependent modules build successfully in cross environments.
- Cross-builds for `nixos-container` and related Perl tooling now complete without error.
- No behavior changes for normal build

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/452218
base-commit: 50fa4797425e323148d6a90fe76ca45312a835b9
