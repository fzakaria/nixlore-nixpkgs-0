From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] minimal-bootstrap: targeted performance improvements
Date: Sun, 26 Jul 2026 21:16:02 +0000
Message-ID: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleanups for the builder functions.
Note that the last commit is the only one I consider "gross". I can drop it if requested.

I profiled `pkgs.hello` to represent this work. Here's the stats diff for all the commits:
```json
{
  "attrset": {
    "lookups": "-5.1%",
    "merges": "-2.92%",
    "mergeCopies": null
  },
  "list": {
    "concats": "-4.11%"
  },
  "parser": {
    "expressions": "+0.1%"
  },
  "memoryBytes": {
    "envs": "-2.04%",
    "list": "-7.36%",
    "sets": "+0%",
    "symbols": "+0.06%",
    "values": "-0.43%",
    "total": "-0.23%"
  },
  "speed": {
    "primops": "-1.95%",
    "functionCalls": "-3.37%",
    "thunksMade": "-1.77%",
    "thunksAvoided": "-1.78%"
  }
}
```
`perf` stats before:
```
 Performance counter stats for 'result/bin/nix-instantiate --eval -A hello.outPath --impure' (50 runs):

                 0      context-switches:u               #      0.0 cs/sec  cs_per_second     
                 0      cpu-migrations:u                 #      0.0 migrations/sec  migrations_per_second
            14,600      page-faults:u                    #  99300.5 faults/sec  page_faults_per_second  ( +-  0.00% )
            147.03 msec task-clock:u                     #      0.9 CPUs  CPUs_utilized         ( +-  0.27% )
         3,313,612      branch-misses:u                  #      1.7 %  branch_miss_rate         ( +-  0.35% )  (50.36%)
       188,211,055      branches:u                       #   1280.1 M/sec  branch_frequency     ( +-  0.35% )  (50.30%)
       467,009,926      cpu-cycles:u                     #      3.2 GHz  cycles_frequency       ( +-  0.32% )  (67.28%)
       981,960,606      instructions:u                   #      2.1 instructions  insn_per_cycle  ( +-  0.33% )  (49.81%)
        95,434,614      stalled-cycles-frontend:u        #     0.20 frontend_cycles_idle        ( +-  0.44% )  (50.10%)

       0.165444546 +- 0.000745557 seconds time elapsed  ( +-  0.45% )
```
And after:
```

                 0      context-switches:u               #      0.0 cs/sec  cs_per_second     
                 0      cpu-migrations:u                 #      0.0 migrations/sec  migrations_per_second
            14,508      page-faults:u                    #  99505.0 faults/sec  page_faults_per_second  ( +-  0.00% )
            145.80 msec task-clock:u                     #      0.9 CPUs  CPUs_utilized         ( +-  0.50% )
         3,307,434      branch-misses:u                  #      1.8 %  branch_miss_rate         ( +-  0.31% )  (49.33%)
       185,305,274      branches:u                       #   1270.9 M/sec  branch_frequency     ( +-  0.22% )  (50.75%)
       462,976,048      cpu-cycles:u                     #      3.2 GHz  cycles_frequency       ( +-  0.56% )  (67.42%)
       979,612,904      instructions:u                   #      2.1 instructions  insn_per_cycle  ( +-  0.21% )  (51.12%)
        93,936,496      stalled-cycles-frontend:u        #     0.20 frontend_cycles_idle        ( +-  0.61% )  (49.40%)

       0.162560310 +- 0.001069408 seconds time elapsed  ( +-  0.66% )
```
Looks to be about a 1% real-time improvement.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/546067
base-commit: ae661feba72c08f03f53429974a0bd5bb7a733ec
