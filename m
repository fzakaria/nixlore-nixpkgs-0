From: "eva-nebot" <eva-nebot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?rPackages.V8:_build_failure_in_nixos-26.05_=E2=80=94_undefined_?= =?utf-8?q?icu=5F78::*_symbols_(gt/gtsummary_broken)?=
Date: Thu, 30 Jul 2026 20:57:15 +0000
Message-ID: <547532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547532
X-GitHub-Login: eva-nebot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`rPackages.V8` fails to build on **nixos-26.05** / **nixpkgs-26.05-darwin** with the following error:

```
undefined symbol: _ZN6icu_789UnicodeSetC1Ev (and other icu_78::* symbols)
```

This causes any R package that transitively depends on V8 to fail to build, including:
- `juicyjuice` → `V8`
- `gt` → `juicyjuice` → `V8`  
- `gtsummary` → `gt` → `juicyjuice` → `V8`

## Root Cause

In `pkgs/development/r-modules/default.nix` on `nixos-26.05`:

```nix
V8 = [ pkgs.nodejs-slim_22.libv8 ]; # no explicit ICU dep
```

Meanwhile, `pkgs/development/web/nodejs/nodejs.nix` builds `nodejs-slim_22` (and therefore `nodejs-slim_22.libv8`) against **ICU 78** (`icu78`):

```nix
icu78,
...
"--with-intl=system-icu"
```

`libv8.so` therefore exports and depends on `icu_78::*` symbols. When rPackages.V8 builds its R extension and loads `libv8.so`, ICU 78 is not in the build environment (it is not listed in V8's `buildSystemDepends`), causing the undefined-symbol error at load time.

## Affected packages / channels

- ✅ `nixpkgs-unstable` / `master` — **fixed** (PR #541719, landed via PR #539315 on 2026-07-26)
- ❌ `nixos-26.05` / `nixpkgs-26.05-darwin` — **still broken**

## Fix (already merged to master)

PR #541719 ("rPackages.V8: unpin icu") adds an explicit ICU dependency to `rPackages.V8` so it gets the same ICU version that `nodejs-slim_22.libv8` was built against. Merged to master via PR #539315 on 2026-07-26.

**Request: please backport to `nixos-26.05`.**

The minimal cherry-pick would be adding `icu78` to `V8`'s deps in `nixos-26.05`'s `pkgs/development/r-modules/default.nix`:

```nix
V8 = with pkgs; [
  nodejs-slim_22.libv8
  icu78  # same ICU version nodejs-slim_22.libv8 was built against
];
```

## Workaround (for users on nixos-26.05 until backported)

```nix
nixpkgs.overlays = [
  (final: prev: {
    rPackages = prev.rPackages.override {
      overrides = {
        V8 = prev.rPackages.V8.overrideAttrs (old: {
          buildInputs = (old.buildInputs or [ ]) ++ [ final.icu78 ];
          NIX_LDFLAGS = (old.NIX_LDFLAGS or "") + " -licui18n -licuuc -licudata";
        });
      };
    };
  })
];
```

## Steps to reproduce

1. Use `nixos-26.05` or `nixpkgs-26.05-darwin`
2. `nix build nixpkgs#rPackages.gtsummary` (or `gt`, `juicyjuice`, `V8`)
3. Observe undefined `icu_78::*` symbols at load time during the R package build

## References

- PR that fixed this in master: https://github.com/NixOS/nixpkgs/pull/541719
- R package tree update that landed the fix in master: https://github.com/NixOS/nixpkgs/pull/539315

---
GitHub: https://github.com/NixOS/nixpkgs/issues/547532
