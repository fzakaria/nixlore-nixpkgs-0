From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver10: init at 10.2.1
Date: Sun, 16 Aug 2026 17:26:26 +0000
Message-ID: <474177.c5308696849@nixpkgs.nixlore.dev>
In-Reply-To: <474177@nixpkgs.nixlore.dev>
References: <474177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474177#issuecomment-5308696849
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some extra multi-architecture testing on real hardware and via cross-compilation, and tightened the platform metadata as a result:

**aarch64-linux — built and run natively.** Compiled `trafficserver10` natively on a Raspberry Pi 5 (Cortex-A76) and ran the `traffic_via` installCheck on-device. Links only `libpcre2-8`, no PCRE1. I've ticked the aarch64-linux box.

**riscv64 — unsupported upstream, now excluded via `meta.badPlatforms`.** I tried both a native build (SpacemiT K1) and a cross-compile (`pkgsCross.riscv64.trafficserver10`). Both fail identically at:

```
include/tscore/ink_queue.h:177:2: error: #error "unsupported processor"
```

Traffic Server's lock-free freelist needs an ABA-safe atomic head and picks one of two strategies: a generic path when the toolchain has a lock-free 128-bit compare-and-swap (`TS_HAS_128BIT_CAS`), otherwise an arch-specific pointer-tagging layout (freelist version packed into the unused high bits of a 64-bit pointer) that upstream hand-codes only for x86_64 (48-bit VA) and aarch64 (52-bit VA). riscv64 has neither — no lock-free 128-bit CAS (so `TS_HAS_128BIT_CAS` is off; the compile reaches the `#else`) and no riscv tagging case — so it hits the `#error`. (v9 carries the same freelist code, so it would fail identically on riscv64 — I didn't build it to confirm.) Since this is upstream rather than a packaging issue, I added:

```nix
badPlatforms = lib.platforms.riscv;
```

so the package advertises the restriction instead of failing to build on RISC-V.

**Cross-compile correctness.** The cross attempt also exposed that `doInstallCheck = true` would force the `traffic_via` installCheck to run a foreign binary (needing binfmt/qemu) on cross builds. Fixed by gating it:

```nix
doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
```

Native builds are unaffected (the check still runs); cross builds now skip it cleanly.

x86_64-linux + native aarch64-linux both build green with only PCRE2 linked. Description updated with the details.
