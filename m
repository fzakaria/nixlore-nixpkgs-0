From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] minimal-bootstrap: only create one derivation for mes sources
Date: Tue, 12 May 2026 22:36:36 +0000
Message-ID: <519568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519568
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch from https://github.com/NixOS/nixpkgs/pull/496226, slightly modified to fix a build failure. I built gcc locally, and can confirm that even though the derivation hash differs, the output is identical. This will lead to a mass rebuild, but that's only because we don't have good content-addressed derivations.

Stats for `pkgs.git` see an excellent improvement:
```json
{
  "attrset": {
    "lookups": "-10.01%",
    "merges": "-16.67%",
    "mergeCopies": "-0.93%"
  },
  "list": {
    "concats": "-1.83%"
  },
  "parser": {
    "expressions": "+0.01%"
  },
  "memory": {
    "envs": "-7.42%",
    "list": "-15.47%",
    "sets": "-2.03%",
    "symbols": "+0.01%",
    "values": "-3.65%",
    "total": "-2.98%"
  },
  "speed": {
    "primops": "-8.02%",
    "functionCalls": "-8.68%",
    "thunksMade": "-6.49%",
    "thunksAvoided": "-7.91%"
  }
}
```
Eval stats typcally demonstrate that something has improved, but not to what degree. So here's hyperfine before:
```
❯ hyperfine -N --warmup 50 --runs 50 "nix-instantiate --eval -E '(import ./. {}).git.outPath'"
Benchmark 1: nix-instantiate --eval -E '(import ./. {}).git.outPath'
  Time (mean ± σ):     428.5 ms ±   9.9 ms    [User: 336.3 ms, System: 88.2 ms]
  Range (min … max):   415.0 ms … 448.8 ms    5
```
And after:
```
❯ hyperfine -N --warmup 50 --runs 50 "nix-instantiate --eval -E '(import ./. {}).git.outPath'"
Benchmark 1: nix-instantiate --eval -E '(import ./. {}).git.outPath'
  Time (mean ± σ):     395.8 ms ±   5.0 ms    [User: 311.2 ms, System: 81.9 ms]
  Range (min … max):   388.0 ms … 411.1 ms    50 runs
```
Plugging this into 2PropZInt in a TI84, we get a p-value of `1.001 * 10^-10` (or 0.0000000001001) for the null hypothesis. There could of course be other factors at play, but I have enough evidence to reject the null and conclude the alternative.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/519568
base-commit: d8be957ee60d2f26dd1880a86cbb46c2c8ac9a5a
