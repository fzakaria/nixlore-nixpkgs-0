From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xla: keep Nix store references out of the deps archive
Date: Sun, 15 Nov 2026 20:43:28 +0000
Message-ID: <588740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588740
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #583842

`xla.deps` changed hash whenever nixpkgs bumped glibc, bash or patchelf. ofborg only appeared to succeed because it already had the old fixed-output path; a fresh build of current master fails with a hash mismatch, and the issue revision (87904c94, patchelf 0.19.2) reproduces makemake's `sha256-q3GW…` exactly.

The deps archive normalized store path hashes to `aaaa…` but kept the `name-version` suffix. Diffing archives from different revisions shows exactly two files with such references:

- `python_3_11_*/bin/python3.11`: patchelfed during the fetch by our rules_python patch, embedding `…-glibc-<version>/lib/ld-linux-x86-64.so.2`, with an ELF layout that depends on the patchelf version.
- `local_config_shell/BUILD` (rules_shell): records the `bash-interactive-<version>` path.

Changes:

- The rules_python patch keeps a pristine copy of the interpreter, and `fetchAttrs.installPhase` restores it before archiving. The build phase already re-patchelfs `python_3_*`.
- Remove `local_config_shell`, the same way the other `local_config_*` repositories are removed.
- Drop the hash normalization and reject **any** `/nix/store` reference in the archive (file contents or symlink targets), printing the offending files, so future leaks fail loudly.
- Refresh the CPU and CUDA deps hashes. The old CUDA key (12.9.1 / cuDNN 9.22.0) matched no cudaPackages set anymore, so the CUDA hash is now keyed on `cudaPackages_12_9` (12.9.2 / cuDNN 9.27.0). The default `cudaPackages` (13.5) can't be supported by this XLA revision: its pinned rules_ml_toolchain rejects CUDA newer than 13.1.
- Fix `cudaHashes.${…} or throw "msg"`, which parses as `(… or throw) "msg"` and broke evaluation whenever the manifest *did* match.
- Raise `meta.problems.unsupported-cuda-toolkit` only for CUDA builds whose final deps `outputHash` doesn't evaluate. Previously it only consulted the pinned `cudaHashes` table, so it ignored the deps `outputHash` override documented in `tests/README.md`. (Builds on #583831's `cudaSupport` guard.)
- Point `tests/eval.nix` and the `tests/README.md` CUDA commands at `cudaPackages_12_9`.

Verification:

- CPU deps: master and 87904c94 (different patchelf, glibc and bash) produce the same hash locally, `nix-build --check` reproduces it, and a fresh build on a different machine (nixbuild.net) matches as well.
- CUDA deps (`cudaPackages_12_9`): built three times (locally and on nixbuild.net) with the same hash. The archive is identical for the old 12.9.1 / cuDNN 9.22.0 manifests too.
- Full builds on nixbuild.net: CPU `xla` succeeds. CUDA `xla` with `cudaPackages_12_9` and `cudaCapabilities = [ "8.0" ]` succeeds. With the default capabilities it fails in `//xla/tests:collective_ops_ffi_kernels_cuda` for `compute_100` (`no member named 'ranges' in namespace 'cuda::std'`), a nvcc 12.9 / pinned CCCL issue on Blackwell that this PR doesn't change.
- `tests/eval.nix` passes.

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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/588740
base-commit: bfc197688c8266e13b395af5cc6e1dc75194331e
