From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Fri, 03 Apr 2026 06:00:52 +0000
Message-ID: <497465.c4182047104@nixpkgs.nixlore.dev>
In-Reply-To: <497465@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#issuecomment-4182047104
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did an actual Darwin cross-compilation attempt from Linux instead of another dry-run-only check.

What I tried:
- `nix build -L --impure --expr 'let pkgs = import /home/imalison/Projects/nixpkgs/.worktrees/pr-497465 { localSystem = "x86_64-linux"; crossSystem = "x86_64-darwin"; }; in pkgs.t3code'`
- `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix build -L --impure --expr 'let pkgs = import /home/imalison/Projects/nixpkgs/.worktrees/pr-497465 { localSystem = "x86_64-linux"; crossSystem = "x86_64-darwin"; }; in pkgs.t3code'`
- same again for `aarch64-darwin`

What I changed in the package while doing that:
- switched build-time tools to `buildPackages.*` in `nativeBuildInputs`
- gated `installCheck` on `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
- set `npm_config_nodedir=${nodejs}` before the `node-gyp rebuild`

Validation on the native path still passes:
- `nix build -L .#t3code`

Cross-compilation result:
- without `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1`, Darwin-only pieces in the target toolchain are rejected by the unsupported-system guard
- with that override, the package gets past that guard, but both `x86_64-darwin` and `aarch64-darwin` then stop in evaluation with an `infinite recursion encountered` error when the derivation needs target `nodejs` / `electron` out paths
- I reproduced that separately with `builtins.toString pkgs.nodejs` and `builtins.toString pkgs.electron_40` in the same cross package set

So I did perform the requested cross-compilation attempt, but the current blocker is lower in the Darwin target `nodejs` / `electron` stack rather than the earlier `t3code`-specific fixes.
