From: "northshaur" <northshaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildRustCrate: link dependencies with one ln and cat per 256 paths
Date: Fri, 20 Nov 2026 22:07:53 +0000
Message-ID: <591030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591030
X-GitHub-Login: northshaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`configurePhase` used to wire up dependencies by spawning a couple of `ln` and `cat` processes for every transitive dependency. On Darwin, process spawns really add up, for example a crate with a few hundred transitive deps burned around 8 seconds in `configurePhase` before `rustc` even started (and closer to 20s under Rosetta), and every crate in the graph has that same cost across its closure.

Instead, this collects the `.rlib`/`.so`/`.dylib` paths and `lib/link` files into arrays so we only run `ln -s -f` and `cat` once per 256 paths. That drops `configurePhase` for that crate from roughly 8s down to ~0.25s on `aarch64-darwin`.

## Timing

`nix build --rebuild` of crates from `tests.buildRustCrate` on `aarch64-darwin`, median of 5 runs. `configurePhase` is timed from its phase header to the next one; "total" is the whole rebuild.

| Crate | Dependencies | `configurePhase` before | after | Total before | after |
|---|---|---|---|---|---|
| `linkAgainstRlibCrate` | 1 | 57 ms | 49 ms | 1.24 s | 1.17 s |
| `rcgen` (`rcgenTest`) | 8 | 149 ms | 49 ms | 3.37 s | 3.25 s |
| `manydeps` (`manyDependencies`) | 257 | 4.19 s | 135 ms | 5.28 s | 1.25 s |
| `manydepsbin` (`manyDependencies`) | 258 | 4.38 s | 120 ms | 5.69 s | 1.41 s |

## Why 256

Passing every path to a single `ln` or `cat` would eventually hit `ARG_MAX`, the kernel limit on the combined size of a process's arguments and environment (1 MiB on Darwin, 2 MiB by default on Linux). Dependency paths are usually under 200 bytes, so a batch of 256 is around 50 KiB, which leaves plenty of room for the environment while still cutting process spawns 256-fold. Going bigger saves almost nothing: with 420 dependencies, batches of 256 were only ~17 ms slower than one call with every path. If `ln` or `cat` ever fails with `Argument list too long` (`E2BIG`), lower `dependencyBatchSize` in `configure-crate.nix`.

I also tried piping through `xargs`, which sizes batches automatically, but GNU `xargs` alone takes ~30 ms to start on Darwin, which gave back most of the win for small crates.

## Behavior

* Symlinks stay the same. Libs are keyed by filename, so if two deps have the same file name, the later one still wins just like before.
* Link files still get concatenated in the same order, so `link`, `link.final`, and `link.build` are unchanged.
* Unmatched globs no longer leave broken `*.so`/`*.dylib` symlinks sitting in `target/deps`.

The new `manyDependencies` test builds a crate with 257 dependencies, so linking takes two batches, and fails if any batch is dropped. Only `buildRustCrate`'s own tests rebuild in nixpkgs. Written with help from Claude Code (per the `Assisted-by` trailer), then reviewed and tested by me.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591030
base-commit: 8be29957621dac3b4e260913a3ead3836156bdcb
