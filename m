From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] flatten-references-graph: add reorder DSL primitive for explicit flatten order
Date: Tue, 21 Jul 2026 20:09:09 +0000
Message-ID: <544325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544325
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem

The subcomponent_out, subcomponent_in, and split_paths operations return a dict with a fixed key insertion order (`{"main": ..., "rest": ...}` or `{"main": ..., "common": ..., "rest": ...}`). Since flatten() iterates dict values in insertion order, main always comes out first - meaning the split-off paths always land in earlier layers than the remainder. This was also mentioned within https://github.com/NixOS/nixpkgs/pull/122608.

For use cases where the remainder (rest) should come first - e.g. placing stable shared dependencies in early layers and the split-off large derivations in later layers - there is currently no direct way to express this in the pipeline DSL. The only workaround is a pair of pre-inversions on each branch followed by an outer reversal:

### Current workaround to get rest-before-main:
```
  ["subcomponent_out", packages]
  ["over", "main", ["pipe", (last ++ [["flatten"]["reverse"]])]]
  ["over", "rest",  ["pipe", (next ++ [["flatten"]["reverse"]])]]
  ["flatten"]
  ["reverse"]
```
This pattern requires four load-bearing reverse operations whose purpose is non-obvious without a detailed comment. The same problem applies to split_paths which returns three keys (main, common, rest) - there is no way to express rest → common → main ordering without the same double-reverse gymnastics, extended further.

### Solution

Add a reorder function to lib.py and register it as a DSL primitive in pipe.py. It reorders the keys of a dict-of-graphs before flatten() is applied, directly controlling which branch's layers appear first:
```
  ["subcomponent_out", packages]
  ["reorder", ["rest", "main"]]
  ["over", "main", ["pipe", last]]
  ["over", "rest",  ["pipe", next]]
  ["flatten"]
```
Keys absent from the graph are silently ignored; keys present but not listed are appended in their original order, so reorder is safe to use with both two-key (subcomponent_*) and three-key (split_paths)  results.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544325
base-commit: ae661feba72c08f03f53429974a0bd5bb7a733ec
