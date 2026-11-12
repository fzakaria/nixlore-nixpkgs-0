From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] {bounty,felix-fm,hayabusa-sec,klipper-estimator,yek}: fix build with libgit2
Date: Thu, 12 Nov 2026 17:52:04 +0000
Message-ID: <587280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587280
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #584347

Hydra builds: [bounty](https://hydra.nixos.org/build/352353155), [felix-fm](https://hydra.nixos.org/build/352870538), [hayabusa-sec](https://hydra.nixos.org/build/352377996), [klipper-estimator](https://hydra.nixos.org/build/352407749), [yek](https://hydra.nixos.org/build/352559983)

Cause: `cargoSetupHook` sets `LIBGIT2_NO_VENDOR=1` since #537108, so `libgit2-sys` must find a system libgit2 in its supported version range or its build script aborts. `hayabusa-sec` did not have libgit2 in `buildInputs`. The others pin `libgit2-sys` 0.16/0.17, which accept only libgit2 1.7/1.8, while nixpkgs has 1.9, and upstream still uses the old crate.

Fix: One commit per package. `hayabusa-sec` gets `libgit2` in `buildInputs`. `bounty`, `felix-fm`, `klipper-estimator` and `yek` set `LIBGIT2_NO_VENDOR=0` in `preBuild` to use the bundled libgit2 (same as `amp`). `hayabusa-sec` and `bounty` are also updated to the latest releases (4.4.0, 1.0.16; `bounty` gets an `updateScript` and changelog). `cert-x-gen` has the same cause but needs a larger update and comes in a separate PR.

Tested: `nix-build -A` for `bounty`, `felix-fm`, `hayabusa-sec`, `klipper-estimator` and `yek` on x86_64-linux (all successful)

AI disclosure: the fixes and this description were drafted with Claude Code (claude-sonnet-5-5). I reviewed the diff and the test results myself.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587280
base-commit: c4c3c4129d84bbdb85f14365e19455e1eef873b4
