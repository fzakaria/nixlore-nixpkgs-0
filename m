From: "lair001" <lair001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] release-starport-9: init at 0.1.0
Date: Wed, 09 Dec 2026 00:56:09 +0000
Message-ID: <599654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599654
X-GitHub-Login: lair001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces #599602, which GitHub closed after I accidentally force-pushed a parentless commit to its branch. The package is unchanged apart from dropping the redundant `__structuredAttrs = true;`, which `buildPythonApplication` already sets and which failed Eval as a warning. The derivation hash is unchanged, so the `nixpkgs-review` result posted on #599602 still applies.

Adds [Release Starport 9](https://github.com/Knowledge-Forge-AI/release-starport-9) 0.1.0 as `release-starport-9` (command `rs9`), a pure-Python CLI with no runtime dependencies. It validates `.rs9/` release configuration offline, produces offline publication-intent documents, renders Homebrew formulas, and plans publisher-root instances. Its opt-in `rs9 instance github` commands drive the GitHub CLI, so the wrapper appends nixpkgs' `gh` to `PATH`; a `gh` already on your `PATH` takes precedence.

- Built from the `v0.1.0` tag with `buildPythonApplication`. Upstream's in-tree build backend (`packaging/rs9_build.py`) installs only the curated CLI modules and delegates to `flit_core`.
- `postPatch` relaxes upstream's exact `flit_core==4.2.0` build pin to nixpkgs' `flit-core`.
- `passthru.tests.smoke` runs `--version`, `doctor`, `project validate` on a fixture built from the packaged templates and on upstream's example with destination routing, rejection of an incomplete project, `project intent`, and rejection of malformed Homebrew payload facts with no output written. The GitHub commands need network access and credentials, so they aren't exercised.
- Also adds `lair001` to `maintainers/maintainer-list.nix`. #564975 contains the identical commit, so whichever PR merges second simply drops it.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

Both Linux systems were built natively on GitHub-hosted runners with `sandbox = true` ([run 48175816787](https://github.com/Knowledge-Forge-AI/theme-forge-packages/actions/runs/48175816787)). aarch64-darwin was built locally.

## Automation disclosure

This PR was prepared with LLM assistance, recorded in each commit's `Assisted-by:` trailers. I reviewed the changes and the build/test results and take responsibility for the contribution.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/599654
base-commit: 37714ed8248ae6600b7db795147070732def8478
