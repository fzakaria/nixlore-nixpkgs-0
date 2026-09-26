From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] intel-oneapi-toolkit: fix C++ standard library headers in stdenv
Date: Sat, 26 Sep 2026 05:55:17 +0000
Message-ID: <567067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567067
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`intel-oneapi-toolkit.stdenv` cannot compile any C++ source, including SYCL. The `headers-available` and `sycl-compile` passthru tests fail on master:
```
include/sycl/access/access.hpp:14:10: fatal error: 'type_traits' file not found
```
cc-wrapper adds the libstdc++ `-cxx-isystem` paths only when the wrapped compiler sets `langCC`. The unwrapped icpx shim sets only `isClang`.

---

This replaces #567058. I accidentally force-pushed a broken commit there, so GitHub closed it. A closed pull request does not pick up further force-pushes, so it could not be reopened with the fixed commit.

Compared to #567058, this drops `gccForLibs = stdenv.cc.cc`. It came from my overlay, where it never had any effect: `wrapCCWith` goes through `callPackage`, which already fills `gccForLibs` with GCC. Removing it leaves the derivation unchanged, so the fix is `langCC = true` alone. Both Claude and I missed this; an adversarial review of #567058 by Claude Code with Opus 5.5 medium (Anthropic) caught it.

---

I have been setting the same attribute in an overlay that builds llama.cpp with the SYCL backend. This moves it into `stdenv.nix` by setting `langCC = true` on the shim.

The toolkit derivation itself is unchanged; only `intel-oneapi-toolkit.stdenv` and its tests are rebuilt.

I have also opened #567059 to add myself as a maintainer.

cc @balsoft @kilyanni

### Verification

On x86_64-linux:

| `intel-oneapi-toolkit.tests.*` | master | this PR |
|---|---|---|
| `headers-available` | fail | pass |
| `sycl-compile` | fail | pass |
| `c-compile` | pass | pass |
| `openmp-compile` | pass | pass |
| `mkl-libs` | pass | pass |
| `all-binaries-run` | fail | fail (same derivation, see below) |

`nix-build ci -A fmt.check`, `-A parse` and `-A nixpkgs-vet` pass locally.

### `all-binaries-run` fails on master

This is unrelated to this PR; the derivation is identical before and after. It fails at `gdbserver-ze`:
```
vtune/2026.2/lib64/libstdc++.so.6: version `CXXABI_1.3.15' not found (required by level-zero-1.32.0/lib/libze_loader.so.1)
```
autoPatchelf prefers shared objects inside `$out` over `buildInputs`, so every component (compiler, mkl, mpi, tbb, debugger, ...) resolves `libstdc++.so.6` to the copy bundled with vtune, which is older than what nixpkgs' level-zero needs.

Deleting `vtune/*/lib64/{,gtpin/}libstdc++.so*` and adding `lib.getLib stdenv.cc.cc` to `buildInputs` makes all passthru tests pass. I left it out because Intel validates the toolkit against the bundled libstdc++, so I consider this an upstream packaging issue. @balsoft @kilyanni, how would you like to handle it?

## AI disclosure

The fix comes from my overlay. Claude Code with Opus 5.5 medium (Anthropic) confirmed that the attribute is still needed on current master, verified in the cc-wrapper source why it is needed and explained it back to me. It also proposed confirming the fix with the existing passthru tests, ran them and the CI checks above on my machine, ported the change into `stdenv.nix`, investigated the `all-binaries-run` failure, and drafted this description. I reviewed the diff and the description in full, and ran the passthru tests and CI checks above again myself.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567067
base-commit: e9227ddbccbbbd2dc0e6ea76f0c1d94dd9aa67ec
