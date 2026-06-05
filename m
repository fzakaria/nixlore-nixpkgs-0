From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libmspub: fix x86_64-darwin link (force ICU_LIBS to include icu-uc)
Date: Fri, 05 Jun 2026 09:58:18 +0000
Message-ID: <528324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528324
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

The Hydra failure on x86_64-darwin (build 330238590) bails at link time with a long list of `_*_76` undefined symbols:

```
Undefined symbols for architecture x86_64:
  "_ucnv_close_76", "_ucnv_open_76",
  "_uloc_getCountry_76", "_uloc_getLanguage_76",
  "_uloc_getLocaleForLCID_76", "_uloc_getScript_76", …
ld: symbol(s) not found for architecture x86_64
```

`configure.ac:107` does `PKG_CHECK_MODULES([ICU], [icu-i18n])`, which sets `ICU_LIBS` to whatever `pkg-config --libs icu-i18n` returns. The shipped `icu-i18n.pc` declares `Requires.private: icu-uc`, so the resolved libs are just `-licui18n` — fine on linux where the linker auto-pulls `libicuuc` via libicui18n's NEEDED-entry chain, but **darwin's two-level namespace doesn't follow indirect dylib deps**. The symbols above all live in `libicuuc`, so the link breaks on x86_64-darwin specifically.

Force `ICU_LIBS` to include `-licuuc -licudata` explicitly via a darwin-only `preConfigure` export. `PKG_CHECK_MODULES` skips its own detection when `ICU_CFLAGS`/`ICU_LIBS` are already in the env (per autoconf docs), so this cleanly overrides the pkg-config result.

aarch64-darwin is already marked `meta.broken` for unrelated reasons, so this doesn't touch that.

Fixes https://hydra.nixos.org/build/330238590

- Built on platform(s)
  - [x] x86_64-linux (derivation hash unchanged — `preConfigure` is darwin-only; cache hit)
  - [ ] aarch64-linux
  - [x] x86_64-darwin (macOS 15.6.1 Sequoia, Intel Mac)
  - [ ] aarch64-darwin (skipped — `meta.broken` upstream for separate reasons)
- [x] Fits CONTRIBUTING.md

Candidate for `backport release-26.05`. Could you apply the label when reviewing?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528324
base-commit: e91830af5eb4b2394ddd405998dec32f0ef18a51
