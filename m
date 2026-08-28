From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python313Packages.kfactory: relax typer dependency
Date: Fri, 28 Aug 2026 12:27:46 +0000
Message-ID: <557367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557367
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- `kfactory` declares `typer<0.25,>=0.21.1`, but nixpkgs currently pins `python3Packages.typer` at `0.25.1` (see 1719162d8237, which reverted a `0.25.1 -> 0.26.8` bump). This makes `pythonRuntimeDepsCheckHook` fail, breaking `kfactory` and its dependent `gdsfactory`.
- Discovered while investigating why #557079 (klayout bump) reported `python313Packages.kfactory` and `python313Packages.gdsfactory` as failing in its pre-merge `nixpkgs-review` report — this is a pre-existing break unrelated to that klayout bump.

## Test plan
- [x] `nix build .#python313Packages.kfactory` — builds, test suite passes (303 passed, 2 skipped)
- [x] `nix build .#python313Packages.gdsfactory` — builds successfully

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01JyTGCtHJHRXam4oFi7fnJX

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557367
base-commit: 2f0dfda66f33a9d036638590625ba9f8b48db4c6
