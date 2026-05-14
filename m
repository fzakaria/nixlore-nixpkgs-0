From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] lib.systems: performance improvements
Date: Thu, 14 May 2026 19:12:19 +0000
Message-ID: <520174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`matchAttrs` is the main focus here, since every call to `lib.systems.elaborate` runs it recursively on the 72 patterns in `lib.systems.inspect.patterns`. We make some general optimizations in `lib.attrsets`, and then apply specific optimizations based on our usecase for `lib.systems`.

Stats diff for `pkgs.hello`:
```json
{
  "attrset": {
    "lookups": "-9.78%",
    "merges": "-0.69%",
    "mergeCopies": "-0.01%"
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0.5%"
  },
  "memoryBytes": {
    "envs": "-7.69%",
    "list": "-6.82%",
    "sets": "-0.06%",
    "symbols": "+0.08%",
    "values": "-1.53%",
    "total": "-0.98%"
  },
  "speed": {
    "primops": "-20.31%",
    "functionCalls": "-7.18%",
    "thunksMade": "-4.8%",
    "thunksAvoided": "-8.98%"
  }
}
```
Running hyperfine before:
```sh
❯ hyperfine -N --warmup 50 --runs 50 "nix eval --expr '(import ./. {}).hello.outPath' --impure"
Benchmark 1: nix eval --expr '(import ./. {}).hello.outPath' --impure
  Time (mean ± σ):     359.2 ms ±  12.1 ms    [User: 191.1 ms, System: 77.7 ms]
  Range (min … max):   345.9 ms … 403.6 ms    50 runs
```
And after:
```sh
❯ hyperfine -N --warmup 50 --runs 50 "nix eval --expr '(import ./. {}).hello.outPath' --impure"
Benchmark 1: nix eval --expr '(import ./. {}).hello.outPath' --impure
  Time (mean ± σ):     367.4 ms ±  13.4 ms    [User: 195.5 ms, System: 78.6 ms]
  Range (min … max):   346.6 ms … 398.5 ms    50 runs
```
We get a 2.23% improvement in execution speed. Running a 2SampTTest on the data, we get a p value of 8.95 * 10^-4 that this difference occured due to random noise. That's low enough that I reject the null, and accept the alternative.

To show that this is still an improvement for larger packages, here's the stats diff for firefox:
```json
{
  "attrset": {
    "lookups": "-1.89%",
    "merges": "-0.08%",
    "mergeCopies": "-0%"
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0.18%"
  },
  "memoryBytes": {
    "envs": "-1.19%",
    "list": "-2.14%",
    "sets": "-0.01%",
    "symbols": "+0.05%",
    "values": "-0.43%",
    "total": "-0.24%"
  },
  "speed": {
    "primops": "-7.69%",
    "functionCalls": "-1.14%",
    "thunksMade": "-0.93%",
    "thunksAvoided": "-2.17%"
  }
}
```
And for a minimal nixos config:
```json
{
  "attrset": {
    "lookups": "-0.34%",
    "merges": "-0.03%",
    "mergeCopies": "-0%"
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "+0.04%"
  },
  "memoryBytes": {
    "envs": "-0.17%",
    "list": "-0.19%",
    "sets": "-0.01%",
    "symbols": "+0.03%",
    "values": "-0.1%",
    "total": "-0.08%"
  },
  "speed": {
    "primops": "-0.97%",
    "functionCalls": "-0.1%",
    "thunksMade": "-0.22%",
    "thunksAvoided": "-0.39%"
  }
}
 ```
`lib.systems.elaborate` takes a smaller proportion of the time for these larger packages, which is why we get a smaller diff.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/520174
base-commit: c9d6f532c7ebb233a91c1f837961bcf968821e4e
