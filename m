From: "PascalOrdano18" <PascalOrdano18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] superset: init at 1.31.0
Date: Tue, 29 Sep 2026 13:37:14 +0000
Message-ID: <568261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568261
X-GitHub-Login: PascalOrdano18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Superset](https://superset.sh) is a desktop app for running multiple coding agents (Claude Code, Codex, OpenCode, etc.) in parallel, each in its own git worktree, with a unified diff/review view.

This packages the official x86_64 Linux AppImage from the [GitHub releases](https://github.com/superset-sh/superset/releases) using `appimageTools.wrapType2`. Upstream is source-available under the Elastic License 2.0 (`lib.licenses.elastic20`, unfree).

Notes:
- The desktop entry's `Exec=AppRun` is rewritten to the wrapped `superset` binary. The `--no-sandbox` flag is kept as shipped by upstream.
- `updateScript` uses `nix-update` with `--version-regex=desktop-v(.*)` because upstream also publishes `cli-v*` tags in the same repo.

I also added myself as a maintainer.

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
- [x] Follows the [automation/AI policy].

AI disclosure: this package, the commits and this PR description were drafted with Claude Code (Claude Opus 5.5). I reviewed all of it, built the package and tested the app on NixOS myself, and I'm responsible for it and will maintain it. The commits carry an `Assisted-by:` trailer.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/568261
base-commit: 0f3e3d903ea6cb54f137532e3be39111bc8dfcc5
