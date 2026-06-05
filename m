From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sambamba: fix x86_64-darwin build (drop -flto=full LDFLAG)
Date: Fri, 05 Jun 2026 10:12:39 +0000
Message-ID: <528329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528329
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

The Hydra failure on x86_64-darwin bails at link time:

```
ld: unknown option: -flto=full
clang: error: linker command failed with exit code 1
```

The Makefile sets `LDFLAGS = -L=-flto=full`, which ldc2 forwards as `-flto=full` to whatever cc it invokes as the linker. **GCC and LLVM lld accept that flag (enables link-time optimization); Apple's `ld` does not** — `-flto=full` isn't part of its option set, so the link fails before any LTO actually happens.

The cleanest non-invasive fix is to drop LTO on darwin via `postPatch`. Cost: slightly larger binary, no IPO at link time. Aarch64-darwin is already excluded via `meta.platforms = x86_64`, so this only affects x86_64-darwin.

- Built on platform(s)
  - [x] x86_64-linux (derivation hash unchanged on linux; cache hit)
  - [ ] aarch64-linux
  - [x] x86_64-darwin (macOS 15.6.1 Sequoia, Intel Mac — `nix-build -A sambamba` lands `/nix/store/.../sambamba-1.0.1` cleanly)
  - [ ] aarch64-darwin (`meta.platforms = x86_64`)
- [x] Fits CONTRIBUTING.md

Candidate for `backport release-26.05`. Could you apply the label when reviewing?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528329
base-commit: e91830af5eb4b2394ddd405998dec32f0ef18a51
