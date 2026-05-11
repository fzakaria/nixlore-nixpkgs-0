From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] lib.strings: small performance cleanups
Date: Mon, 11 May 2026 17:27:31 +0000
Message-ID: <519085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519085
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Started with a `concatMap` savings in `makeBinPath`, and snowballed into a bunch of other small things.

We notably change all warnings for being passed a path to instead use `throw`. These have persisted for 3 years at this point, and throwing allows for performance optimizations without readability concerns.

The improvements to `lib.hasSuffix` and its friends are very meaningful when partial application is performed. My test case using my [`listFilesRecursiveCond` function](https://github.com/NixOS/nixpkgs/pull/481379) is:
```sh
NIX_SHOW_STATS_PATH=before.json NIX_SHOW_STATS=1 nix eval --expr 'let lib = import ./lib; in builtins.length (lib.filesystem.listFilesRecursiveCond ./. (lib.hasSuffix ".nix"))' --impure
```
And this gives me a diff of:
```json
{
  "attrset": {
    "lookups": null,
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": false
  },
  "parser": {
    "expressions": "-16.05%"
  },
  "memory": {
    "envs": "-32.19%",
    "list": "+0%",
    "sets": "-0.04%",
    "symbols": "-0.02%",
    "values": "-35.72%",
    "total": "-26.23%"
  },
  "speed": {
    "primops": "-25.27%",
    "functionCalls": "-47.81%",
    "thunksMade": "-35.72%",
    "thunksAvoided": "-15.81%"
  }
}
```
Finally, we avoid running a `filter` -> `map` -> `map` for all instances of `makeBinPath`, and instead perform a single `concatMap`. This does require `makeSearchPathOutput` to no longer call `makeSearchPath` directly, but I consider the performance diff for `pkgs.git` to be worth it:
```json
{
  "attrset": {
    "lookups": "-0.4%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0.01%"
  },
  "memory": {
    "envs": "-0.64%",
    "list": "-1.62%",
    "sets": null,
    "symbols": "+0%",
    "values": "-0.32%",
    "total": "-0.16%"
  },
  "speed": {
    "primops": "-0.55%",
    "functionCalls": "-1.01%",
    "thunksMade": "-0.31%",
    "thunksAvoided": "-0.08%"
  }
}
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/519085
base-commit: 27bf2edc037cc57a7aef5ba067b3996d45d7d464
