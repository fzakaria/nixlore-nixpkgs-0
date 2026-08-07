From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spectral: init at 6.16.3
Date: Fri, 07 Aug 2026 15:35:22 +0000
Message-ID: <550219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550219
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package: the [Stoplight Spectral](https://github.com/stoplightio/spectral) CLI (`@stoplight/spectral-cli`), a JSON/YAML linter with first-class OpenAPI/AsyncAPI support.

Spectral lives in a pnpm monorepo without a committed lockfile, so building the CLI from the GitHub source is impractical. Instead the package fetches the published npm tarball (which ships the prebuilt `dist/`) and installs only its runtime dependencies from a vendored, production-only `package-lock.json`. This mirrors the approach already used by other npm CLIs in `pkgs/by-name` (e.g. `eslint`).

Homepage: https://github.com/stoplightio/spectral

## Things done

- Built on platform:
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of the binary in `./result/bin/`: `spectral --version` (6.16.3), plus `lint` (recommended ruleset loads and reports), `bundle`, and `stats` on a sample OpenAPI document.
- [x] `pkgs/by-name` structure validated with `nixpkgs-vet` (passes, incl. NPV-166 `__structuredAttrs`).
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Fits CONTRIBUTING.md and pkgs/README.md.
- [x] Follows the automation/AI policy (see disclosure below).

---

**AI/automation disclosure:** This contribution was prepared with the assistance of an LLM-based tool (Claude Code). I authored, reviewed and verified all changes, and I am the responsible person accountable for this PR per the Nixpkgs automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550219
base-commit: 275272bf2b60efb4162f91551017c0eccfd06a5f
