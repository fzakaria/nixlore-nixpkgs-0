From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] codex-acp: 0.12.0 -> 0.13.0
Date: Tue, 05 May 2026 08:29:16 +0000
Message-ID: <516781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516781
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates `codex-acp` to 0.13.0.

Why there was no auto-update PR: the May 3 nixpkgs-update run was still based on the old `update.py` path from before #510691 merged, and that script only parsed the former `zed-industries/codex?branch=acp#...` Cargo.lock source format. It failed once upstream switched to the OpenAI Codex `?tag=rust-v...#...` form. The current `update.sh` already handles the new source format; this PR tightens it to keep the Codex pin comment synchronized too.

Packaging notes:
- `codex-acp` 0.13.0 pins `openai/codex` `rust-v0.128.0` at `e4310be51f617f5e60382038fa9cbf53a2429ca4`.
- OpenAI Codex no longer ships `codex-rs/node-version.txt` at this revision, so the restoration in `postPatch` is now conditional. Without this, the 0.13.0 build fails before compilation.

Release notes: https://github.com/zed-industries/codex-acp/releases/tag/v0.13.0

Checks run:
- `nix fmt pkgs/by-name/co/codex-acp/package.nix pkgs/by-name/co/codex-acp/librusty_v8.nix`
- `bash -n pkgs/by-name/co/codex-acp/update.sh`
- `nix eval --impure --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.codex-acp.updateScript'`
- `CODEX_ACP_LATEST_VERSION_OVERRIDE=0.13.0 ./pkgs/by-name/co/codex-acp/update.sh`
- `nix-shell maintainers/scripts/update.nix --argstr package codex-acp --argstr skip-prompt true`
- `git diff --check`
- `nix-build -A codex-acp`
- `./result/bin/codex-acp --help`

nixpkgs-review-gha is running for the signed head: https://github.com/caniko/nixpkgs-review-gha/actions/runs/25366234899

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516781
base-commit: ed2a1cf5c3831a830d0bfd4fe237d668648e0c1f
