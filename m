From: "vomba" <vomba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] kubernetes-helmPlugins: add helm-secrets-getter and post-renderer
Date: Sat, 08 Aug 2026 09:19:20 +0000
Message-ID: <550436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550436
X-GitHub-Login: vomba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Helm 4 getter and post-renderer plugins for helm-secrets, and update all three plugins to 4.7.9.

Helm 4 requires separate plugins for CLI, getter (`secrets://`), and post-renderer (`--evaluate-templates`) capabilities. #542211 restored the CLI only; this PR packages the remaining two plugins.

- https://github.com/jkroepke/helm-secrets/releases/tag/v4.7.9
- https://github.com/jkroepke/helm-secrets/wiki/Installation#helm-4

The published commit history is preserved; the refresh was also tested against current `master`. Version 4.7.8 fixes detection of Helm versions without a `v` prefix; 4.7.9 fixes reuse of imported GPG keys in nested getters.

Related: #536239
Overlaps: #531207 (version-only update to 4.7.8). That PR does not package the getter or post-renderer. If this PR lands first, its version bump supersedes #531207; if the bot update lands first, this PR can be rebased to preserve the additional plugins.

## Verification of the 4.7.9 refresh

On x86_64-linux with Helm 4.2.3 on the exact published branch, and Helm 4.3.0 when applied to current `master`:

- Built `kubernetes-helmPlugins.helm-secrets`, `helm-secrets-getter`, and `helm-secrets-post-renderer`.
- Built and passed `kubernetes-helmPlugins.helm-secrets-post-renderer.passthru.tests.evaluate-templates`.
- Live CLI smoke checks passed: `helm secrets --version` reports 4.7.9; all three plugins load; `helm template -f secrets://...` decrypts age-encrypted SOPS values; `secrets+age-import://...` works; `helm secrets template` decrypts encrypted values; `helm secrets --evaluate-templates template` resolves the fixture's vals expression to `hunter2`.
- Smoke checks used an isolated temporary HOME, a throwaway age key, and synthetic values, without cluster access or user credentials.
- `nixfmt --check` passed for all four changed Nix files.
- `nix-build doc --no-out-link` passed with the release note.
- All three plugins and the existing post-renderer test evaluated successfully for aarch64-linux and aarch64-darwin; these were evaluation checks, not builds.

The refresh has not been built on Darwin. Earlier evidence for 4.7.7 is not claimed as a 4.7.9 build.

## Automation disclosure

This refresh, verification orchestration, and PR summary were assisted by omp using OpenAI GPT-6.1-sol (`openai-codex/gpt-6.1-sol`). Verification used Nix builds, the existing package test, nixfmt, and a temporary Python subprocess smoke harness invoking Helm, SOPS, and age. New commits include `Assisted-by:` trailers. This PR is kept as a draft pending human review of the refreshed contribution under the Nixpkgs automation/AI policy.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests.
  - [x] Package tests at `passthru.tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and core functionality.
- [ ] Ran `nixpkgs-review` on this refresh.
- [x] Tested basic CLI functionality.
- [x] Added a Nixpkgs release note explaining the additional Helm 4 plugins.
- [x] Human review of the refreshed contribution and automation disclosure before marking ready for merge.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550436
base-commit: fd9d47a04c10e84befb7fb5d9cf9808ca3c7ef9d
