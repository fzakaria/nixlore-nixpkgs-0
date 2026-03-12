From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] dotnetCorePackages: add .NET 10 Android workload
Date: Thu, 12 Mar 2026 13:55:21 +0000
Message-ID: <499272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499272
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Added `dotnetCorePackages.androidWorkload_10_0`
- Patched bundled Android workload ELF binaries for NixOS with `autoPatchelfHook`
- Adjusted `dotnetCorePackages.combinePackages` so combined SDK outputs contain real workload metadata and do not retain `userlocal` workload markers

## Why

On NixOS, installing the .NET 10 Android workload via `dotnet workload install` leaves bundled binaries such as `llc` unusable because they are not patched for the NixOS runtime linker.

This packages the .NET 10 Android workload in nixpkgs and makes it usable through `combinePackages` with `sdk_10_0`, so Android projects can build on NixOS without relying on mutable user-local workload installation.

## Notes

- This packages the upstream workload packs as MIT-licensed binaries from NuGet and marks source provenance accordingly.
- This change covers the `android` workload for .NET 10. It does not package `maui-android`.
- We are not running Microsoft’s workload installer inside the derivation. Instead, the manifest and metadata/workloads/... layout that the SDK expects is reconstructed manually. That is based on observed SDK behavior and installed workload state, not on an officially documented packaging interface.
- In combine-packages.nix:43. The `cp -Lr` plus deleting `*/userlocal` markers is there because the normal combined SDK output leaves workload resolution in a bad state for Nix store packages. The immediate cause: the workload resolver treats those markers as user-local/install-state semantics that do not fit a combined immutable SDK. I do not know  whether this is the best long-term upstream abstraction or just the least invasive fix.

## Testing

Built directly from this tree:

- `nix-build -A dotnetCorePackages.androidWorkload_10_0`
- `nix-build -E 'let pkgs = import ./. {}; in pkgs.dotnetCorePackages.combinePackages [ pkgs.dotnetCorePackages.sdk_10_0 pkgs.dotnetCorePackages.androidWorkload_10_0 ]'`

Functional validation on NixOS:

- `dotnet workload list` shows `android`
- `net10.0-android` restore succeeds with a clean `HOME`
- Built, installed, and launched a minimal `net10.0-android` app on a physical Android device
- Verified the workload `llc` binary runs on NixOS instead of failing with the loader error


## Group of interest

@corngood @mdarocha @kuznero

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499272
base-commit: 352540d3d45c61a197b26109bbdbb6ae55218828
