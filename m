From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] klayout: 0.30.12 -> 0.30.13
Date: Thu, 05 Nov 2026 20:08:21 +0000
Message-ID: <583767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583767
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave Matthias from Klayout a hard time with my QT patches, finally he got around to do it himself properly and release, so I had my LLM generate this (it should be self-explaining):

## Summary
- Updates `klayout` to 0.30.13.
- Upstream properly fixed Qt 6.12 support in this release ([#2515](https://github.com/KLayout/klayout/issues/2515)), so the `-without-qtbinding` workaround (added to work around the issue before it was fixed upstream) is no longer needed and is removed. Full Qt GSI bindings (`RBA::Qt`/`pya.Qt`) are back.

## Test plan
- [x] `nix build .#klayout` succeeds on `x86_64-linux`, with the full Qt GSI binding layer (`gsiqt`) compiling cleanly against Qt 6.12
- [x] Smoke-tested the resulting binary: `RBA::Layout` works, and `RBA::Qt` is now available again (previously raised `NameError` under the workaround)

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015nagR3thVVbRLcqE9rSr6w

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583767
base-commit: a340c984a9dd5abf1ca1924dfda288e183ba9685
