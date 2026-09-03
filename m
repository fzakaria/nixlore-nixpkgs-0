From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gobject-introspection: don't abort builds when g-ir-scanner is absent
Date: Thu, 03 Sep 2026 19:02:37 +0000
Message-ID: <559620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559620
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This draft applies the fix from #557920 for independent validation.

## Description of changes

The cross wrapper adds `override-pkg-config-gir-variables` to `preConfigureHooks`.
The hook runs in packages that receive `gobject-introspection` through propagated inputs.
In that case, `g-ir-scanner`, `g-ir-compiler`, and `g-ir-generate` can be absent from `PATH`.

Bash exits when `type -p` fails inside the assignment.
The build log then stops at `configurePhase` without a diagnostic.
Guard each lookup with `|| true` so the hook exports an empty value when the tool is absent.
This behavior matches the earlier pkg-config result.

## Verification

- Reproduced on current `master` with:
  `nix build --no-link .#legacyPackages.x86_64-linux.pkgsCross.aarch64-multiplatform.buildPackages.python314Packages.dbus-python`
- Confirmed that the unpatched build fails at `configurePhase`.
- Applied commit 44881c9e0f43443ce5d531abd2cb62b4e6274b69.
- Confirmed that the same Python 3.14 cross-context build passes.
- Ran `nixfmt-tree` on `pkgs/development/libraries/gobject-introspection/wrapper.nix`.
- Confirmed that `git diff --check` passes.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests at `passthru.tests`
  - [ ] Tests in `lib/tests` or `pkgs/test`
- [ ] Ran `nixpkgs-review` on this draft.
- [ ] Tested basic functionality of all binary files.
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, and related guidelines.
- [x] Follows the automation and AI policy.

## Automation disclosure

OpenAI Codex with GPT-5.6-sol assisted with failure analysis, local validation, branch creation, and this pull-request text.
A human must review this draft before it becomes ready for merge.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/559620
base-commit: 64d7e6553fcf0ce8397af897b26207017c473d99
