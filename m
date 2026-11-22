From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] froide: fix build of pinned django-oauth-toolkit
Date: Sun, 22 Nov 2026 18:25:16 +0000
Message-ID: <591806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591806
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

froide and froide-govplan currently fail to build.

Since 236411a29f1d, froide pins `django-oauth-toolkit` to 3.3.0. In 3a88689e7891 the base package was updated to 3.4.1. Its `preCheck` uses `--replace-fail` to replace a line in `pyproject.toml` that does not exist yet in 3.3.0. The override inherits this `preCheck`, so the build of the pinned package fails, and froide fails along with it.

With this PR, `preCheck` in the override only sets `DJANGO_SETTINGS_MODULE`.

Tested on x86_64-linux: froide and froide-govplan build, and the tests of django-oauth-toolkit 3.3.0 pass.

I noticed this during the nixpkgs-review of #591157 (c-blosc2). On Hydra, froide fails for the same reason, because the dependency does not build.

Related to ZHF: #584347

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

AI disclosure: AI assistance was used in investigating and creating this fix. The bug analysis, the changes and the test results were reviewed.

This description was written by me in German and machine-translated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591806
base-commit: fa2424f949f037a9357e63087028397a83873b3b
