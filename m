From: "helgeu" <helgeu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dotnetCorePackages.sdk_10_0: Hydra build fails on aarch64-darwin (disk space exhaustion)
Date: Mon, 16 Mar 2026 16:52:39 +0000
Message-ID: <500454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500454
X-GitHub-Login: helgeu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`dotnetCorePackages.sdk_10_0` (10.0.103) has no cached binary for `aarch64-darwin` since March 8, 2026. Users attempting to build it locally are stuck compiling the entire .NET VMR from source, which takes hours and effectively hangs `nix build` / `darwin-rebuild switch`.

## Root Cause

Hydra build [#323311985](https://hydra.nixos.org/build/323311985) (March 8) fails during source extraction of `dotnet-stage0-vmr-10.0.3` with:

```
tar: dotnet-10.0.103/test: Cannot mkdir: No space left on device
tar: Exiting with failure status due to previous errors
do not know how to unpack source archive /nix/store/m1f8w9bk9cnnfv79wc5j8jsf796nb7bv-v10.0.103.tar.gz
```

The Hydra build machine runs out of disk space while extracting `v10.0.103.tar.gz`. The failure specifically occurs in the `test/Microsoft.DotNet.UnifiedBuild.Tests/` directory.

## Timeline

| Build | Date | Status |
|-------|------|--------|
| [#322283876](https://hydra.nixos.org/build/322283876) | 2026-02-24 | Succeeded (last good) |
| [#321965062](https://hydra.nixos.org/build/321965062) | 2026-02-19 | Failed |
| [#323311985](https://hydra.nixos.org/build/323311985) | 2026-03-08 | Failed (dependency failed) |

## Impact

Any nixpkgs commit after the last successful build produces a store path not in the binary cache. Users on `nixpkgs-unstable` who include `sdk_10_0` in their config cannot complete a system rebuild without a multi-hour local VMR compilation (if it even succeeds).

## Possible Fixes

1. **Hydra infra**: Allocate more disk to the aarch64-darwin builder for VMR builds
2. **Packaging**: Exclude test assets during unpack phase to reduce disk usage (the failing paths are all under `test/`)
3. **Retrigger**: If the disk issue was transient, retrigger the build

## Metadata

- Platform: `aarch64-darwin`
- Package: `dotnetCorePackages.sdk_10_0` → `dotnet-sdk-wrapped-10.0.103` → `dotnet-vmr-10.0.3`
- Hydra job: https://hydra.nixos.org/job/nixpkgs/trunk/dotnetCorePackages.sdk_10_0.aarch64-darwin

cc @corngood @JamieMagee

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500454
