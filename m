From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.xarray: skip distributed tests on Darwin
Date: Sat, 15 Aug 2026 21:40:11 +0000
Message-ID: <553127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553127
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xarray/tests/test_distributed.py spins up a dask.distributed scheduler and workers that communicate over loopback TCP. The macOS build sandbox blocks this, so every test in the file fails with
"PermissionError: [Errno 1] Operation not permitted", breaking the build on Darwin.

These tests only started running on Darwin in commit 1fb2a0732be7 ("python3Packages.xarray: collect more tests with optional-dependencies"). Before that, distributed was not a check input, so the whole file was skipped at collection time via its top-level
pytest.importorskip("distributed"). That commit added optional-dependencies.parallel (= [ dask ] ++ dask.optional-dependencies.complete, which pulls in distributed) to nativeCheckInputs, so the file is now collected and executed.

Ignore the file on Darwin only, keeping full coverage on Linux where Hydra builds this package (mirroring how the distributed package itself sets doCheck = false).

Assisted-by: Anthropic Opus 4.8 in Kiro CLI 2.18.1

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/553127
base-commit: 09058fd92c8d32f85941fe111ee519e3b4feafe3
