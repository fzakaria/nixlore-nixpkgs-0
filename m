From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] minimal-bootstrap: prune unused configure flags
Date: Wed, 06 May 2026 16:49:00 +0000
Message-ID: <517368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517368
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**AI disclosure: Claude Code with Opus 4.7 was used to perform long-running experiments to find this configuration.**

Stacked on #513872. Replaces v1's opt-flag-only tuning with a configure-flag pass that prunes things the minimal-bootstrap stdenv never uses. Net effect on Hetzner CPX41 (8 vCPU AMD EPYC-Milan, sandbox=true, `--max-jobs 2 --cores 4`, mean of 3 fresh-store full-graph reps): a further -2.5% (-110s mean) on top of v1, taking the total reduction vs the pre-v1 baseline from -21.5% to -23.5%.

Per-stage attribution (mean of 3 reps, full-graph):

| Stage           | v1 final (08) | this PR (C-final) | delta  |
|-----------------|--------------:|------------------:|-------:|
| glibc           |        579 s  |            542 s  |  -37 s |
| gcc-glibc       |        762 s  |            735 s  |  -27 s |
| gcc10           |        438 s  |            418 s  |  -20 s |
| gcc-latest      |        681 s  |            661 s  |  -20 s |
| gcc46-cxx       |        266 s  |            259 s  |   -7 s |
| early-musl-userland | 148 s    |            142 s  |   -6 s |
| (other)         |    ~1487 s    |          ~1494 s  |   +7 s |
| total           |     **4381 s**|         **4271 s**|**-110s**|

Changes per file:

- `glibc/default.nix`: `--disable-{nscd,build-nscd,profile,timezone-tools,mathvec}`. None of nscd, profile libs, zic/zdump, or vector math are referenced by anything in the minimal-bootstrap closure (glibc here only services the final GCC and the static-toolset binaries).
- `gcc/{10,latest,glibc}.nix`: drop the bundled-ISL `tar xf` / `ln -s` plumbing, add `--without-isl`. ISL drives Graphite loop opts; the bootstrap stdenv builds at -O0/-O1 with target libs at -O0 and never exercises Graphite. (Re-test of the experiment v1 rejected on the pre-PR baseline.)
- `gcc/glibc.nix`: also `--disable-libstdcxx-{backtrace,filesystem-ts}`. Final GCC's libstdc++ runtime libs aren't consumed by anything in `minimal-bootstrap.test`'s closure.
- `gcc/10.nix`: also `--disable-libstdcxx-filesystem-ts`. Same rationale.
- `gcc/4.6.cxx.nix`: `--disable-libsanitizer` (the other GCCs already had it).
- `gcc/{4.6.cxx,10,latest}.nix`: add `--disable-shared`. The bootstrap chain consumes only static archives from these compilers.
- `binutils/{default,static}.nix`: `--disable-{gold,plugins}`. We use the BFD linker and don't load binutils plugins anywhere downstream.

Considered and dropped:

- `--disable-default-pie` on `gcc-latest`: breaks the host `c++tools/g++-mapper-server` link (libiberty.a built non-PIC).
- `--disable-cet`, `--disable-libcc1` on `gcc-latest`: within rep-to-rep noise (+/- 10s).
- `--enable-languages=c,c++` and `--disable-multilib` audits: every C++-capable GCC and every multilib-relevant GCC already has the intended values. Sanity confirmed; no changes.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test].
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/517368
base-commit: 802ed6976929f4748c1ba56027c24f658122d681
