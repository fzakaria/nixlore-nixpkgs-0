From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cuda_compat
Date: Tue, 17 Feb 2026 15:07:05 +0000
Message-ID: <491419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491419
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Use my monster deep learning flake, on any nvidia based device
```nix
{
  description = "Combined Hardware DevShell";

  inputs = {
    nixpkgs.url = "github:cachix/devenv-nixpkgs/rolling";
    systems.url = "github:nix-systems/default";
    devenv.url = "github:cachix/devenv";
    devenv.inputs.nixpkgs.follows = "nixpkgs";

  };

  nixConfig = {
    extra-substituters = [
      "https://devenv.cachix.org"
      "https://cache.nixos-cuda.org"
    ];
    extra-trusted-public-keys = [
      "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw="
      "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M="
    ];
  };

  outputs =
    {
      self,
      nixpkgs,
      devenv,
      systems,
      ...
    }@inputs:
    let
      forEachSystem = nixpkgs.lib.genAttrs (import systems);
    in
    {
      devShells = forEachSystem (
        system:
        let
          pkgs = import nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
          lib = pkgs.lib;

          hasCuda = builtins.pathExists /dev/nvidiactl;
          hasRocm = builtins.pathExists /dev/kfd;

          cuda = pkgs.cudaPackages_13_0;
          rocm = pkgs.rocmPackages;

          gpuPkgs =
            if hasCuda then
              [
                cuda.cudatoolkit
                cuda.cuda_nvcc
                cuda.cudnn
                cuda.libcublas
                cuda.nccl

              ]
            else if hasRocm then
              [
                rocm.clr
                rocm.rocblas
                rocm.rocm-smi
              ]
            else
              [ ];

          gpuHook =
            if hasCuda then
              ''
                export CUDA_PATH=${cuda.cudatoolkit}
                export CUDA_HOME=${cuda.cudatoolkit}

                export LD_LIBRARY_PATH="/run/opengl-driver/lib:${cuda.nccl}/lib:${cuda.cudatoolkit}/lib:${pkgs.ncurses5}/lib:$LD_LIBRARY_PATH"
                export CPATH="${cuda.nccl}/include:${cuda.cudatoolkit}/include:$CPATH"
                export LIBRARY_PATH="${cuda.nccl}/lib:${cuda.cudatoolkit}/lib:$LIBRARY_PATH"

              ''
            else if hasRocm then
              ''
                export HIP_PATH=${rocm.clr}
                export ROCM_PATH=${rocm.clr}

                export EXTRA_LDFLAGS="-L${rocm.clr}/lib"
                export EXTRA_CCFLAGS="-I${rocm.clr}/include"
                export LD_LIBRARY_PATH="${rocm.clr}/lib:${pkgs.ncurses5}/lib:$LD_LIBRARY_PATH"

                # Helps if the device is either not supported or not found.
                # export HSA_OVERRIDE_GFX_VERSION=10.3.0 
              ''

            else
              "";

        in
        {
          default = devenv.lib.mkShell {
            inherit inputs pkgs;
            modules = [
              {
                languages.rust = {
                  enable = true;
                  # channel = "stable";
                  mold.enable = true;
                };

                # https://devenv.sh/reference/options/
                packages =
                  with pkgs;
                  [
                    just
                    openssl
                    rsync
                    singularity

                  ]
                  ++ gpuPkgs;

                enterShell = ''
                  ${gpuHook}
                  echo Welcome! Please see the README.md for instructions.
                  echo
                '';

                env = {
                  LD_LIBRARY_PATH = lib.makeLibraryPath (
                    with pkgs;
                    [
                      libGL
                      vulkan-loader # requires VK_EXT_shader_64bit_indexing
                    ]
                  );
                  APPTAINER_TMPDIR = "/home/tmp/";
                  RUST_LOG = "info";
                  SINGULARITY_TMPDIR = "/home/tmp/";
                };

              }
            ];
          };
        }
      );
    };
}
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
structuredAttrs is enabled
source: sourcing buildRedistHook.bash (hostOffset=-1) (targetOffset=0)
buildRedistHookRegistration: added unpackCudaLibSubdir to postUnpackHooks
buildRedistHookRegistration: added unpackCudaPkgConfigDirs to postUnpackHooks
buildRedistHookRegistration: added patchCudaPkgConfig to prePatchHooks
buildRedistHookRegistration: added checkCudaFhsRefs to postInstallCheckHooks
buildRedistHookRegistration: added checkCudaNonEmptyOutputs to postInstallCheckHooks
buildRedistHookRegistration: added fixupPropagatedBuildOutputsForMultipleOutputs to preFixupHooks
buildRedistHookRegistration: added fixupCudaPropagatedBuildOutputsToOut to postFixupHooks
buildRedistHookRegistration: added checkCudaHasStubsIffIncludeRemoveStubsFromRunpathHook to postFixupHooks
Sourcing auto-add-driver-runpath-hook
Using autoAddDriverRunpath
Sourcing fix-elf-files.sh
Sourcing mark-for-cudatoolkit-root-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
variable $src or $srcs should point to the source
```

