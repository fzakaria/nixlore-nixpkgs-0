From: "Smephite" <Smephite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bender: 0.28.2 -> 0.32.0
Date: Thu, 18 Jun 2026 10:07:46 +0000
Message-ID: <532944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532944
X-GitHub-Login: Smephite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates bender from 0.28.2 to 0.32.0. Based on #511264 by @Liamolucko.

The main change in 0.32.0 is the new `bender-slang` crate, a C++ bridge to the
[slang](https://github.com/MikePopoloski/slang) SystemVerilog parser. It uses
cmake FetchContent to fetch slang, fmt, and mimalloc at build time, which is
blocked by the Nix sandbox.

The fix patches `crates/bender-slang/build.rs` to inject
`FETCHCONTENT_SOURCE_DIR_*` cmake variables pointing at pre-fetched Nix store
paths via `replaceVars`. The three sources are fetched separately from their
nixpkgs counterparts because `bender-slang` compiles slang with specific
compile-time defines (`SLANG_USE_MIMALLOC`, `SLANG_BOOST_SINGLE_HEADER`, etc.)
that must match between the library and the cxx bridge to avoid C++ ABI
incompatibilities.

Shell completions for bash, fish, and zsh are also added via `bender completion`.

Changelog: https://github.com/pulp-platform/bender/blob/main/CHANGELOG.md

This PR was authored with assistance from Claude Code (claude-sonnet-4-6).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/532944
base-commit: 6f7dde8641ad9a1b6c08431bcfe2ea395c3faec0
