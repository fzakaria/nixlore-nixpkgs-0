From: "pyle" <pyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plugp100: 5.1.5 -> 6.0.0.dev2
Date: Sat, 25 Jul 2026 11:24:36 +0000
Message-ID: <545576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545576
X-GitHub-Login: pyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `python3Packages.plugp100` to 6.0.0.dev2 (GitHub tag `6.0.0-dev.2`).

### Motivation & Downstream Context
- Required by the [home-assistant-tapo-p100](https://github.com/petretiandrea/home-assistant-tapo-p100) Home Assistant custom integration (v3.5.0), which explicitly pins `plugp100==6.0.0.dev2` in `manifest.json`.
- PyPI carries `6.0.0.dev2`. We accept packaging this dev pre-release in Nixpkgs as `plugp100` has no other downstream dependents in Nixpkgs, avoiding breaking changes across the package set while enabling Tapo HA integration.

### Derivation Modernization
- Migrate derivation from legacy `format = "setuptools";` to `pyproject = true;` with `build-system = [ setuptools ];`, aligning with Nixpkgs hygiene tracking issue NixOS/nixpkgs#515974.
- Convert source hash to SRI `hash`.
- Preserve `finalAttrs.version` recursion in `tag` via `lib.replaceStrings`.
- Fix trailing space typo in `disabledTestPaths` (`"tests/unit/test_hub.py"`).

### Disclosure
Assisted-by: Pi (antigravity/gemini-3.6-flash)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545576
base-commit: 6be3fb70d1eb1985038164aa058b44c6d8db3cdf
