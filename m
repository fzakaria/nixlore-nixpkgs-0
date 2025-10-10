From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive: fix ls-R reproducibility by sorting file listings
Date: Fri, 10 Oct 2025 23:15:09 +0000
Message-ID: <450834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450834
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Fixes #450461 by ensuring bit-by-bit reproducible builds for TeX Live packages.

## Problem

Building TeX Live packages multiple times produced different results due to non-deterministic ordering in the `ls-R` database files (located in `/share/texmf-var/ls-R`). These files are used by Kpathsea for fast file lookups, and their content varied between builds depending on filesystem ordering.

This made it difficult to:
- Detect CI breaches  
- Reproduce builds reliably
- Benefit from content-addressed storage systems

## Solution

The `mktexlsr.pl` script includes a `--sort` flag that ensures deterministic, alphabetically-sorted output. This PR adds the `--sort` flag to all three `mktexlsr` invocations in the TeX Live build process:

1. When generating the texmfdist ls-R database (`build-tex-env.nix`)
2. Initial mktexlsr run for TEXMFSYSVAR and TEXMFSYSCONFIG (`build-tex-env.sh`)
3. Re-run after updmap-sys updates (`build-tex-env.sh`)

## Changes

- `pkgs/tools/typesetting/tex/texlive/build-tex-env.nix`: Add `--sort` flag to mktexlsr call
- `pkgs/tools/typesetting/tex/texlive/build-tex-env.sh`: Add `--sort` flag to both mktexlsr calls

## Upstream Reference

This fix is based on the Debian reproducible builds effort documented in [Debian Bug #1003449](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1003449), which addressed the same reproducibility issue in TeX Live.

## Testing

The fix has been tested by building `texlive.combined.scheme-infraonly`. The `--sort` flag is a standard option in `mktexlsr.pl` and has been used successfully in Debian for reproducible builds.

## Impact

This change only affects the ordering of entries in the generated `ls-R` files. The functionality remains identical, but builds will now be reproducible across different filesystems and build environments.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/450834
base-commit: e36a463deb98fefa418b7ea0893968f30525ac21
