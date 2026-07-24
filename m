From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/28] wip: cudaPackages: use a role-aware component registry and support cross-compilation
Date: Fri, 24 Jul 2026 02:02:30 +0000
Message-ID: <545092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545092
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
> This PR was created with assistance from GPT 5.6 Sol, GPT 6 Astra, Opus 5, and Fable 5.1.

> [!CAUTION]
> This PR is a very rough draft.

## Description

> [!IMPORTANT]
> This description is out of date and does not describe the work done to make cross-compilation possible.

Replace the existing CUDA toolkit-root and setup hooks with a role-aware component registry integrated with `setup.sh`.

### Cause of the CMake failure

Between CMake commits `0fedf1592c23bb0386f50b4c4d7b2ade8f091a46` and `a345c0e193dc97e526b7877e0fde542b415805a5`, `FindCUDAToolkit` changed how an explicitly supplied `CUDAToolkit_ROOT` is handled.

Previously, when CMake could not find `nvcc` under `CUDAToolkit_ROOT`, it continued to search `PATH` and `CUDA_PATH`. The new implementation reports failure immediately after searching the explicit root.

CMake does search every entry in a semicolon-delimited `CUDAToolkit_ROOT`; list handling was not the problem. The Nixpkgs hook was constructing that list from the CUDA component outputs it happened to observe. For `cudnn-frontend`, the resulting entries did not include the `cuda_nvcc` output containing `bin/nvcc`. The previous CMake fallback found `nvcc` through `PATH`, masking this incomplete model.

The short “Found CUDAToolkit” list similarly represented only the marked inputs observed by the hook, not every independently packaged CUDA component.

### Previous architecture

The old implementation:

- marked CUDA outputs for inclusion in `CUDAToolkit_ROOT`;
- collected those markers using a hook propagated by `cuda_nvcc`;
- constructed `CUDAToolkit_ROOT` during `preConfigureHooks`;
- passed CMake-specific compiler flags;
- propagated CUDA dependencies through a small number of hard-coded propagation files.

This treated independently packaged CUDA components as directories belonging to one synthetic toolkit root. It was also sensitive to setup-hook ordering and required a configure phase, leaving environments such as `nix develop` incomplete unless `configurePhase` was run manually.

### New architecture

Every CUDA redistributable output now publishes versioned metadata in `nix-support/cuda-component`. Metadata identifies:

- the component and output;
- the component version;
- the compatible CUDA major/minor version;
- an optional compiler executable;
- an optional compatible host compiler.

Components opt in with `cudaPublishComponent`. Their names and versions default to `pname` and `version`, including `finalAttrs` defaults in `buildRedist`.

Each component output installs a standard setup hook which loads the collector while preserving any existing package-specific setup hook. The collector:

- registers components by their `setup.sh` dependency offsets;
- distinguishes compiler providers from headers and libraries;
- uses the role machinery shared with the compiler and bintools wrappers;
- maintains separate BUILD, HOST, and TARGET component, include, library, version, and compiler state;
- diagnoses duplicate components and incompatible CUDA versions.

Compiler components remain registered in non-build roles for runtime and JIT consumers, but only a compiler executable runnable on BUILD is selected as the active build compiler.

After `setup.sh` has visited all dependencies, the hook exports the standard variables consumed by build systems:

- `CUDACXX`
- `CUDAHOSTCXX`
- `NVCC_CCBIN`
- `CUDAToolkit_ROOT`

`CUDAToolkit_ROOT` now identifies the component which actually contains `nvcc`. Other component outputs are represented by the component registry and CUDA include/library search paths instead of pretending to be additional toolkit roots.

Because finalization happens in `setup.sh`, this also works in `nix-shell` and `nix develop` without running `configurePhase`.

The hook continues to add component include directories to `NVCC_PREPEND_FLAGS` for direct and JIT compiler invocations and preserves the existing fatbin compression behavior.

### Propagation

CUDA dependency propagation now reuses the dependency accumulator and propagation-file mappings already established by `setup.sh`. This preserves all six valid dependency-offset combinations rather than reconstructing or flattening their semantics.

Dependencies are deduplicated with Bash associative arrays and emitted deterministically using the existing `arrayUtilities` sorting helpers.

The deprecated merged `cudatoolkit` package now propagates its underlying component outputs explicitly. This avoids `symlinkJoin` collisions between their `nix-support` metadata files.

This structure follows the role-aware patterns used by `cc-wrapper`, `bintools-wrapper`, and `setup.sh`, and provides a foundation for future cross-compilation support without attempting to solve CUDA redistributable platform splitting in this change.

## Testing

Test coverage includes:

- strict and non-strict dependency environments;
- all six dependency-offset combinations;
- BUILD, HOST, and TARGET component roles;
- compiler and host-compiler selection;
- caller-provided environment overrides;
- component version conflicts and duplicate registration;
- invalid compiler metadata;
- deterministic, deduplicated propagation;
- propagation through additional development outputs;
- preservation of existing component setup hooks;
- aggregate `cudatoolkit` behavior;
- direct component metadata defaults;
- ensuring ordinary consumers are not published as components.

The following builds succeeded on `x86_64-linux` with CUDA support and capability 8.9:

- `cudaPackages.tests.component-hook` and its passthru tests
- `cudaPackages.cudnn-frontend`
- `python3Packages.torch`
- `nvidia-optical-flow-sdk`

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/545092
base-commit: 15e8c2dd91fdaa09e38201b0e87b407c1fd31c85
