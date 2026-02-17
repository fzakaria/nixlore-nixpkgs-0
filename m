From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vortex: init at 2.4.0
Date: Tue, 17 Feb 2026 10:24:04 +0000
Message-ID: <491344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Package Vortex 2.4.0 from source with pinned pnpm 11 dependencies and offline OpenAPI generation.
Includes the dependency update helper, runtime wrappers, and packaged NXM desktop handler.
This is a package-only addition.

## Validation

The historical [hosted run 37225610185](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37225610185) built `vortex` and `vortex.tests.packaging` on x86_64-linux at `973969c6a8369ab3c629bf1608f6d711fb903573`. It predates the unsupported-Linux notice follow-up.

At current head `9b8eb7a6e6d4a0739f823e604a69ecdd8a64ac3f`, [run 37753312431](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37753312431) failed after runner shutdown. [Run 37779667101](https://github.com/caniko/nixpkgs-review-gha/actions/runs/37779667101) completed with **No rebuilds** and an empty package result, despite explicitly requesting `vortex` and `vortex.tests.packaging`. Its verified report contains no build, test or cache output, so current-head packaging qualification remains incomplete.

The intended packaging check uses `problems.handlers.vortex.broken = "warn"`. Packaging success would not establish Linux runtime support or settle the maintainer's readiness concerns. GUI and game-mod workflows have not been re-tested in this maintenance pass.

## Notes for reviewers

- Native Linux support is currently unsupported upstream; several core features remain unavailable.
- Support is x86_64-linux because the build and DuckDB artifact are architecture-specific.
- The tagged Flatpak source manifest still populates a Yarn mirror, so this package uses pnpm's lockfile and the generated Git-dependency pins.
- ArcTool and QuickBMS integrations are omitted because their build steps download unversioned Windows executables.

### Resolves

#147228

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy] (historical author assertion; accountable review of the current continuation remains outstanding before merge).

> **AI disclosure:** OpenCode (Sol-6.1) assisted with package maintenance, commit messages, and PR text. The commit retains Matt Sturgeon’s co-author credit and the `Assisted-by` trailer. Earlier PR text also disclosed OpenCode/MiMo assistance.

Current-source metadata audit confirms that original package commit `973969c6a8369ab3c629bf1608f6d711fb903573` already has `Assisted-by: OpenCode (Sol-6.1)` and Matt Sturgeon’s co-author credit. Follow-up `9b8eb7a6e6d4a0739f823e604a69ecdd8a64ac3f` has `Assisted-by: OpenCode (GPT-6.1 Sol)`. These verified trailers do not establish accountable human review or release the maintainer’s Linux-readiness/platform hold.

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

Current qualification/disclosure update assisted by OpenCode (GPT-6.1 Sol).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491344
base-commit: 5dbfa9235cc890d0d1df22c9b50047b3c571021a
