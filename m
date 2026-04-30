From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wivrn: consider splitting NVENC support from full cudatoolkit/cudaSupport
Date: Thu, 30 Apr 2026 02:11:48 +0000
Message-ID: <514926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514926
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package: wivrn
Area: CUDA / NVIDIA / NVENC
Type: packaging improvement

## Summary

`wivrn` currently ties NVENC support to full `cudaSupport`, which also pulls in `cudaPackages.cudatoolkit`.

Would it make sense to split NVENC support from the full CUDA toolkit dependency? This would let users enable WiVRn's NVENC encoder without forcing the whole CUDA toolkit closure.

## Current behavior

In `pkgs/by-name/wi/wivrn/package.nix`, `cudaSupport` currently controls:

- `autoAddDriverRunpath`
- `WIVRN_USE_NVENC`
- `cudaPackages.cudatoolkit`
- `CUDA_TOOLKIT_ROOT_DIR`

That is understandable, but on unstable it can be painful: `pkgs.pkgsCuda.wivrn` evaluates for me, but due to cache misses a dry-run wants to build much of the CUDA 12.9 chain locally, including `cuda_nvcc`, `cuda_cudart`, `libcublas`, `libcusolver`, and `libnpp`.

## Proof of concept

I have been testing this local override:

```nix
let
  wivrnNvencNoCuda =
    (pkgs.wivrn.override { cudaSupport = false; }).overrideAttrs (old: {
      nativeBuildInputs =
        (old.nativeBuildInputs or [ ])
        ++ [ pkgs.autoAddDriverRunpath ];

      cmakeFlags = map (
        flag:
        if lib.hasPrefix "-DWIVRN_USE_NVENC:BOOL=" flag then
          "-DWIVRN_USE_NVENC:BOOL=TRUE"
        else
          flag
      ) old.cmakeFlags;
    });
in
{
  services.wivrn.package = wivrnNvencNoCuda;
}
```

This is not meant as a final patch. The `cmakeFlags` rewrite is only a local proof of concept.

The useful observation is that WiVRn's NVENC path appears to build without full `cudatoolkit`, while still relying on NVIDIA driver/NVENC/CUDA runtime libraries dynamically at runtime. It seems to get the needed build-time pieces from existing dependencies, then use `autoAddDriverRunpath` for runtime driver library discovery.

## Possible direction

Would maintainers be open to separating "enable NVENC" from "depend on the full CUDA toolkit", while preserving current defaults?

One possible shape would be to keep `cudaSupport` as the high-level compatibility option, but add more specific package options:

- `nvencSupport`: controls whether WiVRn builds the NVENC encoder
- `cudaToolkitSupport`: controls whether the package depends on `cudaPackages.cudatoolkit`

That would allow these cases:

| Configuration | Result |
| --- | --- |
| `cudaSupport = false` | current non-CUDA behavior: no NVENC and no CUDA toolkit |
| `cudaSupport = true` | current CUDA behavior: NVENC plus `cudaPackages.cudatoolkit` |
| `nvencSupport = true; cudaToolkitSupport = false` | enable NVENC without pulling the full CUDA toolkit |

## Caveat and next steps

I may be misunderstanding whether WiVRn's NVENC path has a hard build-time dependency on the CUDA toolkit in all supported configurations. If the toolkit is intentionally required for correctness, this can be closed.

I'm submitting this as a friendly feature request and proof of concept rather than a prelude to a PR. I am happy to test a cleaner package-level option if maintainers think this direction is reasonable and want to implement it.

cc maintainers listed in `pkgs/by-name/wi/wivrn/package.nix`: @ImSapphire @PassiveLemon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514926
