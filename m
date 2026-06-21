From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] neovim-unwrapped, tree-sitter: add optional wasmtime support
Date: Sun, 21 Jun 2026 23:16:42 +0000
Message-ID: <534075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534075
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds opt-in WebAssembly parser support for Neovim/tree-sitter without changing default builds.

- adds `wasmtime_36`, pinned to the supported Wasmtime 36.x C API
- adds `tree-sitter.override { wasmSupport = true; }`
- adds `neovim-unwrapped.override { wasmSupport = true; }`
- keeps default `wasmtime`, `tree-sitter`, and `neovim-unwrapped` derivations unchanged

Neovim upstream defaults `ENABLE_WASMTIME` to `OFF`, so nixpkgs keeps the same default. Users can opt in when they need `vim.treesitter.language.add(... .wasm)` support.

The tree-sitter CMake path is only used for `wasmSupport = true` because the Makefile install cannot enable `TREE_SITTER_FEATURE_WASM`.

Supersedes https://github.com/NixOS/nixpkgs/pull/394870

Reminded about implementing wasm support when neovim-nightly-overlay was broken due to upstream wasm related changes. Keeping wasm stuff opt-in so we can just get support added without forcing rebuilds for everyone else not using it.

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/534075
base-commit: c5960ac784611190c430d02b93d62c2082e1a51d
