From: "Ch4s3r" <Ch4s3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] headroom-ai, ast-grep-cli: init
Date: Tue, 09 Jun 2026 14:27:14 +0000
Message-ID: <529964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529964
X-GitHub-Login: Ch4s3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context compression layer for LLM applications — reduces token counts 60–95%.
https://github.com/chopratejas/headroom

Also adds `ast-grep-cli` (Python binary wheel wrapping the ast-grep Rust CLI, same source as existing `ast-grep` package) as a required dependency.

## Things done

- Built on platform:
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files (`headroom --version`)
- [ ] Runs `nixpkgs-review` on this PR.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

**Notes:**
- Patches `crates/headroom-core/Cargo.toml` to use `ort-load-dynamic` instead of `ort-download-binaries-rustls-tls` (download-at-build-time is incompatible with the nix sandbox).
- Tests disabled: all tests require `fastapi` and other optional proxy dependencies.
- `pythonRelaxDeps = [ "litellm" ]` because nixpkgs ships litellm 1.86.0, headroom requires `>=1.86.2`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529964
base-commit: 034168e8ff7e07f82f31d273eb48ad8f64c447e9
