From: "ottnorml" <ottnorml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] semgrep: 1.161.0 -> 1.164.0
Date: Tue, 02 Jun 2026 21:25:37 +0000
Message-ID: <527300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527300
X-GitHub-Login: ottnorml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `semgrep` from `1.161.0` to `1.164.0`.

Changelog: https://github.com/semgrep/semgrep/blob/v1.164.0/CHANGELOG.md

This PR also contains small packaging cleanups before the version bump:
- sort inputs, dependencies, and disabled tests;
- remove an unused `callPackage` binding;
- add pytest plugins used by the enabled checks.

`requests-mock` provides the `requests_mock` fixture used by upstream tests, and `pytest-asyncio` provides support for the `asyncio_mode` pytest configuration option.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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

AI assistance was used to draft this PR description; the package update and test results were reviewed before submission.

Tested with:
```console
$ GITHUB_TOKEN=$(gh auth token) nix-update --format --build --test --review --use-update-script --print-commit-message semgrep
[...]

$ nix-build -A semgrep
/nix/store/25p868x9j9fi3189w93pkvh2y7rlagjn-python3.13-semgrep-1.164.0

$ ./result/bin/semgrep --version
1.164.0
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/527300
base-commit: 513c33fbc2a521da0e5a0b836a38c22983db344b
