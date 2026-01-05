From: "valeratrades" <valeratrades@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] programs.fish: default useBabelfish to true
Date: Mon, 05 Jan 2026 22:31:40 +0000
Message-ID: <477302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477302
X-GitHub-Login: valeratrades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`foreign-env` (fenv) runs on **every shell startup**, even when sourcing empty bash scripts. It has O(n²) environment diffing overhead - running `not contains -- "$environment" $before` for every environment variable.

This causes ~130ms startup penalty on every fish shell, with zero benefit when there are no bash scripts to source (which is the common case).

## Solution

- Add new `useForeignEnv` option (default: `false`) for users who actually need foreign-env
- Keep `useBabelfish` for backwards compatibility (now effectively deprecated)
- Default behavior now uses babelfish, which is faster

**Before (fenv by default):** `contains checks` ~130ms  
**After (babelfish by default):** `contains checks` ~0.4ms

## Migration

- Users with `useBabelfish = true`: no change needed (still works)
- Users with default config: automatically get faster startup
- Users who need fenv: set `useForeignEnv = true`

Fixes #477301

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477302
base-commit: ded894b15c63300f55c339fd23d8b32b97e198b3
