From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] lean4: add additional kernels
Date: Fri, 27 Nov 2026 10:24:50 +0000
Message-ID: <594052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594052
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Since [lean v4.35.0](https://lean-lang.org/doc/reference/latest/releases/v4.35.0/#The-Lean-Language-Reference--Release-Notes--Lean-4___35___0-_LPAR_2026-10-12_RPAR_--Highlights--Checking-Projects-with--lake-check--and--lake-comparator), lean now comes with 5 new kernels, in addition to the standard kernel.

> The release toolchain now also includes the external checkers `lean4lean` ([#15048](https://github.com/leanprover/lean4/pull/15048)), `nanoda` ([#15099](https://github.com/leanprover/lean4/pull/15099)), `con-leche` ([#15130](https://github.com/leanprover/lean4/pull/15130)) and `con-ron` ([#15153](https://github.com/leanprover/lean4/pull/15153)), together with `leanchecker-paranoid`, a version of leanchecker built with a hardened memory allocator ([#14884](https://github.com/leanprover/lean4/pull/14884)). With `--paranoid`, both commands run all of these checkers in addition to Lean's own kernel, and accept the project only if every one of them does ([#15145](https://github.com/leanprover/lean4/pull/15145)):
>
>
> ```
> lake check              # Lean's kernel, standard axioms only
> lake check --paranoid   # ...and every bundled external checker
> ```
This PR adds the missing kernels.

Implementation notes:
- `pkgs.leanPackages.lean4` is wrapped in two stages to avoid a circular dependency because two of the kernels (`lean4lean` and `con-leche`) rely on lean itself, and I packaged them with `leanPackages.buildLakePackage`. This could be avoided by injecting the sources into the build process of lean, to build them while building lean (as in the upstream build).
- bubblewrap requires a non-symlinked binary, otherwise it gives the error `bwrap: Can't mount on symlink destination`. This PR hardlinks in the individual kernels to make the copying more uniform.
- lean4lean is patched, with some of the proofs `sorry`'d away. I suspect this is because it is pinned to `lean4-nightly:nightly-2026-09-06` in the upstream repo, but is built against the current lean version (v4.35.0).

P.S. [lean-beam](https://github.com/leanprover/lean-beam) was also added in this release, but I don't use it nor have any way of testing it, so I didn't package it.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/594052
base-commit: 600e41b900fb5e99d679b111ad9e097c7ce0faf7
