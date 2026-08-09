From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] lib.platforms: preprocess instead of generating at eval time
Date: Sun, 09 Aug 2026 18:46:54 +0000
Message-ID: <550871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550871
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Rationale

Currently, the `lib.platforms` lists are computed as such:

1. Take the list of the 79 doubles currently supported by nixpkgs, and parse each one into a attribute set representing the system.
2. For any evaluated `lib.platforms` list, filter the parsed systems for those that match the given predicate. This runs a matchAttrs on the parsed system, even when the check is very simple.

Both of these steps are unreasonably expensive. The linux platform is very simple:
```nix
nix-repl> lib.platforms.linux
[
  "x86_64-linux"
  "aarch64-linux"
  "arc-linux"
  "armv5tel-linux"
  "armv6l-linux"
  "armv7a-linux"
  "armv7l-linux"
  "i686-linux"
  "loongarch64-linux"
  "m68k-linux"
  "sh4-linux"
  "microblaze-linux"
  "microblazeel-linux"
  "mips-linux"
  "mips64-linux"
  "mips64el-linux"
  "mipsel-linux"
  "powerpc-linux"
  "powerpc64-linux"
  "powerpc64le-linux"
  "riscv32-linux"
  "riscv64-linux"
  "s390-linux"
  "s390x-linux"
]
```
This could be generated with basic string parsing alone. Performing an expensive parse-then-filter on niche system strings ( `javascript-ghcjs`, `riscv32-netbsd`, etc) is mind-boggling.

I have a branch locally where I replaced the expensive parsing logic with purely string-based filtering:
```nix
let
  # ...
  splitOnDash = split "-";
  firstComponent = groupBy (str: head (splitOnDash str)) all;
  secondComponent = groupBy (str: elemAt (splitOnDash str) 2) all;
in
fix (self: {
  inherit all;
  # ...
  riscv64 = firstComponent.riscv64;
  linux = secondComponent.linux;
  windows = secondComponent.windows;
```
But complex platforms like `lib.platforms.bigEndian` are very difficult to calculate with the doubles strings alone. And the fancy logic for generating the platform lists _is_ nice - it's just silly to perform the logic on every single evaluation.

Instead, this PR chooses to preprocess the platforms into a JSON file. This gives us the best of both worlds - maximal correctness for the generated lists, and no logic being performed at eval-time. When adding a new system, we can just regenerate the `platforms/generated.json` file.

A test is added to ensure that the preprocessed json file matches what would be produced by the generator, so people don't forget to run it upon adding a new system.

## Performance

Stats diff for `pkgs.hello.outPath`:
```json
{
  "attrset": {
    "lookups": "-12.98%",
    "merges": "-0.95%",
    "mergeCopies": "-0.01%"
  },
  "list": {
    "concats": null
  },
  "parser": {
    "expressions": "-0.43%"
  },
  "memoryBytes": {
    "envs": "-10.83%",
    "list": "-7.5%",
    "sets": "-0.08%",
    "symbols": "-0.02%",
    "values": "-1.51%",
    "total": "-0.88%"
  },
  "speed": {
    "primops": "-18.32%",
    "functionCalls": "-12.16%",
    "thunksMade": "-6.22%",
    "thunksAvoided": "-7.39%"
  }
}
```
However, this is truthfully a bit of stats padding. `hello` is a bit too small to get a good real-time measurement. So here's a realtime diff of `pkgs.git`:
```
Benchmark 1: nix-instantiate --eval -A git.outPath
  Time (mean ± σ):     380.1 ms ±   7.3 ms    [User: 276.6 ms, System: 79.9 ms]
  Range (min … max):   366.4 ms … 401.8 ms    50 runs

Benchmark 2: nix-instantiate --eval -A git.outPath
  Time (mean ± σ):     376.9 ms ±   6.6 ms    [User: 271.3 ms, System: 82.2 ms]
  Range (min … max):   362.8 ms … 395.0 ms    50 runs
```
About a percentage point improved. I've had larger optimizations, but not many that clean up such ridiculously complex logic - so very emotionally fulfilling.

In the worst case (evaluating every single `lib.platforms` list), we can expect this improvement:
```
Benchmark 1: nix-instantiate --eval --strict --expr '(import ./lib).platforms'
  Time (mean ± σ):      32.6 ms ±   1.0 ms    [User: 20.2 ms, System: 12.3 ms]
  Range (min … max):    30.0 ms …  35.4 ms    100 runs

Benchmark 2: nix-instantiate --eval --strict --expr '(import ./lib).platforms'
  Time (mean ± σ):      24.4 ms ±   1.0 ms    [User: 13.8 ms, System: 10.7 ms]
  Range (min … max):    22.4 ms …  27.5 ms    100 runs
```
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/550871
base-commit: 332fd73dec3eaf9ac2d9ae0a86650eb45a7c432d
