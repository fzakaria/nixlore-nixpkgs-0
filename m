From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.markitdown: 0.1.4 -> 0.1.6, fix passthru.updateScript
Date: Fri, 29 May 2026 17:42:07 +0000
Message-ID: <525661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525661
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/microsoft/markitdown/releases/tag/v0.1.6

Dependency changes from 0.1.4:
- Removed: `ffmpeg-headless`, `numpy`, `openai`, `pathvalidate`, `puremagic`
- Added core dep: `charset-normalizer`
- Added optional deps: `pdfplumber`, `azure-ai-documentintelligence`, `azure-identity`
- `azure-ai-contentunderstanding` is new upstream but not yet packaged in nixpkgs; omitted
- Added `mammoth` and `youtube-transcript-api` to `pythonRelaxDeps` (`~=1.11.0` and `~=1.0.0` constraints are tighter than nixpkgs carries)

`tests/test_cu_converter.py` (new in 0.1.6) adds two tests that need the unpackaged optional `azure-ai-contentunderstanding` SDK. Without it, `_cu_converter.py` falls back to stub classes and these tests fail with `TypeError: UserAgentPolicy() takes no arguments`, so `test_nonexistent_analyzer_raises_value_error` and `test_cu_registered_before_docintel` are added to `disabledTests`. Runtime is unaffected: the converter still raises `MissingDependencyException` when the extra is absent.

`fix passthru.updateScript`: `gitUpdater {}` never matched a version because upstream tags are `v`-prefixed (`v0.1.6`) and `generic-updater` drops tags that do not start with a digit, so the script always emitted `[]`. Added `rev-prefix = "v"` plus `ignoredVersions = "(a|b|rc)[0-9]+$"` to skip the PEP 440 pre-release tags (`v0.1.5b1`, `v0.1.0a1`, ...) that the odd-minor/patchlevel heuristics miss. Verified with `nix-shell maintainers/scripts/update.nix --argstr package python3Packages.markitdown --argstr skip-prompt true` (selects 0.1.6, skips pre-releases, resolves the correct hash).

Supersedes #523451 (0.1.5).

> **AI disclosure:** This update was prepared with Claude Code (LLM-based tool). Dependency changes were verified against the upstream `pyproject.toml` for v0.1.6, version constraints were cross-checked against nixpkgs package versions, the package was built (`nix-build -A python3Packages.markitdown`: 159 passed, 2 skipped), the updater was verified end-to-end via `nix-shell maintainers/scripts/update.nix`, and the expression was reviewed before submission.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/525661
base-commit: 2f02b66aeb48d25dc992bf5e2a5f5a6089fb8cdb
