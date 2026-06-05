From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lrzip: fix x86_64-darwin build (disable asm)
Date: Fri, 05 Jun 2026 09:31:32 +0000
Message-ID: <528314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528314
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

The Hydra failure on x86_64-darwin (build 330240771) bails at link time with:

```
ld: ... archive member '7zCrcOpt_asm.o' ... is not mach-o
```

nasm emits ELF object files by default and lrzip's build system doesn't pass `-f macho64`, so the resulting `.o` is unlinkable on darwin.

Falling back to the C implementation via `--disable-asm` is the simplest fix — the perf delta on this codepath is negligible, and it matches what every other non-x86 platform already does (the existing `configureFlags` line had `--disable-asm` gated on `!isx86`). Extending the gate to also exclude darwin lifts nasm out of `nativeBuildInputs` too.

Fixes https://hydra.nixos.org/build/330240771

- Built on platform(s)
  - [x] x86_64-linux (derivation hash unchanged — `useAsm` evaluates identically to `isx86` on linux; fetched from cache)
  - [ ] aarch64-linux
  - [x] x86_64-darwin (macOS 15.6.1 Sequoia, Intel Mac — `nix-build -A lrzip` lands `/nix/store/.../lrzip-0.660`; binary runs)
  - [ ] aarch64-darwin
- [x] Fits CONTRIBUTING.md

## Backport

Candidate for `backport release-26.05` — fixes a Hydra failure on the stable channel + 26.05 is the last release to support x86_64-darwin. Could you apply the label when reviewing?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528314
base-commit: ddb8b8028c8e6ff76fe7bef4d60f5f1a8963a9d2
