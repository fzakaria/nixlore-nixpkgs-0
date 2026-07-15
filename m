From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] beeper: 4.2.892 -> 4.2.985; support aarch64
Date: Wed, 15 Jul 2026 19:33:09 +0000
Message-ID: <542335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542335
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Bump Beeper to 4.2.985 and add **aarch64-linux** via the official arm64 AppImage, keeping the existing AppImage extract/wrap + auto-update disable path used on x86_64-linux
- Add **aarch64-darwin** Beeper Desktop from the arm64 mac zip (`unzip` + `Beeper Desktop.app` wrapper)
- Restore AppImage type-2 magic bytes for 4.2.985+ (upstream dropped them; required by `appimageTools.extract`)
- Add `aspauldingcode` as a package maintainer; update script covers all `passthru.sources`

## Test plan
- [x] `nix-build -A beeper` on aarch64-darwin (zip) — launches Beeper Desktop
- [x] `nix-build -A beeper --argstr system aarch64-linux` via linux builder — AppImage extract/wrap succeeds; headless launch reaches Electron (fails only on missing `$DISPLAY`)
- [x] Evaluates for `x86_64-linux` / `aarch64-linux` / `aarch64-darwin`
- [x] Confirmed x86_64 and aarch64 AppImages take the same postExtract patches (`linuxConfig`, `auto_update_disabled`, `executeDownload`)
- [ ] OfBorg / CI builds for `x86_64-linux` and `aarch64-linux`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542335
base-commit: 766b544da36fce2c62c1f3fc743807107419708a
