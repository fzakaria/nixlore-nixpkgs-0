From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vastai: init at 1.5.6
Date: Wed, 02 Sep 2026 19:18:15 +0000
Message-ID: <559251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559251
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package Vast.ai CLI and Python SDK 1.5.6 for managing Vast.ai GPU cloud resources.

Homepage: https://vast.ai/
Release: https://github.com/vast-ai/vast-cli/releases/tag/v1.5.6

The package uses the tagged Poetry release and its complete runtime dependency set. Vast.ai still requires borb 2.x for PDF support, while nixpkgs' primary borb package has moved to 3.x, so this adds a parallel `python3Packages.borb_2` package rather than downgrading the existing attribute.

OpenSSH and rsync are included in the wrappers for remote-copy workflows. The pip-oriented passive update check is disabled by default because updates are managed by nixpkgs, while retaining an explicit environment override.

A downstream patch hardens API keys, 2FA session keys, legacy-key migration, and backup-code exports. Secrets are published atomically from owner-only temporary files; legacy migration is also no-clobber so a delayed migration cannot overwrite a concurrently updated key. The hardening is proposed upstream at https://github.com/vast-ai/vast-cli/pull/505.

Validation included an exact rebuild, runtime dependency and import checks, credential-mode regression tests, isolated offline CLI/entrypoint smokes, wrapper/closure inspection, and the configured upstream test selection: 1,506 passed and 43 live/integration or stale tar tests were deselected. No real credentials or cloud resources were used by package tests.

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
- [x] Follows the [automation/AI policy]: 5.6 sol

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
GitHub: https://github.com/NixOS/nixpkgs/pull/559251
base-commit: 6285de71f95376a62cdf991b8eaea34ef93eaf78
