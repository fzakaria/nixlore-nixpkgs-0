From: "lucaszhuang1210" <lucaszhuang1210@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zeroclaw: include zerocode terminal interface
Date: Wed, 16 Sep 2026 08:50:23 +0000
Message-ID: <563820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563820
X-GitHub-Login: lucaszhuang1210
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `zeroclaw` package currently builds the root Cargo package but omits the separate `zerocode` workspace member, so users do not get the upstream terminal interface.

Build and test both workspace members and install their executables together. Keeping `zerocode` beside `zeroclaw` also preserves the TUI's sibling-executable lookup when it starts an ephemeral daemon. Add `which` for the TUI's clipboard-tool discovery, including its unit test. The existing daemon features, web dashboard build, and default version check for `zeroclaw` are preserved.

Upstream references for the packaged version:

- [zerocode workspace package](https://github.com/zeroclaw-labs/zeroclaw/blob/v0.8.3/apps/zerocode/Cargo.toml)
- [Sibling daemon lookup](https://github.com/zeroclaw-labs/zeroclaw/blob/v0.8.3/apps/zerocode/src/main.rs#L407-L417)
- [Clipboard tool discovery](https://github.com/zeroclaw-labs/zeroclaw/blob/v0.8.3/apps/zerocode/src/clipboard.rs#L117-L127)

## Validation

- `nix-build -A zeroclaw --no-out-link`: passed on x86_64-linux with the Nix daemon configured with `sandbox = true` and `sandbox-fallback = false`. All selected Cargo test suites passed (1,612 tests passed, including 510 zerocode tests); existing skips and ignored tests are unchanged.
- The installation-time `versionCheckHook` check passed for `zeroclaw`, using the default target from `meta.mainProgram`. The built `zerocode` executable was checked separately with `--version` and reported `0.8.3`.
- `nixfmt --check pkgs/by-name/ze/zeroclaw/package.nix` and `git diff --check`: passed.
- `zeroclaw --help` and `zerocode --help`: passed on revision `5ba3eedce` using `makeBinaryWrapper`; not rerun after the subsequent version-check-only changes.
- A local Python PTY smoke check used a fresh temporary config with no agents or provider credentials and a loopback gateway on an automatically assigned port. It observed zerocode starting the sibling zeroclaw executable, connecting over the private daemon socket, and rendering the Config UI. The ephemeral daemon exited after the TUI disconnected. This test passed on revision `5ba3eedce` using `makeBinaryWrapper`; it was not rerun after the subsequent version-check-only changes.

Other architectures, the ACP bridge protocol, and `nixpkgs-review` were not tested.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in `lib/tests` or `pkgs/test` for functions and core functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

AI assistance disclosure: OpenAI Codex (GPT-6) assisted with the patch, investigation, validation script, and this PR description. The submitting contributor reviewed and approved the final patch, validation, and description before submission.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563820
base-commit: af6d987d93434a4db3c1157de372ec74cd2839be
