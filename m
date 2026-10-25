From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zlib: fix build for wasm targets
Date: Sun, 25 Oct 2026 15:53:27 +0000
Message-ID: <578862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578862
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.wasi32.zlib` does not build. Commit 82e9e3c3e886 (`zlib: fix shared library with modern llvm bintools`) adds `NIX_LDFLAGS = "--undefined-version"` for all LLVM linkers of version 17 or higher. wasm-ld does not accept this option, thus all link tests in `configure` fail, and the build stops.

This PR removes the option for wasm hosts. Wasm has no shared libraries, thus the option has no function there. The derivations for other platforms do not change.

## Tests

- `nix-instantiate` of `zlib`, `pkgsLLVM.zlib`, `pkgsStatic.zlib`, `pkgsLLVM.pkgsStatic.zlib`, `pkgsCross.mingwW64.zlib` and `pkgsCross.aarch64-multiplatform.zlib`: the same `.drv` paths as before. Only `pkgsCross.wasi32.zlib` changes.
- `pkgsCross.wasi32.zlib` builds.
- A small C program that links `-lz` builds with `pkgsCross.wasi32.stdenv`. In wasmtime, it does `compress` and `uncompress` and gives the correct data.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578862
base-commit: 8e87351979ee0b72041974f2a6d8d70a77351ed7
