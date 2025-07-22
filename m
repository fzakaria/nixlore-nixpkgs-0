From: "bacchanalia" <bacchanalia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell/generic-builder: __structuredAttrs breaks configureFlags for extra-{include,lib,framework}-dirs
Date: Tue, 22 Jul 2025 00:11:15 +0000
Message-ID: <427273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427273
X-GitHub-Login: bacchanalia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `__structuredAttrs = true;` the `configureFlags` var is an array, which means that when `setupCompilerEnvironmentPhase` uses `appendToVar` for `--extra-include-dirs`, `--extra-lib-dirs` and `--extra-framework-dirs`, those values are dropped because `$configureFlages` in the `configurePhase` only returns the first element.

`__structuredAttrs` also can break some checks, such as on `cabal2nix` because `LANG` and `LOCALE_ARCHIVE` are not exported.

It would be nice if `__structuredAttrs` worked because you need it for per output `outputChecks` when using `enableSeparateBinOutput`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/427273
