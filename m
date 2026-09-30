From: "vijaykumarsvami" <vijaykumarsvami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.amazonka-dynamodb: unbreak by packaging amazonka-dynamodb-attributevalue
Date: Wed, 30 Sep 2026 09:41:18 +0000
Message-ID: <568551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568551
X-GitHub-Login: vijaykumarsvami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

`amazonka-dynamodb-attributevalue` is the DynamoDB `AttributeValue` type,
split out of the `amazonka` git tree into its own package. It's sourced
from the same commit nixpkgs already pins for the rest of the `amazonka`
family (see the "2025-01-24" comment in `configuration-common.nix`), but
was never published to Hackage — so nixpkgs has no way to satisfy
`amazonka-dynamodb`'s dependency on it, which is why `amazonka-dynamodb`
is currently marked broken.

This packages it from the `amazonkaSrc` already fetched for the rest of
the family, and adds it as a build dependency of `amazonka-dynamodb`.

Related upstream context: [amazonka#1045](https://github.com/brendanhay/amazonka/issues/1045)
confirms this git ref already carries the GHC ≥9.8 compatibility fixes —
the CI matrix comment ("ghc96 # Latest mainline GHC") is just stale, not
evidence of a real ceiling.

## Verification

Tested with `nix-build` against a fresh checkout of this branch:
- `haskellPackages.amazonka-dynamodb.meta.broken` → `false`
- `haskellPackages.amazonka-dynamodb-attributevalue` builds, 100% haddock coverage
- `haskellPackages.amazonka-dynamodb` itself builds successfully

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568551
base-commit: ee089c8b59ed7d12b48988fbe68f35cd6ba8e02f
