From: "paveg" <paveg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] textlint-rule-preset-ai-writing: init at 1.6.3
Date: Wed, 29 Apr 2026 04:58:53 +0000
Message-ID: <514644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514644
X-GitHub-Login: paveg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds [`@textlint-ja/textlint-rule-preset-ai-writing`](https://github.com/textlint-ja/textlint-rule-preset-ai-writing), a textlint preset that detects AI-style writing patterns in Japanese text and encourages more natural expression. Useful with `textlint.withPackages` for linting docs, blog posts, and PR descriptions.

The preset is also added to `textlint`'s `passthru.tests` aggregator, alongside the existing `textlint-rule-preset-ja-*` presets.

## Notes on packaging quirks

A few non-obvious choices were necessary to get this building cleanly under `buildNpmPackage`:

- **`postFetch` runs `npm-lockfile-fix`**: upstream's `package-lock.json` ships 361 entries without `resolved` URLs (a mix of dev and a handful of runtime deps), which the offline npm cache rejects. The fix re-resolves URLs from the registry while network is still available inside the source FOD.
- **`npmFlags = [ "--ignore-scripts" ]`**: upstream's `prepare` script invokes `git config --local core.hooksPath .githooks`, which fails in the build sandbox.
- **Custom `installPhase` with unscoped output path**: the npm name is scoped (`@textlint-ja/textlint-rule-preset-ai-writing`), but `textlint`'s preset resolver in nixpkgs's `testPackages` helper looks up the unscoped name. Installing under `lib/node_modules/textlint-rule-preset-ai-writing/` is what the existing yarn-based sibling (`textlint-rule-preset-ja-technical-writing`) also does.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] For new packages: please check [Contributing/Quality_Guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#quality-guidelines)
- [x] Tested via `passthru.tests` — `nix-build -A textlint.tests.textlint-rule-preset-ai-writing-test` passes (the rule fires on a sample sentence containing "革命的な")
- [ ] Tested execution of all binary files added by this package — N/A (this is a textlint rule package, not a binary)
- [x] Format checks: `nixfmt --check` and `nixpkgs-lint` clean

## Add a 👍 [reaction](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#reactions) to [pull requests you find important](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#reactions).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/514644
base-commit: 3e4efae07654afe5bc57b011111cd9eb7fd2a156
