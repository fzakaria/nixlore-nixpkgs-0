From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] redocly: 2.17.0 -> 2.46.0
Date: Fri, 07 Aug 2026 15:35:27 +0000
Message-ID: <550221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550221
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `redocly` from 2.17.0 to 2.46.0.

Changelog: https://redocly.com/docs/cli/changelog/

Upstream restructured the monorepo between these versions, so the build required a few adjustments:

- Dropped `postBuild` (the `copy-assets` npm script no longer exists). The `prepare` script now bundles the whole CLI into `packages/cli/lib` with esbuild, inlining `@redocly/openapi-core` and `@redocly/respect-core`.
- Rewrote `postInstall`: `packages/cli/lib` is git-ignored and therefore dropped by `npm pack`, so it is copied back into the installed package. The old per-package `node_modules` copying is no longer needed since everything is bundled.
- The CLI is now ESM, so the `redocly` wrapper uses a dynamic `import(...)` instead of `require(...)`.

## Things done

- Built on platform:
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Package tests at `passthru.tests` (`redocly.tests.version` builds and reports 2.46.0).
  - [x] Tested basic functionality of the binary in `./result/bin/`: `lint`, `bundle`, `stats`, `split`, `join` and `build-docs` all work on a sample OpenAPI document (build-docs produces a 39 KiB HTML with the embedded redoc runtime).
- [x] `pkgs/by-name` structure validated with `nixpkgs-vet`.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Fits CONTRIBUTING.md and pkgs/README.md.
- [x] Follows the automation/AI policy (see disclosure below).

---

**AI/automation disclosure:** This contribution was prepared with the assistance of an LLM-based tool (Claude Code). I authored, reviewed and verified all changes, and I am the responsible person accountable for this PR per the Nixpkgs automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550221
base-commit: 275272bf2b60efb4162f91551017c0eccfd06a5f
