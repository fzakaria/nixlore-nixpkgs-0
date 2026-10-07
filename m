From: "xiongchenyu6" <xiongchenyu6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] rustdesk-api, rustdesk-server-api: init at 2.7, 0.1.2
Date: Wed, 07 Oct 2026 04:44:51 +0000
Message-ID: <571177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571177
X-GitHub-Login: xiongchenyu6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `rustdesk-api`, an MIT-licensed Go API server providing RustDesk user accounts, address books, device administration and OIDC login, together with the compatible `rustdesk-server-api` rendezvous/relay server fork.

- [RustDesk API v2.7](https://github.com/lejianwen/rustdesk-api/releases/tag/v2.7)
- [API administration frontend](https://github.com/lejianwen/rustdesk-api-web/tree/3998c2a9213fcd047252776d0f0db33e6717026c), pinned to the commit dated 2025-08-31
- [Compatible server v0.1.2](https://github.com/lejianwen/rustdesk-server/releases/tag/v0.1.2)

The administration frontend is built from source with fixed npm dependencies. A small locale-normalization patch makes the selected UI language consistent across management pages. The optional upstream prebuilt Flutter web clients are excluded; installed administration assets are built from the MIT-licensed frontend sources. The API's missing upstream go.sum is handled in the fixed-output dependency derivation; normal compilation uses the resulting pinned vendor tree.

The compatible server uses a checked-in Cargo.lock patch because the upstream release lockfile predates its pinned hbb_common submodule. The patch aligns the workspace lockfile and upgrades time to 0.3.36 for compatibility with current Rust.

No company deployment configuration, credentials or private endpoints are included. No NixOS module is added.

## Validation

- Nix syntax parsing, nixfmt checks and whitespace checks pass for the API package.
- Frontend locale patch verified for unset, English, French, Simplified Chinese and unsupported locales (five passing cases).
- Final source-only API package built on x86_64-linux against nixpkgs `c59305bab2065cfecc4944690d9eedbb56f3a9fa`; upstream `go test ./utils` passed (7.397 seconds), CLI `--help` passed, administration index exists, version resource is `2.7`, and no precompiled Flutter `web`/`web2` directory is installed.
- Compatible Rust server built from source on x86_64-linux against the same nixpkgs revision. All upstream tests passed: one database insertion test and two JWT tests. Both hbbs and hbbr report upstream internal version `1.1.14` (the fork release is `0.1.2`).
- Both packages were rebuilt on gz-office with CI-required `__structuredAttrs = true`: Go utility tests passed (7.510 seconds), and the Rust database/JWT tests passed with zero failures. Installed resources, CLI behavior, anonymous and invalid-JWT rejection were verified. These rebuilds did not change the deployed services.
- No aarch64 or Darwin builds, NixOS VM tests, or nixpkgs-review run are claimed.

## Automation disclosure

Package expressions, the locale patch and this description were prepared with OpenAI Codex (GPT-6), with source inspection and automated build/runtime checks. The submitting maintainer reviewed the package definitions and submission description before authorizing this contribution. Commits include the required Assisted-by trailer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests at passthru.tests
  - [ ] Tests in lib/tests or pkgs/test
- [ ] Ran nixpkgs-review
- [ ] Tested basic functionality of all binary files
- [x] Fits CONTRIBUTING.md and relevant package/maintainer guidelines
- [x] Follows the automation/AI policy (responsible human review completed)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571177
base-commit: ee68463d09a40cccfb42f8261ccc78b6911e98fb
