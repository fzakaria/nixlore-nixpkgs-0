From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildgrid: init at 0.8.11
Date: Fri, 05 Jun 2026 23:00:39 +0000
Message-ID: <528618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528618
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on #567957 (`python3Packages.buildgrid-metering-client: init at 0.0.4`) — the metering client used to be defined inline here; it's now split out into its own `python3Packages` entry per review feedback, and this branch is rebased on top of it.

Initial packaging of the [BuildGrid](https://gitlab.com/BuildGrid/buildgrid) platform, a remote execution service implementing Google's REAPI and RWAPI.

`doCheck` is enabled; upstream's test suite requires additional test dependencies not declared in `pyproject.toml`'s `tests` extra, and its `pytest` `addopts` enable a pycodestyle-as-test plugin and coverage reporting, which aren't relevant here, so those are stripped via `pytestFlags`. A handful of test files/cases are disabled: the S3-backed cases require a `moto_server` instance already running (not available in the nixpkgs test sandbox), and `test_download_file`/`test_download_file_failure` have an upstream bug comparing a path against the wrong base directory. `doInstallCheck` is left disabled since there's no meaningful install-time check for this package beyond what `pytestCheckHook` already covers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/528618
base-commit: 751359fcc0ce04884131e00a1d53ea9304ac9d54
