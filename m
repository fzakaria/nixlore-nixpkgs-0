From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Sat, 28 Mar 2026 09:50:30 +0000
Message-ID: <504327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504327
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

The Python implementation of `yb` has been replaced by a complete Rust rewrite (v0.4.2). This updates `pkgs/by-name/yb/yb/package.nix` accordingly.

- Switch from `buildPythonApplication` to `rustPlatform.buildRustPackage`
- Cargo workspace lives in `rust/` subdirectory (`cargoRoot = "rust"`)
- System dependency is now `pcsclite` only (replaces opensc, openssl, yubico-piv-tool, yubikey-manager)
- Shell completions installed for bash, zsh, and fish via `installShellFiles`
- Man pages generated and installed via `yb-gen-man` helper binary
- `passthru.tests.integration`: NixOS VM test using `vsmartcard-vpcd` and `piv-authenticator` to exercise the full PIV stack without physical hardware
- `nix-update-script` added for automated version updates

## Test plan

- [x] Built on `x86_64-linux`: `nix-build -A yb` → `/nix/store/…-yb-0.4.2`
- [x] Tested binary execution: `./result/bin/yb --help`
- [x] Shell completions present: `ls result/share/bash-completion/completions/`
- [x] Man pages present: `ls result/share/man/man1/`
- [x] NixOS VM integration test passes: `nix-build -A yb.passthru.tests.integration`
  - `hardware_piv_tests`: virtual PIV card tests via vsmartcard-vpcd
  - `yb_cli_tests`: 36/36 CLI subprocess tests pass
- [x] Sandboxed build (`sandbox = true`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504327
base-commit: cbabea53588f817d2c7f6b8e10ba9e42024540d9
