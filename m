From: "levonk" <levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fluidvoice: init at 1.6.11
Date: Thu, 15 Oct 2026 21:29:40 +0000
Message-ID: <574617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574617
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `fluidvoice` — an open source voice-to-text dictation app for macOS with on-device AI enhancement (GPLv3).

Upstream: https://github.com/altic-dev/FluidVoice

## Packaging notes

- Packages the signed, notarized universal release zip (`Fluid-oss-<version>.zip` from GitHub Releases) — the same artifact the Homebrew cask installs. `dontFixup` preserves the Developer ID signature.
- Installs `FluidVoice.app` to `$out/Applications` and links `$out/bin/fluidvoice` to the app binary.
- Darwin-only by design: the app depends on CoreAudio/AppKit and upstream's `Package.swift` declares `.macOS("15.0")`. `meta.platforms = lib.platforms.darwin`.
- The upstream repo also has an in-repo Nix flake (tracking issue: https://github.com/altic-dev/FluidVoice/issues/1159, PR: https://github.com/altic-dev/FluidVoice/pull/1160) which was used as the reference for this packaging.

## Checklist

- [x] package.nix follows the pkgs/by-name convention
- [x] Built locally with `nix-build -A fluidvoice` (aarch64-darwin)
- [x] Verified the built app: `codesign --verify --deep --strict result/Applications/FluidVoice.app` passes; `spctl -a -t exec -vv` reports `accepted, source=Notarized Developer ID`
- [x] Added myself as a maintainer in maintainers/maintainer-list.nix (separate commit)
- [x] Set meta.license to the correct license (gpl3Only)
- [x] Set meta.platforms to the tested platforms
- [x] Ran `nixpkgs-hammering` — no findings

## Testing

1. `nix-build -A fluidvoice` — builds on aarch64-darwin
2. `result/bin/fluidvoice` — symlink to `FluidVoice.app/Contents/MacOS/FluidVoice` exists and is executable
3. `codesign --verify --deep --strict` + `spctl` — signature intact and notarization accepted

Note: no `--version` smoke run — FluidVoice is a GUI app with no CLI flag; executing it launches the app.

## Maintainer

I have added myself to maintainers/maintainer-list.nix in a separate commit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574617
base-commit: 23f37ad88959c826b9db7a27a3cb52f2442bfd1d
