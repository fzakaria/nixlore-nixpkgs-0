From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.nvidia-cutlass-dsl-libs-base: don't add base_dsl to sys.path
Date: Wed, 14 Oct 2026 03:04:46 +0000
Message-ID: <573858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573858
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!IMPORTANT]
> The needed changes were included in https://github.com/NVIDIA/cutlass/pull/3747 but they haven't cut a release yet... so I guess we'll wait for that.

`nvidia-cutlass-dsl`'s `cutlass/base_dsl/compiler.py` runs `sys.path.append(_SCRIPT_PATH)`, which puts the DSL's internal `base_dsl/` directory on the global import path. The line dates from CUTLASS v4.0.0, when `base_dsl` was a top-level directory (`python/CuTeDSL/base_dsl/`). NVIDIA/cutlass@8825e8b moved it into the `cutlass` package and left the line in.

Every DSL module there is imported through the package: no Python file in the 4.8.0 wheels imports a `base_dsl` module by bare name, and the dynamic imports are package-qualified (`__import__(f"{__package__}.pyir_runtime")`). The append's only effect is that `base_dsl/torch.py`, `common.py`, `utils`, and the like also become importable as top-level modules. In particular, when torch isn't installed, `importlib.util.find_spec("torch")` finds `base_dsl/torch.py`.

`cutlass.operators` (#573384) checks for torch exactly that way, and then imports the DSL's `torch.py`, which fails. That's why #573384's import check currently needs torch.

This removes the append with the upstream fix, NVIDIA/cutlass#3743 (its commit, ConnorBaker/cutlass@d29ad98f). Since that isn't merged, it's vendored as `cutedsl-no-base-dsl-sys-path.patch`, generated with `git format-patch`. It's applied to the installed sources in `postInstall` with `-p3`, since the wheel installs `python/CuTeDSL/cutlass` as `nvidia_cutlass_dsl/dsl_packages/cutlass`. It also adds `passthru.tests.no-top-level-base-dsl-modules`. The test imports `cutlass.base_dsl.compiler` in an environment without torch, and asserts that no `base_dsl` directory is on `sys.path` and that `find_spec("torch")` is `None`. The package now uses `finalAttrs`, so the test follows overrides of the package.

## Testing

- `passthru.tests.no-top-level-base-dsl-modules` passes on aarch64-linux (Python 3.14 and 3.13) and x86_64-linux (Python 3.14), with the `git format-patch` patch, rebased on `master`. Without the patch, it fails with `AssertionError: base_dsl is on sys.path: […/site-packages/cutlass/base_dsl]`.
- With the earlier `fetchpatch` revision of this PR, which made the same change to `compiler.py`: on a GB10 (SM 12.1), through `nixglhost`, in a `python3.withPackages (ps: [ ps.nvidia-cutlass-dsl ])` environment:
  - `base_dsl` is no longer on `sys.path` after importing `cutlass.cute`;
  - NVIDIA's `examples/python/CuTeDSL/experimental/primitives/tutorial/01_hello_world.py` compiles and launches its kernel (`PASS tidx=1 meta_arg=10 dynamic_arg=20`, `PASS tidx=3 …`).
- Not run: `nixpkgs-review`, or larger DSL workloads.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573858
base-commit: c640b70d7b8d38ea8ed8422b5f0c5c045e5b6b52
