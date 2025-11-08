From: "sliedes" <sliedes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ucx: Add `cuda_nvcc` to buildDeps if building with cuda.
Date: Sat, 08 Nov 2025 12:27:37 +0000
Message-ID: <459164.c3506501673@nixpkgs.nixlore.dev>
In-Reply-To: <459164@nixpkgs.nixlore.dev>
References: <459164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459164#issuecomment-3506501673
X-GitHub-Login: sliedes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also trying to run `nixpkgs-review pr 459164 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`, but that somehow tries to build `cuda12.8-cuda_compat-12.8.39468522`, which fails because this is x86:

```
┃ error: Cannot build '/nix/store/r7sgq2qvkhc89dfhnf6ak5kp2cbirzkm-cuda12.8-cuda_compat-12.8.39468522.drv'.
┃        Reason: builder failed with exit code 1.
┃        Output paths:
┃          /nix/store/6lnv84qhzjsdyiqli7wdw5a6v5fl108d-cuda12.8-cuda_compat-12.8.39468522
┃        Last 15 log lines:
┃        > structuredAttrs is enabled
┃        > source: sourcing buildRedistHook.bash (hostOffset=-1) (targetOffset=0)
┃        > buildRedistHookRegistration: added unpackCudaLibSubdir to postUnpackHooks
┃        > buildRedistHookRegistration: added unpackCudaPkgConfigDirs to postUnpackHooks
┃        > buildRedistHookRegistration: added patchCudaPkgConfig to prePatchHooks
┃        > buildRedistHookRegistration: added checkCudaFhsRefs to postInstallCheckHooks
┃        > buildRedistHookRegistration: added checkCudaNonEmptyOutputs to postInstallCheckHooks
┃        > buildRedistHookRegistration: added fixupPropagatedBuildOutputsForMultipleOutputs to preFixupHooks
┃        > buildRedistHookRegistration: added fixupCudaPropagatedBuildOutputsToOut to postFixupHooks
┃        > Sourcing auto-add-driver-runpath-hook
┃        > Using autoAddDriverRunpath
┃        > Sourcing fix-elf-files.sh
┃        > Sourcing mark-for-cudatoolkit-root-hook
┃        > Running phase: unpackPhase
┃        > variable $src or $srcs should point to the source
┃        For full logs, run:
┃          nix log /nix/store/r7sgq2qvkhc89dfhnf6ak5kp2cbirzkm-cuda12.8-cuda_compat-12.8.39468522.drv
```
