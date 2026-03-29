From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] devenv: fix version mismatch (2.0.7 reported instead of 2.0.6)
Date: Sun, 29 Mar 2026 20:45:06 +0000
Message-ID: <504803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504803
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Upstream tagged `v2.0.6` with the workspace `Cargo.toml` already bumped to `2.0.7`
- This causes the binary to report `devenv 2.0.7` instead of `devenv 2.0.6`, breaking devenv.lock version checks
- Patches the workspace version during build to match the tagged release

Fixes https://github.com/cachix/devenv/issues/2682

## Test plan
- [ ] `nix-build -A devenv` builds successfully
- [ ] `./result/bin/devenv version` reports `2.0.6`
- [ ] `nix-build -A devenv.tests.version` passes

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504803
base-commit: c782ad750b7aa3df6ba56d8138b61aef80c624ea
