From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dasm: fix x86_64-darwin build (bump min macOS target 10.5 -> 10.6)
Date: Fri, 05 Jun 2026 10:09:08 +0000
Message-ID: <528325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528325
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

The Hydra failure on x86_64-darwin bails at link time:
```
clang -mmacosx-version-min=10.5 main.o ... -o dasm
ld: library not found for -lgcc_s.1
```
dasm's `src/Makefile` hardcodes `CFLAGS = -mmacosx-version-min=10.5` on Darwin. **For deployment target < 10.6, clang's link spec links `libgcc_s.1.dylib` as the C++ unwinder; macOS 10.6+ uses `libSystem`'s unwinder, which is what nixpkgs's apple-sdk provides.** The 10.5 target therefore wants a library that isn't (and can't be) in the sandbox.

Bump the hardcoded min target to 10.6 via `postPatch`. 10.6 shipped in 2009, so the practical compatibility surface is unchanged.

- Built on platform(s)
  - [x] x86_64-linux (derivation hash unchanged on linux — `postPatch` is darwin-only; cache hit)
  - [ ] aarch64-linux
  - [x] x86_64-darwin (macOS 15.6.1 Sequoia, Intel Mac — builds, upstream test suite runs, lands in the store)
  - [ ] aarch64-darwin
- [x] Fits CONTRIBUTING.md

Candidate for `backport release-26.05`. Could you apply the label when reviewing?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528325
base-commit: e91830af5eb4b2394ddd405998dec32f0ef18a51
