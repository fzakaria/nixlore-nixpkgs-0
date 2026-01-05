From: "valeratrades" <valeratrades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: programs.fish: default to useBabelfish=true for better performance
Date: Mon, 05 Jan 2026 22:22:29 +0000
Message-ID: <477301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477301
X-GitHub-Login: valeratrades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

The default `useBabelfish = false` causes fish shell to use `foreign-env` (fenv) for sourcing bash environment scripts. fenv has O(n²) complexity in its environment diffing logic (`not contains -- "$environment" $before` for each env var), causing massive startup overhead.

## Impact

Profiling fish startup shows:
- **With fenv (default):** `contains checks` takes ~130ms  
- **With babelfish:** `contains checks` takes ~0.4ms

This is a **~130ms penalty** on every shell startup, even when the sourced bash scripts are empty (which is common).

## Proposed Fix

Change `useBabelfish` default from `false` to `true` in `nixos/modules/programs/fish.nix`.

Babelfish is faster, actively maintained, and already available in nixpkgs. There's no good reason to default to the slower option.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/477301