### Additional context

```
error: Cannot build '/nix/store/xsbhy4y1smnggfic1ni95y8sir28zrz7-cuda13.0-cuda_compat-0-unsupported.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/3j4pf6sivqmq88mbn93rfmyi1pwxjdhw-cuda13.0-cuda_compat-0-unsupported
       Last 16 log lines:
       > structuredAttrs is enabled
       > source: sourcing buildRedistHook.bash (hostOffset=-1) (targetOffset=0)
       > buildRedistHookRegistration: added unpackCudaLibSubdir to postUnpackHooks
       > buildRedistHookRegistration: added unpackCudaPkgConfigDirs to postUnpackHooks
       > buildRedistHookRegistration: added patchCudaPkgConfig to prePatchHooks
       > buildRedistHookRegistration: added checkCudaFhsRefs to postInstallCheckHooks
       > buildRedistHookRegistration: added checkCudaNonEmptyOutputs to postInstallCheckHooks
       > buildRedistHookRegistration: added fixupPropagatedBuildOutputsForMultipleOutputs to preFixupHooks
       > buildRedistHookRegistration: added fixupCudaPropagatedBuildOutputsToOut to postFixupHooks
       > buildRedistHookRegistration: added checkCudaHasStubsIffIncludeRemoveStubsFromRunpathHook to postFixupHooks
       > Sourcing auto-add-driver-runpath-hook
       > Using autoAddDriverRunpath
       > Sourcing fix-elf-files.sh
       > Sourcing mark-for-cudatoolkit-root-hook
       > Running phase: unpackPhase
       > variable $src or $srcs should point to the source
       For full logs, run:
         nix log /nix/store/xsbhy4y1smnggfic1ni95y8sir28zrz7-cuda13.0-cuda_compat-0-unsupported.drv
error: Cannot build '/nix/store/x6z2fh79v1l3ym3f5sqcc9s8q12bvajv-auto-add-cuda-compat-runpath-hook.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qmxmv533fq5pgpsx4c2baq92443qn2l9-auto-add-cuda-compat-runpath-hook
error: Cannot build '/nix/store/y90b7yg0jcdkzip8pkncbvmsdb3dn284-cuda13.0-cuda_cudart-13.0.96.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9sasaz2wfdywxcqisyrmdwmdzz7k0xd0-cuda13.0-cuda_cudart-13.0.96
error: Cannot build '/nix/store/8dv40112nqb4dz9frbwwbzcp1inhm8zr-cuda-merged-13.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k980cb5c066f3d7l4l8npkjvcb1n04gv-cuda-merged-13.0
[1/0/13 built (1 failed), 5/0/8 copied (207.4/378.2 MiB), 46.0/74.3 MiB DL] building process-compose.yamldirenv: ([/nix/store/yl1iw5jxnyffxwgcajbng1m1wbah6qxw-direnv-2.37.1/bin/direnv export bash]) is taking a while to execute. Use CTRL-C to give up.
error: Cannot build '/nix/store/widk9zlh2mnwfyyzsw0qr1paq5pksndd-devenv-shell-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b1vgyh9nffk1kyj94m61idjn1ac4yhjp-devenv-shell-env
```

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 25.11 (Xantusia), 25.11.20260112.1327e79`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/66jnlvlhlm9pyyn6dcb89zwgwyans2f5-source`

```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/491419
