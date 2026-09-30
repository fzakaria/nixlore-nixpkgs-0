From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gh-actions-lock: init at 0.2.0
Date: Wed, 30 Sep 2026 12:19:07 +0000
Message-ID: <568617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568617
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds https://github.com/github/gh-actions-lock.
This is a `gh` CLI extension to lock dependencies in GitHub Actions.
It may be a newer and more stable approach than pinning only the actions used directly in workflows.

I confirmed that both this package and upstream release [asset](https://github.com/github/gh-actions-lock/releases/download/v0.1.6/linux-amd64) outputs same results.
```console
> git checkout a8560c4b7d4975a12fd24b51748c2e639d536356
> gh actions-lock --no-fix --json | sha256sum
6a6f0542e0f0aabba50a12f8c246da0b0253f274e13d21c27639ad70b6dc8681  -
> /tmp/cdtemp.drapery-country.0Ig/linux-amd64 --no-fix --json | sha256sum
6a6f0542e0f0aabba50a12f8c246da0b0253f274e13d21c27639ad70b6dc8681  -
```
~Since the output JSON uses the CLI version, I want to keep versionCheckHook or a similar package test especially for this package. However, this is difficult right now.
I have opened a request at https://github.com/github/gh-actions-lock/pull/135.~

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/568617
base-commit: 14d9cf4ddb2f6be278348451456139da2a5193ca
