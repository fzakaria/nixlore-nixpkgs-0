From: "palontologist" <palontologist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix-native linux-tkg patch/preset integration for gaming/performance kernels
Date: Thu, 03 Dec 2026 04:47:58 +0000
Message-ID: <596912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596912
X-GitHub-Login: palontologist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

I'm proposing a Nix-native way to make linux-tkg's curated gaming/desktop performance patchsets easier to use on NixOS.

## Context

- linux-tkg: https://github.com/Frogging-Family/linux-tkg
- nixpkgs request (auto-closed): #287189
- linux-tkg discussion (Nix-native consumption proposal): https://github.com/Frogging-Family/linux-tkg/discussions/1281
- External MVP flake I started: `nix-tkg` (resolves linux-tkg patches by kernel major.minor, exposes small presets like `bore`/`eevdf-tkg`, and a minimal NixOS module)

## Problem

linux-tkg provides valuable gaming/perf presets (BORE/EEVDF-related patches, glitched patchsets, config tuning), but it is distributed as an imperative build workflow (`customization.cfg` + install scripts/PKGBUILD). That doesn't fit NixOS' declarative/reproducible model, and there is currently no nixpkgs package or NixOS-native integration.

## Why relevant to nixpkgs/NixOS

NixOS users already use tuned kernels like `linux_zen`, `linux_xanmod`, `linux_lqx`, and sched-ext/scx. linux-tkg adds a curated preset matrix that many gaming/desktop users want, but manually translating its patch selection into `boot.kernelPatches`/`structuredExtraConfig` is fragile and version-sensitive.

## Possible contribution paths

I'd like maintainer guidance on which path is acceptable:

1. **External flake only (preferred to start):** keep `nix-tkg` outside nixpkgs, with CI/Cachix and tested kernel/preset matrix; possibly document the pattern in NixOS docs.
2. **Nixpkgs kernel variant:** add a `linux_tkg`/preset-based kernel package if there is a committed maintainer and acceptable scope/cache cost.
3. **Small nixpkgs helpers/docs:** add documentation or small reusable helpers for declaratively consuming third-party kernel patchsets/presets, without vendoring linux-tkg's full workflow.

## MVP details (external)

- Pins linux-tkg as input
- Resolves patch files from `linux-tkg-patches/<major.minor>/`
- Exposes presets as Nix-native `kernelPatches` + `structuredExtraConfig`
- Minimal NixOS module: `boot.nixTkg.enable/preset/kernelPackage`
- Conservative MVP; no full `customization.cfg` parity

## Questions

- Is a linux-tkg-derived kernel/preset package in scope for nixpkgs, or better kept as an external flake?
- If external is preferred, is there interest in docs/patterns for third-party kernel patchsets in nixpkgs/NixOS manuals?
- Any concerns with patch licensing/maintenance expectations? (linux-tkg discussion #887 notes most patches GPL-2.0, Project C GPL-3.0.)

I'd be happy to contribute the scoped piece maintainers prefer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596912
