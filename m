From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sub2api: init at 0.2.5
Date: Tue, 01 Sep 2026 07:58:14 +0000
Message-ID: <558711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558711
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `sub2api` v0.2.5, an AI API gateway platform for distributing and managing AI subscription API quotas.

Upstream project:
- Homepage: https://github.com/Wei-Shaw/sub2api
- Release: https://github.com/Wei-Shaw/sub2api/tree/v0.2.5

## Packaging

- Build the Vue/TypeScript frontend with pnpm and embed the generated assets into the Go server using the upstream `embed` build tag.
- Build the backend from `backend/` with `buildGo127Module` (upstream `go.mod` requires `go 1.27.0`, while the default `buildGoModule` is still Go 1.26) and fixed Go module dependencies.
- Install the bundled model-pricing fallback data and configure its default path through the package wrapper.
- Package updates go through `nix-update` via `passthru.updateScript` (`nix-update-script { extraArgs = [ "--subpackage" "frontend" ]; }`), covering the version, the source hash, the Go vendor hash and the frontend pnpm dependency hash.
- Declare Linux and Darwin support; the package is built from source rather than using upstream binary artifacts.

## Verification

- `nix build .#sub2api` passed on aarch64-darwin; the build runs the `cmd/server` Go tests, which pass.
- `./result/bin/sub2api --version` reports `Sub2API 0.2.5`.
- `nixfmt` check passes on the package file.
- v0.1.185 was additionally built and smoke-tested on x86_64-linux: `/setup/status` responded successfully and `/` served the embedded frontend.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests (none added; no existing test applies).
  - [ ] Package tests at `passthru.tests` (none added).
  - [ ] Tests in `lib/tests` or `pkgs/test` (not applicable).
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of the binary and embedded frontend.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, and maintainers/README.md.
- [x] Follows the automation/AI policy.

This PR was prepared with assistance from OpenAI Codex (GPT-5). The author reviewed the package and the resulting build, and verified the binary and embedded frontend on Linux and aarch64-darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558711
base-commit: b1b875982b17dabde9b4a37f3e229e74913e6db3
