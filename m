From: "Cleboost" <Cleboost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zapfast: init at 0.17.0
Date: Sun, 27 Sep 2026 09:22:56 +0000
Message-ID: <567391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567391
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Add [ZapFast](https://github.com/crmne/zapfast) 0.17.0, a native WhatsApp client (Rust + egui).
- Packaging follows the upstream Arch `PKGBUILD` runtime dependencies and desktop entries.

## Test plan

- [x] Tested with sandboxing enabled (`nix-build -A zapfast`)
- [x] Built on platform(s): `x86_64-linux`
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change
- [ ] Tested compilation of all pkgs that depend on this change using `nixpkgs-review`

Notes:
- `cargoBuildFlags` includes `--ignore-rust-version` because upstream requires rustc 1.98 while nixpkgs currently ships 1.97.1.
- `doCheck = false` because layout unit tests fail in the build sandbox (font metrics); the binary builds and runs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567391
base-commit: d3ca72e6864f0855bec5a420151969fb432899ee
