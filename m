From: "mmenanno" <mmenanno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gh-stack: 0.1.1 -> 0.2.1
Date: Wed, 07 Oct 2026 20:23:36 +0000
Message-ID: <571486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571486
X-GitHub-Login: mmenanno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `gh-stack` from 0.1.1 to 0.2.1.

Changelog: https://github.com/github/gh-stack/releases/tag/v0.2.1

0.2.0 adds tests under `internal/tui/modifyview` that check branch names through git, and they fail in the build sandbox ("not in a Git repository"). `preCheck` now runs `git init` so they pass; `gitMinimal` is already in `nativeCheckInputs`.

The `go-modules` derivation inherits the `installAgentSkills` hook but has no `pname`, which fails once `vendorHash` changes (`installSkill: no skillBase given and $pname is unset`). `overrideModAttrs` sets `dontInstallAgentSkills` for it, as suggested in review.

AI disclosure: Claude Code (an LLM tool) helped with this change: it computed the hashes, diagnosed the test failures, and drafted the commit message and this description. I reviewed the diff and the build result before submitting.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Package tests: Go test suite and `versionCheckHook` pass in the build.
- [x] Ran `nixpkgs-review` on this PR (aarch64-darwin: 1 package built, `gh-stack`; run on 0.2.0, the current revision was rebuilt locally).
- [x] Tested basic functionality of all binary files (`doInstallCheck` runs `--version`).
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571486
base-commit: 19c766f93edc5352f6f3587929c1c8051ee97647
