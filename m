From: "jlbribeiro" <jlbribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] terragrunt: 1.0.4 -> 1.1.2
Date: Thu, 23 Jul 2026 00:14:17 +0000
Message-ID: <544720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544720
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Diff:** https://github.com/gruntwork-io/terragrunt/compare/v1.0.4...v1.1.2
**Changelog:**

- https://github.com/gruntwork-io/terragrunt/releases/tag/v1.0.5
- https://github.com/gruntwork-io/terragrunt/releases/tag/v1.0.6
- https://github.com/gruntwork-io/terragrunt/releases/tag/v1.0.7
- https://github.com/gruntwork-io/terragrunt/releases/tag/v1.0.8
- https://github.com/gruntwork-io/terragrunt/releases/tag/v1.1.0
- https://github.com/gruntwork-io/terragrunt/releases/tag/v1.1.1
- https://github.com/gruntwork-io/terragrunt/releases/tag/v1.1.2

**Maintainers:** @06kellyjac @qjoly @kashw2

Chose to bump one version per commit (given how specific version pins are often required for infrastructure-related tools), to allow pinning per nixpkgs SHA (instead of `overrides`).
(As far as I know, these intermediate package versions won't be built/cached; they merely serve as "a convenience".)

All commits are normal `version` + `hash` updates with the exception of `1.0.5 -> 1.0.6`, which fixes the `ldflags` `-X` path: gruntwork-io/terragrunt#6180 moved the version variable to `internal/version`, so `terragrunt --version` would report `latest` (and `versionCheckHook` would fail the check).

Closes #521683 by @r-ryantm - which I guess got "stuck" in `1.0.4 -> 1.0.5` due to `versionCheckHook` in subsequent version bumps.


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
GitHub: https://github.com/NixOS/nixpkgs/pull/544720
base-commit: 6e369fe949505e1dc883cfb94007db49540c4eb2
