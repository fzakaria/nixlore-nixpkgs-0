From: "caass" <caass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Sun, 12 Jul 2026 00:39:50 +0000
Message-ID: <540913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913
X-GitHub-Login: caass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The top-level static `pandoc` (`justStaticExecutables pandoc-cli`) has been built without Lua support on aarch64-darwin since the apple-sdk_26 26.4 → 26.5 bump (`a81408d15`), reporting `Features: +server -lua` / `Scripting engine: none` and shipping that way to `cache.nixos.org`. The failure is silent — consumers only hit it at use time, when anything running `pandoc --lua-filter …` (e.g. nixvim manpage generation during a nix-darwin build) dies with:

```
This version of pandoc has been compiled without Lua support.
```

`pandoc-cli`'s `lua` and `server` flags are *automatic* Cabal flags (`default: true`, no `manual:`) and nixpkgs doesn't pin them, so Cabal silently switches them off rather than failing. Under SDK 26.5 that is what happens to `lua`; under 26.4 it does not. The Lua path itself is **not** broken under 26.5 — forcing the flag on rebuilds the static `pandoc` cleanly with `+server +lua` / `Scripting engine: Lua 5.4`. This pins both default-on flags, so the regression is fixed and any future silent drop of either becomes a hard build failure instead.

Full diagnosis, including a single-variable proof (reverting only apple-sdk_26 26.5 → 26.4 on the same tree flips Lua back on), is in #540900.

> [!NOTE]
> This changes `pandoc-cli`'s derivation on all platforms (adds `-flua`/`-fserver` configure flags), so it triggers a `pandoc` rebuild everywhere even though only darwin was affected. Non-darwin behaviour is unchanged (`lua`/`server` were already effectively on there); the rebuild is a no-op in output but not in derivation hash.

Resolves #540900

*Disclosure: this change was written with assistance from Claude (Opus 4.8, via Claude Code). I've reviewed it and verified the `+server +lua` build on aarch64-darwin myself.*

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540913
base-commit: f48e5dc2be67febf6803fba2c52eeb4178131b10
