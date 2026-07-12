From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib: test that all builtins are exported or explicitly excluded
Date: Sun, 12 Jul 2026 15:47:12 +0000
Message-ID: <541081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541081
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR addresses the issue of keeping `lib` aligned with the available `builtins` in a safe and portable manner.

Instead of dynamically merging all builtins (which would violate baseline compatibility and allow unvetted features to bypass linter checks), this PR maintains the explicit allowlist approach in `lib/default.nix` and introduces a unit test in `lib/tests/misc.nix` to prevent missing exports.

## How it works
The new unit test (`testAllBuiltinsExported`) computes the difference between `builtins` and `lib`:
```nix
lib.subtractLists (lib.attrNames lib) (lib.attrNames builtins)
```
And compares this list to an explicitly acknowledged exclusion list of builtins that should not be exported (e.g. impure functions like `currentTime`, `currentSystem`, or low-level functions like `import` and `throw`):
```nix
lib.intersectLists (lib.attrNames builtins) [ ... ]
```

If a new version of Nix introduces a builtin, the test suite will fail in CI, prompting contributors to either:
1. Export the new builtin in `lib/default.nix` (if it meets baseline compatibility).
2. Explicitly add it to the exclusion list in `lib/tests/misc.nix` (if it is impure or unsafe).

This ensures `lib` remains portable across different Nix versions while solving the maintenance overhead of forgotten exports.

CLOSES: #369215

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541081
base-commit: af9ffeb4c8d0ef879c39692a35d0bdd8ad48036d
