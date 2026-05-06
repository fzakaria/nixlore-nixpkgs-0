From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] minimal-bootstrap: swap intermediate GCC to 7.5
Date: Wed, 06 May 2026 16:50:40 +0000
Message-ID: <517369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517369
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stacked on top of #517368 (v2 configure-flag prune). The PR diff against staging therefore includes #517368's changes; once #517368 lands the diff here narrows to the rename + version bump in this single commit.

Replaces the intermediate GCC slot (currently GCC 10.4.0 in `gcc/10.nix`) with GCC 7.5.0 in a renamed `gcc/7.5.nix`. The final GCC stays at 15.2 to match the maintainers' "newest possible versions" policy from #480093.

Net effect on Hetzner CPX41 (8 vCPU AMD EPYC-Milan, sandbox=true, `--max-jobs 2 --cores 4`, mean of 3 fresh-store full-graph reps): -88s on top of #517368, taking the cumulative reduction vs the pre-v1 baseline from -23.5% to **-25.1%**.

Per-stage attribution (mean of 3 reps, full-graph, fresh chroot store):

| Stage      | v1 (#513872) | this PR | delta  |
|------------|-------------:|--------:|-------:|
| gcc10      |       438 s  |  351 s  |  -87 s |
| gcc-latest |       681 s  |  626 s  |  -55 s (cascade: GCC 7 host is faster than GCC 10 host for compiling GCC 15) |
| (other)    |    ~3262 s   | ~3206 s |  ~-56 s combined |
| total      |   **4381 s** |**4183 s**| **-198 s** (vs B2; -88 s vs C-final) |

Why GCC 7.5:

Per [GCC's prerequisites](https://gcc.gnu.org/install/prerequisites.html), GCCs prior to 10.5 build with a C++98 host, prior to 15 emit a C++11-host-buildable compiler. `gcc46-cxx` provides C++98. The smallest GCC source that builds with C++98 host **and** emits a C++14-capable compiler (so it can still host GCC 15) is **7.5.0** (~58 MB tarball vs GCC 10.4's ~94 MB).

Caveats:

- #480093's rationale for choosing GCC 10 was (a) RISC-V improvements and (b) parity with the live-bootstrap project (which still uses GCC 10.5.0 as the same-role intermediate). Both points still hold: GCC 7 has weaker RISC-V backends than GCC 10, and this PR diverges from live-bootstrap's chain. The argument for accepting the divergence is that aarch64 / RISC-V aren't yet supported platforms (`minimal-bootstrap` is x86_64 / i686 today; aarch64 is in flight per #487398), and the saving is non-trivial per staging cycle. If RISC-V support lands first, this should be revisited; a smaller GCC 10.x or 11.x may be preferable.
- The file is renamed `gcc/10.nix` -> `gcc/7.5.nix` to match the version. The `gcc10` attribute name in `default.nix` is intentionally kept so existing references and downstream code don't churn; can be renamed in a follow-up if reviewers prefer.

## Things done

- Built on platform:
  - [x] x86_64-linux (3 fresh-store full-graph reps of `minimal-bootstrap.test` succeeded; mean 4183 s, variance 5 s)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests` (gcc46, gcc46-cxx, gcc10 (= GCC 7.5), gcc-latest, gcc-glibc, glibc all green).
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
GitHub: https://github.com/NixOS/nixpkgs/pull/517369
base-commit: 802ed6976929f4748c1ba56027c24f658122d681
