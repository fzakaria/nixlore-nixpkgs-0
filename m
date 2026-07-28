From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] graphify: 0.4.23 -> 0.9.28
Date: Tue, 28 Jul 2026 09:17:34 +0000
Message-ID: <546600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546600
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Two commits. The first is a prerequisite for the second: every
`python3Packages.tree-sitter-grammars.*` binding currently fails to build, and
those bindings are `graphify`'s entire dependency set, so the bump is not
testable without the fix. Happy to split if maintainers prefer.

### 1. `python3Packages.tree-sitter-grammars: fix build`

The whole set has been broken since `pythonMetadataCheckHook` was introduced in
006c7936a2e9.

The derivations are named `python-tree-sitter-<lang>` to follow the nixpkgs
naming convention, but the distribution each builds is named
`tree_sitter_<lang>` to match upstream PyPI. That distribution name has to stay
as it is, or consumers declaring a `tree-sitter-<lang>` dependency cannot
resolve it. `pythonMetadataCheckPhase` looks the distribution up by `pname`, so
it trips on the intentional mismatch every time:
```
importlib.metadata.PackageNotFoundError: No package metadata was found for python-tree-sitter-bash
```
Fixed with `dontCheckPythonMetadata`, as several other packages with a
deliberate pname/distribution mismatch already do.

### 2. `graphify: 0.4.23 -> 0.9.28`

- The project moved from `safishamsi/graphify` to `Graphify-Labs/graphify`; src
  and homepage repointed.
- License corrected to `asl20` — the repo is Apache-2.0 (with an accompanying
  `LICENSE-MIT` and `NOTICE`), not MIT.
- 0.9.x adds `numpy` and `rapidfuzz`, plus four more grammars (bash, fortran,
  groovy, json).
- Four grammars need `pythonRelaxDeps`: `tree-sitter-grammars` tracks the
  grammar repos, whose versions drift from upstream's pins.
- The `pdf` extra swapped `html2text` for `markdownify`; `anthropic`, `bedrock`,
  `chinese`, `openai` and `postgres` extras are new and all resolvable here.
  `falkordb` has no nixpkgs package, so that extra is omitted.

## Testing

- `nix-build -A graphify` succeeds on x86_64-linux.
- Sampled 22 grammar bindings individually (`bash json fortran groovy swift
  python c cpp typescript go java php scala verilog zig powershell objc elixir
  lua ruby kotlin julia`) — all build.
- End-to-end smoke test on a small mixed Python/Rust tree:
  `graphify extract . --code-only` produced a graph (24 nodes, 37 edges, 5
  communities — so Leiden/graspologic works on python 3.14), and
  `graphify explain` returned correct `inherits` / `method` / `contains` edges
  with the expected `EXTRACTED` provenance tags.

## Things done (checklist)

- [x] Built on platform(s): x86_64-linux
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? N/A
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`: see note below
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

Note on `nixpkgs-review`: the grammar fix touches ~250 derivations in the
`tree-sitter-grammars` set. I verified a 22-grammar sample rather than the full
set; all of them are generated from the same template, and none of them could
have had a working reverse dependency before this fix, so the regression risk is
limited to the set itself.

cc @stunkymonkey (graphify maintainer), @stepbrobd @mightyiam @adfaure @a-jay98
(tree-sitter-grammars maintainers)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/546600
base-commit: 607b4e593d205f5a1d7ce2ec8535e3dbac098958
