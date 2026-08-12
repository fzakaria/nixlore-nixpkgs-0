From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ccacheStdenv: preserve stdenv adapter composition
Date: Wed, 12 Aug 2026 18:52:49 +0000
Message-ID: <552016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552016
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #300579.

`ccacheWrapper` and `ccacheStdenv` used `makeOverridable` to expose ccache-specific configuration, but that replaced underlying compiler wrapper and stdenv overrides. So when we had stdenv adapters like useMoldLinker, those reconfigured ccache instead of modifying the wrapped stdenv. Similarly environements like `stdnevNoCC` and `clangstdenv` kept using the replacement stdenv.

The fix here is to forward the compiler and stdenv overrides to the wrapped objects, and also expose the compiler wrapped by ccache so `useMoldLinker` can check if that GCC supports `-fuse-ld=mold` from the compiler itself instead of from ccache.

- Built `hello`, `zlib`, `libffi`, and `libyaml` with the ordinary linker and with `useMoldLinker`, including composition with globally configured `ccacheStdenv`.
- Confirmed the mold-linked outputs show `mold 2.41.0` in their `.comment` sections and ran the resulting `hello` executable as well.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/552016
base-commit: b1e860856580c71976bb29e0cfecc3377681960a
