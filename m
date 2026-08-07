From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vitest: init at 4.1.10
Date: Fri, 07 Aug 2026 15:35:24 +0000
Message-ID: <550220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550220
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package: [vitest](https://github.com/vitest-dev/vitest), a Vite-native test framework.

vitest lives in a pnpm monorepo, so rather than building from the GitHub source the package fetches the published npm tarball (which ships the prebuilt `dist/`) and installs its runtime dependencies from a vendored, production-only `package-lock.json` (generated with `npm install --package-lock-only`). Same pattern as other npm CLIs in `pkgs/by-name`.

Note: `vite` is a peer dependency and is intentionally not bundled, matching upstream's npm package.

Homepage: https://github.com/vitest-dev/vitest

## Things done

- Built on platform:
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of the binary in `./result/bin/`: `vitest --version` (4.1.10).
- [x] `pkgs/by-name` structure validated with `nixpkgs-vet` (passes, incl. NPV-166 `__structuredAttrs`).
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Fits CONTRIBUTING.md and pkgs/README.md.
- [x] Follows the automation/AI policy (see disclosure below).

---

**AI/automation disclosure:** This contribution was prepared with the assistance of an LLM-based tool (Claude Code). I authored, reviewed and verified all changes, and I am the responsible person accountable for this PR per the Nixpkgs automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550220
base-commit: 275272bf2b60efb4162f91551017c0eccfd06a5f
