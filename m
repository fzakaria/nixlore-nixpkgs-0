From: "varun-qumulo" <varun-qumulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] binutils: add zstdSupport option; perf: read zstd-compressed debug sections
Date: Mon, 27 Jul 2026 21:24:48 +0000
Message-ID: <546439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546439
X-GitHub-Login: varun-qumulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes support for reading zstd-compressed debug sections in perf. To do so, it needs binutils that supports zstd (`--with-zstd`, added in binutils 2.40, but nixpkgs built it without zstd.),

The first commit adds a `zstdSupport` option to binutils, defaulting to off because binutils is rebuilt during the stdenv bootstrap, whose package set cannot provide zstd, and enabling it by default would be a mass rebuild (ie. sometime later, we should set up an override living in `pkgs/stdenv/linux/default.nix`)

With the default off, the `binutils-unwrapped` derivation is unchanged, verified by comparing `nix-instantiate -A binutils-unwrapped` and `-A stdenv` output before and after (identical `.drv` paths), so this PR causes no rebuilds beyond perf.

The second commit wraps perf with a zstd-enabled binutils. The override passes `pkg-config` and `zstd` explicitly because the native `binutils-unwrapped` is inherited from the stdenv bootstrap, so `.override` re-evaluates its captured arguments in a bootstrap package set where zstd does not evaluate.

It also adds `perf.tests.zstd-debug-sections`: compile a test binary, compress its debug sections with zstd, and check that addr2line resolves a symbol back to its source line. The same script run against stock binutils fails (`objcopy: --compress-debug-sections=zstd: binutils is not built with zstd support`), so the test fails without the fix.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/546439
base-commit: 5f0dc9a0153be4a724176e0b436e06a7e1bfe4fe
