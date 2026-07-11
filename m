From: "vomba" <vomba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] code-cursor: 3.9.16 -> 3.11.13
Date: Sat, 11 Jul 2026 13:29:48 +0000
Message-ID: <540750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540750
X-GitHub-Login: vomba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Update code-cursor from 3.9.16 to 3.11.13

https://cursor.com/changelog

Cap build-time `vscodeVersion` for ripgrep path selection so the notarized macOS app bundle is not modified during the build.

## Things done

- Built on platform:
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests
  - [ ] Package tests at `passthru.tests`
- [x] Ran `nixpkgs-review` on this PR
- [x] Tested basic functionality of all binary files (verified app bundle version and notarized signature via `spctl`)
- [x] Fits CONTRIBUTING.md, pkgs/README.md
- [x] Follows the automation/AI policy

## Test plan
- [x] `nix build .#code-cursor --impure` on aarch64-darwin
- [x] `spctl -a -vv ./result/Applications/Cursor.app` reports accepted / Notarized Developer ID
- [x] `nixpkgs-review rev HEAD` — 1 package built (code-cursor)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540750
base-commit: 9bcbb522223fbaf3c3d6e246017bd4a41d84468b
