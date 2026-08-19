From: "sora-ichigo" <sora-ichigo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hunk: 0.18.0 -> 0.19.0
Date: Wed, 19 Aug 2026 00:35:47 +0000
Message-ID: <554129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554129
X-GitHub-Login: sora-ichigo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/modem-dev/hunk/releases/tag/v0.19.0

The automatic @r-ryantm update to 0.19.0 fails to build because upstream refactored bundled skill path resolution. `src/core/paths.ts` now assembles the relative path from a local `skillRelativePath` variable and a `name` parameter — 0.19.0 bundles a second skill, `hunk-extensions` — instead of the `HUNK_REVIEW_SKILL_RELATIVE_PATH` constant that the `postPatch` replacement matched on, so `--replace-fail` aborts:
```
ERROR: pattern join\("node_modules"\,\ "hunkdiff"\,\ HUNK_REVIEW_SKILL_RELATIVE_PATH\)\, doesn't match anything in file 'src/core/paths.ts'
```
<https://nixpkgs-update-logs.nix-community.org/hunk/2026-08-18.log>

This follows the new code, installs both bundled skills under `share/skills/hunk/`, and extends the install check to cover the added one, keeping the FHS layout introduced in #551371 (discussed in #547426).

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests at `passthru.tests`
  - [ ] Tests in lib/tests or pkgs/test
- [ ] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs
- [x] Follows the automation/AI policy

### Testing notes

- Built on aarch64-darwin (sandboxing is off by default there) and exercised the result: `hunk --version`, `hunk skill path`, `hunk skill path hunk-extensions`, and an interactive review session including loading a third-party extension against the 0.19.0 extension API.
- `nixpkgs-review` was not run: no other package in Nixpkgs depends on `hunk`.

## Disclosure

Per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy), this change was prepared with Claude Code (claude-opus-5), disclosed in the commit's `Assisted-by:` trailer. Opening as a draft: I will review it in full myself before marking it ready for review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554129
base-commit: be2c4b1e649869865a9727d68166fb786503577c
