From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/types: reduce attrset merges in type constructors
Date: Tue, 14 Apr 2026 22:17:51 +0000
Message-ID: <510111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510111
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pre-compute `wrapped` in `elemTypeFunctor` so `mkOptionType` skips its conditional `// { wrapped = ... }` merge. Inline `defaultFunctor` for types that override most fields (strMatching, separatedString, path, attrTag, deferredModuleWith, enum, submoduleWith, coercedTo), eliminating intermediate attrset allocations. Also replace `optionalAttrs` with `if/then/else` in submoduleWith.

Benchmark
```
Darwin 25.3.0 arm64 (macOS)
Apple M5 Pro, 18 cores, 48 GB RAM
nix (Determinate Nix 3.17.3) 2.33.3
```
### Minimal NixOS system eval

| metric | baseline | This PR | delta | % change |
|---|---|---|---|---|
| nrOpUpdates | 366,451 | 366,355 | -96 | -0.03% |
| nrOpUpdateValuesCopied | 7,101,468 | 7,101,390 | -78 | -0.001% |
| sets.number | 1,691,894 | 1,691,842 | -52 | -0.003% |
| sets.bytes | 259,311,296 | 259,307,552 | -3,744 | -0.001% |
| gc.totalBytes | 628,434,672 | 628,337,920 | -96,752 | -0.015% |

### hello.drvPath

| metric | baseline | This PR | delta | % change |
|---|---|---|---|---|
| nrOpUpdates | 9,839 | 9,839 | 0 | 0.00% |
| sets.number | 29,239 | 29,239 | 0 | 0.00% |

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510111
base-commit: d9ce7e39ee14a8e6633876148825c8df62208143
