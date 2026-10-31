From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.torch: fix AOTInductor packages needing an executable stack
Date: Sat, 31 Oct 2026 16:14:21 +0000
Message-ID: <581462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581462
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On x86_64-linux, `torch._inductor.aoti_load_package` fails for every model compiled with the default AOTInductor config:
```
RuntimeError: Error in dlopen: .../<hash>.wrapper.so: cannot enable executable stack as shared object requires: Invalid argument
```
AOTInductor links the model constants in from a generated assembly file (`aot_inductor.use_consts_asm_build=True`, the default) that has no `.note.GNU-stack` section. On x86_64 the linker then marks the shared library as needing an executable stack (`GNU_STACK ... RWE`), and since glibc 2.41, `dlopen` refuses such libraries. Nixpkgs has glibc 2.44. The NGC containers don't hit this because their glibc is older. aarch64-linux isn't affected, because its linker defaults to a non-executable stack.

This vendors the fix from https://github.com/pytorch/pytorch/pull/202887 (open). The fix adds the section to the assembly AOTInductor generates. The patch is the upstream commit rebased onto v2.15.0; only the line offsets differ. It also adds `passthru.tests.aotInductorCpu`, which compiles a small model ahead of time and loads it. That test fails without the patch on x86_64-linux.

This rebuilds `python3Packages.torch` and its dependents.

> This PR was prepared with Claude Code (Claude Opus 5.5): the patch, the test, this description, and the testing below. The commit has an `Assisted-by:` trailer.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

### Testing

This revision is rebased onto master, which has torch 2.15.0. On 2.15.0, I built `python3Packages.torch` with the patch (without CUDA) on x86_64-linux, and `python3Packages.torch.tests.aotInductorCpu` passes ("AOTInductor package matches eager").

Everything below ran on x86_64-linux against the previous revision, on torch 2.14.1 with the same patch:

- Built `python3Packages.torch` with the patch, both without CUDA and with `cudaSupport = true; cudaCapabilities = [ "8.9" ];`. The CUDA checks ran as a `requiredSystemFeatures = [ "cuda" ]` derivation on an RTX 4090.
- `python3Packages.torch.tests.aotInductorCpu` passes ("AOTInductor package matches eager"). The same check against unpatched torch from the base commit fails with the `dlopen` error above. `tests.compileCpu` also passes.
- I ran a reproduction (`torch.export` a `Linear`+`relu` module, `aoti_compile_and_package`, `aoti_load_package`, compare with eager) and the upstream test `test_so_does_not_need_executable_stack` from https://github.com/pytorch/pytorch/pull/202887 (applied to v2.14.1's `test/inductor/test_aot_inductor.py`) against the patched torch:

  | | default config (`use_consts_asm_build=True`) | `use_consts_asm_build=False` | upstream test |
  |---|---|---|---|
  | CPU, unpatched | `GNU_STACK ... RWE`, dlopen fails | `RW`, loads | 3 failed, 1 passed |
  | CPU, patched | `RW`, loads, matches eager | `RW`, loads | 4 passed |
  | CUDA (RTX 4090), patched | `RW`, loads, matches eager (CPU and CUDA models) | `RW`, loads | 12 passed, 4 skipped (MPS) |

- `nix-build ci -A fmt.check` passes, and so does nixpkgs-vet (`ci.nixpkgs-vet` with this commit as head and its parent as base).
- `nix-instantiate` of `python3Packages.torch` and `python3Packages.torch.tests.{aotInductorCpu,compileCpu}` with `allowAliases = false; checkMeta = true;` succeeds on x86_64-linux and aarch64-linux, with and without `cudaSupport`. `tests.aotInductorCpu` also evaluates on aarch64-darwin.

### Not tested

- On 2.15.0, only the build and `tests.aotInductorCpu` above. In particular, I didn't rerun the unpatched check, the CUDA build, the reproduction table, `fmt.check`, nixpkgs-vet, or the evaluations on other platforms.
- No aarch64-linux build of torch with this patch. On aarch64-linux I only ran the patched `torch/_inductor` Python sources over Nixpkgs' torch: the reproduction loads and the upstream test passes (4 passed), with and without the patch.
- Not built or run on aarch64-darwin. On macOS the patch changes nothing: the section is only emitted on Linux.
- No `nixpkgs-review`.
- No unpatched CUDA torch was built, so the CUDA rows only show the patched behavior.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581462
base-commit: a8b12040d6c26c3b1896772a610a198ba4a0c3bc
