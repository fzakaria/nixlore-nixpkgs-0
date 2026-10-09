From: "SanderMuller" <SanderMuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpstan: build and load the Turbo extension
Date: Fri, 09 Oct 2026 17:57:59 +0000
Message-ID: <572205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572205
X-GitHub-Login: SanderMuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHPStan Turbo is PHPStan's native extension. PHPStan uses it when it is loaded and its version matches the phar exactly. The package ran the phar with plain `php`, so PHPStan always ran without Turbo.

I timed cold level 9 runs on wordpress-develop (`src` and `tests`) on a 2-core `x86_64-linux` GitHub runner. With this change, PHPStan 2.2.16 takes 239 s instead of 362 s. After the next bump to 2.3.1, it takes 153 s instead of 326 s. These are medians of 3 interleaved runs, and the runs of each version were within 4 s of each other.

This builds the extension from source with `php.buildPecl` and loads it through `php.withExtensions` in the wrapper. [phpstan/turbo-ext](https://github.com/phpstan/turbo-ext) is the MIT-licensed source split. It has a tag for every PHPStan release. Each tag's `VERSION.txt` holds the version that release expects, so the extension builds from the same tag as the phar. With PHP older than 8.3, which Turbo does not support, the wrapper uses plain `php` as before. The extension is in `passthru.turbo`, and the update script passes `--subpackage=turbo`, so `nix-update` updates both hashes.

Smoke test:

```
nix-build -A phpstan
./result/bin/phpstan diagnose | grep -i turbo
```

I tested the change with a script that builds the changed and the unchanged package against nixpkgs-unstable. It ran on `x86_64-linux` and `aarch64-linux` in the `nixos/nix` image, on `x86_64-linux` with `sandbox = true`, and on `aarch64-darwin`. On each one:

- `phpstan diagnose` reports `Turbo extension: enabled (version 0867753)` for the changed package, and `not loaded` for the unchanged one.
- `phpstan diagnose` reports `Mechanism: fork (pcntl_fork)`, and an analysis of 61 files reports the return type error in each of them. In the two `nixos/nix` runs, `-vvv` shows 2 forked workers.
- The analysis output of a sample file is the same with and without Turbo.

I also ran `nix-update phpstan --version 2.3.1 --subpackage turbo` in a nixpkgs checkout. It updated both hashes, and the bumped package built with Turbo enabled (version `28c29b8`).

I wrote this change with Claude Code (Claude Opus 5.5) and reviewed it myself. The commit carries an `Assisted-by:` trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572205
base-commit: f98104fabba000f1deb26c5a4c4fe0cfc65b349c
