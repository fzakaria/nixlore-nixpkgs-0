From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] lib/strings: partially apply primops
Date: Sat, 24 Oct 2026 03:23:21 +0000
Message-ID: <578148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578148
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the commits are "just for fun" on rarely used functions. The key commits are for `makeSearchPathOutput` and `escapeShellArg`.

Stats diff for `pkgs.firefox`:
```json
{
  "attrset": {
    "lookups": -12905,
    "merges": 0,
    "mergeCopies": 0
  },
  "list": {
    "concats": 0
  },
  "parser": {
    "expressions": 35
  },
  "memoryBytes": {
    "envs": -6696,
    "list": -3696,
    "sets": 0,
    "symbols": 141,
    "values": -19424,
    "total": -29675
  },
  "speed": {
    "primops": -261,
    "functionCalls": -462,
    "thunksMade": -858,
    "thunksAvoided": -6045
  }
}
```
As a percentage difference:
```json
{
  "attrset": {
    "lookups": "-2.71%",
    "merges": null,
    "mergeCopies": null
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0%"
  },
  "memoryBytes": {
    "envs": "-0.03%",
    "list": "-0.11%",
    "sets": null,
    "symbols": "+0.02%",
    "values": "-0.03%",
    "total": "-0.01%"
  },
  "speed": {
    "primops": "-0.07%",
    "functionCalls": "-0.06%",
    "thunksMade": "-0.05%",
    "thunksAvoided": "-0.4%"
  }
}
```
Small pickings. But my eyes can rest easier.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578148
base-commit: 98033a20a6e6786c10863fc35a8d36abb8e6c9e1
