From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scaleway-cli: 2.42.0 -> 2.46.0
Date: Sun, 23 Nov 2025 16:31:05 +0000
Message-ID: <464313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464313
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Update to latest version
* Install shell completions
* Add missing leading `v` to version string
* Update build config to match closer to [upstream](https://github.com/scaleway/scaleway-cli/blob/cd6f77fb085f4ffb92f1e7ddc0e76c8030ba15cf/.goreleaser.yml#L9-L30)
  * Disable CGo
  * Only build `scw` command (other commands are dev/test commands, not intended to the end-users)
* Remove usage of `rec`
* Reduce usage of `with`
* Set `meta.mainProgram`
* Add `versionCheckProgramArg`
* Remove outdated `substitueInPlace` to skip tests, these tests have been disabled upstream ([scaleway/scaleway-cli#3692](https://redirect.github.com/scaleway/scaleway-cli/pull/3692)). If ever they come back, they should be skipped by passing the [`-skip` flag](https://pkg.go.dev/cmd/go/internal/test#HelpTestflag) via the [`checkFlagArray`](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-checkFlags) attribute imo

Closes #445594

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/464313
base-commit: 9bcd78c74fe5652ed0cdfedc3c2e4b5cc60957b0
