From: "DerGrumpf" <DerGrumpf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pomme-client, pomme-launcher: init
Date: Wed, 19 Aug 2026 00:18:54 +0000
Message-ID: <554124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554124
X-GitHub-Login: DerGrumpf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

Adds `pomme-client` and `pomme-launcher`, packaged together since `pomme-launcher` is a Tauri-based GUI that downloads and spawns `pomme-client` as its game process. Both come from the same upstream monorepo ([PommeMC/Client](https://github.com/PommeMC/Client)), a Rust-native Minecraft client with a Vulkan renderer.

`pomme-launcher` is built to detect a `pomme-client` binary sitting next to its own executable and prefer that over downloading one from GitHub releases at runtime; this package symlinks the Nix-built `pomme-client` into `pomme-launcher`'s output for exactly that reason, so the packaged launcher never needs network access to fetch a client binary, and the client it does run is correctly linked against Nix store paths.

Notable packaging details:
- Upstream requires a nightly Rust toolchain (`portable_simd` in `simdnbt`, plus `thiserror`'s nightly-only backtrace support pulled in transitively via `azalea-buf`). Since IFD-based nightly overlays aren't usable inside nixpkgs, this uses the documented `RUSTC_BOOTSTRAP = "1"` workaround (same approach as `polars`/`arrow2`).
- `pomme-client` is wrapped with `makeWrapper` to set `LD_LIBRARY_PATH` for Vulkan/Wayland/X11/audio libs at runtime, since `buildRustPackage` doesn't do this automatically.
- `pomme-launcher` is a Tauri v2 app using `pnpm` for its frontend; both live in a pnpm workspace whose lockfile is at the repo root rather than under the app directory.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/554124
base-commit: 566b4440dbf06352ed5504a51aa9db035a0bb9dd
