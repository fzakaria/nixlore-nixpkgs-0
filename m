From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] redocly: add updateScript, add tembleking to maintainers
Date: Mon, 12 Oct 2026 11:39:27 +0000
Message-ID: <573161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573161
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a `passthru.updateScript` so `r-ryantm` can pick up new releases again, and adds myself as a maintainer.

As noted by @jspdown in #550221, the package has no update script, so the bot relies on Repology to find new versions. On Repology, the package is split between `redocly` (nixpkgs, AUR — both outdated) and `redocly-cli` (Homebrew, up to date), so nixpkgs never showed as outdated and the package got stuck on 2.17.0.

The update script needs two extra flags:

- `--version-regex "@redocly/cli@(.*)"`: upstream is a monorepo that also tags `@redocly/openapi-core`, `@redocly/respect-core`, etc.
- `--use-github-releases`: the default Atom feed only returns the 10 most recent releases, which are often all from other monorepo packages, causing `No version matched the regex`.

Tested with `nix-shell maintainers/scripts/update.nix --argstr package redocly`: it correctly detects 2.62.1 and updates `version`, `hash` and `npmDepsHash`. Note that the current build recipe won't build newer versions due to upstream restructuring; that is handled in #550221, which should be merged first.

Also adding myself to `maintainers`, as offered by @szlend in #550221.

Related: #550221

Drafted with the help of an LLM-based coding assistant; changes reviewed and verified manually.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573161
base-commit: c42f3bd16ded1480ac70a626acfaa84ddcb9e945
