From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.{sourmash,rocksdict,geoarrow-rust-io,temporalio}: fix build with system zstd
Date: Fri, 13 Nov 2026 17:58:28 +0000
Message-ID: <587784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587784
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #584347

Hydra builds: [sourmash](https://hydra.nixos.org/build/352486334), [rocksdict](https://hydra.nixos.org/build/352484811), [geoarrow-rust-io](https://hydra.nixos.org/build/353057993), [temporalio](https://hydra.nixos.org/build/352874379)

Part of #570944

Cause: `cargoSetupHook` sets `ZSTD_SYS_USE_PKG_CONFIG` since #537108, so `zstd-sys` needs a system libzstd, which none of these packages provided. In the Python package set `zstd` is the Python binding, so `pkgs.zstd` has to be used explicitly (same as the recent `nutpie` fix). After that, `sourmash` stopped at the runtime-deps check (`cachetools<7`, nixpkgs has 7.1.7) and `temporalio` at `nexus-rpc==1.4.0` (nixpkgs has 1.5.0).

Fix: One commit per package: `pkgs.zstd` in `buildInputs`, `pkg-config` in `nativeBuildInputs`, and `inherit (pkgs) zstd` in `python-packages.nix` (for `geoarrow-rust-io` the package takes `pkgs` instead, so its declaration stays in place). `geoarrow-rust-io` shares its builder with `geoarrow-rust-core`, which gets the same inputs. `temporalio` is updated to 1.36.0 first (pins `nexus-rpc==1.5.0`). `sourmash` 4.9.4 is the latest release, so `cachetools` is relaxed with `pythonRelaxDeps` (upstream main already allows `<8`). `lancedb` and `raygeo` have the same cause but are left out (big build / open PR).

Tested: `nix-build -A python313Packages.{sourmash,rocksdict,geoarrow-rust-io,temporalio}` on x86_64-linux (all successful)

AI disclosure: the fix and this description were drafted with Claude Code (claude-sonnet-5-5). I reviewed the diff and the test results myself.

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587784
base-commit: c62bc7fe817344b59e316bafb9ad209b7d9fa2a3
