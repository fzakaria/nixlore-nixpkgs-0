From: "phibkro" <phibkro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cpufetch: fix x86_64-darwin build (add sysctl.c on darwin too)
Date: Fri, 05 Jun 2026 09:50:07 +0000
Message-ID: <528322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528322
X-GitHub-Login: phibkro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

The Hydra failure on x86_64-darwin (build 330211579) bails at link time:

```
Undefined symbols for architecture x86_64:
  "_get_sys_info_by_name", referenced from:
      _get_frequency_info in cpuid-XXX.o
ld: symbol(s) not found for architecture x86_64
```

**Upstream Makefile bug, already fixed on master.** `get_sys_info_by_name` is defined in `src/common/sysctl.c` and called from `src/x86/cpuid.c:979` (CPU-frequency detection via sysctl). The v1.07-tagged Makefile adds `sysctl.c` to `SOURCE` only inside the `ifeq (os, FreeBSD)` block of the x86 arch branch — Darwin x86_64 falls through without the source, so the link breaks.

Upstream master fixed this in [b1f20cf](https://github.com/Dr-Noob/cpufetch/commit/b1f20cf) (post-v1.07, no release tag yet) with semantically the same change:

```diff
-		ifeq ($(os), FreeBSD)
+		ifeq ($(os), $(filter $(os), FreeBSD Darwin))
```

This PR backports the equivalent change to the currently-pinned v1.07 as a small `.patch` file. (Either form works; I'd just bump cpufetch to the unstable post-v1.07 commit but Dr-Noob hasn't cut a release tag for it.)

```diff
-		ifeq ($(os), FreeBSD)
+		ifneq (,$(filter $(os),FreeBSD Darwin))
 			SOURCE += $(SRC_COMMON)sysctl.c
 			HEADERS += $(SRC_COMMON)sysctl.h
 		endif
```

Build now compiles `src/common/sysctl.c` and links cleanly; `cpufetch` runs on macOS 15.6.1 Sequoia and prints the Intel banner.

Fixes https://hydra.nixos.org/build/330211579

- Built on platform(s)
  - [x] x86_64-linux (derivation hash unchanged on linux; cache hit)
  - [ ] aarch64-linux
  - [x] x86_64-darwin (macOS 15.6.1 Sequoia, Intel Mac)
  - [ ] aarch64-darwin
- [x] Fits CONTRIBUTING.md

Candidate for `backport release-26.05`. Could you apply the label when reviewing?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528322
base-commit: e91830af5eb4b2394ddd405998dec32f0ef18a51
