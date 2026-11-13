From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] {trunk-ng,nail-parquet,worker-build,tokscale,cc-switch-cli}: fix build with system zstd
Date: Fri, 13 Nov 2026 14:39:10 +0000
Message-ID: <587711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587711
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #584347

Hydra builds: [trunk-ng](https://hydra.nixos.org/build/352550926), [nail-parquet](https://hydra.nixos.org/build/352425793), [worker-build](https://hydra.nixos.org/build/352558044), [tokscale](https://hydra.nixos.org/build/352549270), [cc-switch-cli](https://hydra.nixos.org/build/352355022)

Part of #570944

Cause: `cargoSetupHook` sets `ZSTD_SYS_USE_PKG_CONFIG` since #537108, so `zstd-sys` needs a system libzstd, which none of these packages provided. `cc-switch-cli` also needs a system sqlite for `libsqlite3-sys` (rusqlite no longer builds its bundled copy), and `tokscale` 4.22.1 has five timezone tests that cannot run in the sandbox.

Fix: One commit per package: `zstd` is added to `buildInputs` (plus `sqlite` and `pkg-config` for `cc-switch-cli`, `pkg-config` for `nail-parquet`). `worker-build`, `tokscale` and `cc-switch-cli` are updated to the latest release first (0.9.0, 4.22.1, 5.11.3; the already-merged `cc-switch-cli` patch is dropped). The five skipped `tokscale` tests fail because chrono reads zoneinfo only from the hardcoded `/usr/share/zoneinfo`, which the sandbox lacks. `tuliprox` has the same cause and is not part of this PR (it needs a large update and a very long build).

Tested: `nix-build -A` for `trunk-ng`, `nail-parquet`, `worker-build`, `tokscale` and `cc-switch-cli` on x86_64-linux (all successful, including the test suites)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/587711
base-commit: 4ae25df2c68d889251c436d487553bc8f4e12030
