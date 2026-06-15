From: "vv-m8ke" <vv-m8ke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?qemu:_HVF_aborts_at_vcpu_init_on_Apple_Silicon_=E2=80=94_nixpkg?= =?utf-8?q?s_builds_qemu_11.0_against_apple-sdk_14.4,_too_old_for_its_SME2?= =?utf-8?q?-over-HVF_code?=
Date: Mon, 15 Jun 2026 17:29:23 +0000
Message-ID: <532038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532038
X-GitHub-Login: vv-m8ke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The nixpkgs build of qemu 11.0.x (tested 11.0.0 and the official 11.0.1) aborts
immediately at vcpu init when started with `-accel hvf`:
```
ERROR:../target/arm/hvf/sysreg.c.inc:149:hvf_arch_init_vcpu:
  assertion failed: (HV_SYS_REG_SMCR_EL1 == KVMID_TO_HVF(KVMID_AA64_SYS_REG64(3, 0, 1, 2, 6)))
Bail out! ...
```
Reading the qemu source (below) attributes this to qemu being built against an SDK older
than the one its SME2-over-HVF code requires; nixpkgs builds qemu against the stdenv
default `apple-sdk` (14.4). Rebuilding qemu against `apple-sdk_15` resolves it (evidence
below).

**Likely blast radius (inferred from the source — see Root cause; flagged because it
changes the priority):** the failing `g_assert` sweep is gated only on
`__builtin_available(macOS 15.2, *)` and sits *outside* the `hvf_arm_sme2_supported()`
guard. If that reading is right, this affects **every Apple Silicon Mac (M1–M4 included),
not just SME-capable/new hardware, on macOS ≥ 15.2** (shipped Dec 2024) running nixpkgs'
qemu 11.0 — i.e. essentially all current Apple Silicon users of HVF, not a new-hardware
edge case. The metadata below says "M5 Pro / macOS 26.4" only because that's the single
machine I had to test on; the breadth is inference, the abort itself is observed.

## Tested configuration (what I actually reproduced)

I have reproduced this on **one** machine — Apple **M5 Pro**, macOS **26.4** (build
25E246), Darwin 25.4.0 arm64 — with two qemu builds:

- qemu **11.0.0** from `nixpkgs-unstable` @ `9eac87a` (2026-06-14), default `apple-sdk` 14.4.
- qemu **11.0.1** from the current **nixpkgs master** channel (default `apple-sdk` still
  14.4; note this is the nixpkgs packaging of qemu 11.0.1, not qemu's own git master) — this one
  **substituted directly from `cache.nixos.org`** (i.e. the official Hydra-built binary, not
  a local build), so it's the exact artifact a normal user gets. Same abort.

I have **not** tested other chips (M1–M4), other macOS versions, or non-nixpkgs qemu
builds. Where this issue reasons beyond that, it is labelled as inference from the source
or git history, not as something I observed.

## Steps to reproduce

No guest/image needed — the abort is at vcpu creation, before any guest code:
```console
$ qemu=$(nix build --no-link --print-out-paths nixpkgs#qemu)/bin/qemu-system-aarch64
$ "$qemu" -accel hvf -cpu host -M virt -display none -S -monitor none -serial none
ERROR:../target/arm/hvf/sysreg.c.inc:149:hvf_arch_init_vcpu: assertion failed:
  (HV_SYS_REG_SMCR_EL1 == KVMID_TO_HVF(KVMID_AA64_SYS_REG64(3, 0, 1, 2, 6)))
[1]    abort
```
## Expected behavior

qemu initializes the HVF vcpu and runs (it should freeze at `-S`, not abort).

## Root cause (from reading the qemu 11.0.0 source)

qemu 11.0 added SME2-over-HVF support. The SME2 system registers are declared
`API_AVAILABLE(macos(15.2))`, and qemu verifies their register mapping **at runtime** when
the host OS is ≥ 15.2 (`target/arm/hvf/hvf.c`, `hvf_arch_init_vcpu`):
```c
if (__builtin_available(macOS 15.2, *)) {
    if (hvf_arm_sme2_supported()) {
        sregs_match_len += ARRAY_SIZE(hvf_sreg_list_sme2) + 1;
    }
#define DEF_SYSREG_15_02(HVF_ID, ...) \
    g_assert(HVF_ID == KVMID_TO_HVF(KVMID_AA64_SYS_REG64(__VA_ARGS__)));
#define DEF_SYSREG(...)
#include "sysreg.c.inc"
    ...
}
```
`HV_SYS_REG_SMCR_EL1` and the other `DEF_SYSREG_15_02` values come from the SDK headers.
Built against an SDK whose values don't match the architectural encodings qemu asserts,
the `g_assert` fails. Two things I want to be explicit are **inferences from this code, not
things I tested**:

- The check is gated on `__builtin_available(macOS 15.2, *)` (runtime OS version), and the
  `g_assert` expansion sits *outside* the `hvf_arm_sme2_supported()` `if` — so it reads as
  affecting any Apple Silicon Mac on macOS ≥ 15.2, regardless of SME hardware. I only
  reproduced on M5 Pro / macOS 26.4.
- I'd expect qemu built against the current Xcode SDK (Homebrew, UTM, etc.) to be immune,
  since they wouldn't carry the stale value — but I did not test any non-nixpkgs build.

## Why it likely regressed (from git history)

This looks like a recurrence of a previously-fixed sync point between qemu's HVF feature
adoption and nixpkgs' qemu SDK floor (dates/commits are from the package history, not
something I re-verified beyond reading the log):

| When | Change | Effect |
| --- | --- | --- |
| 2024-12 | #367606 `qemu: use apple-sdk_13`, #368538 `set min version to 13` | fixed qemu 9.2's `hv_vm_config_create` (`API_AVAILABLE(macos(13))`) |
| 2025-09 | "qemu: use default SDK on Darwin (14.4)" | dropped the explicit pin — fine then, default 14.4 ≥ 13 |
| 2026-03 | qemu 10.2.2 → 11.0.0 | added the SME2-over-HVF code above |
| now | default SDK 14.4 | the `apple-sdk_15`-era register values aren't present |

## Evidence

Same qemu 11.0.0 source, rebuilt against different SDKs via
`qemu.overrideAttrs (o: { buildInputs = o.buildInputs ++ [ <sdk> ]; })`, then the
reproduction above. This is the part I directly observed:

| qemu 11.0.0 built against | What I ran | Result |
| --- | --- | --- |
| apple-sdk **14.4** (current default) | repro above | ❌ SIGABRT (the assert) |
| apple-sdk **15.5** (`apple-sdk_15`) | repro above **+** booted a full NixOS guest | ✅ vcpu init passes; guest boots to a login shell under HVF |
| apple-sdk **26.4** (`apple-sdk_26`) | repro above (vcpu-init smoke only) | ✅ vcpu init passes |

So `apple-sdk_15` (15.5) is sufficient in my testing. I did **not** test SDK versions
between 14.4 and 15.5, so I can't say 15.2 (the version the source names) is the exact
floor — only that the `apple-sdk_15` attribute works and 14.4 does not.

## Possible fix

Build qemu against `apple-sdk_15` on Darwin — the same idiom as the earlier `apple-sdk_13`
fix (#367606):
```nix
buildInputs = [ ... ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];
```
In my testing this needs **only** the SDK bump — no `darwinMinVersion` change — because the
SME2 code is `__builtin_available(macOS 15.2)`-guarded (unlike the qemu 9.2 case that also
needed #368538). The build compiled cleanly with just the line above, and the deployment
target is **unchanged**: `otool -l` on both binaries shows `minos 14.0`, with only `sdk`
moving 14.4 → 15.5:
```
stock (apple-sdk 14.4):   sdk 14.4   minos 14.0
+ apple-sdk_15:           sdk 15.5   minos 14.0
```
So this should stay backward-compatible (binary still targets macOS 14.0; SME2 path skipped
at runtime on older macOS) — with the caveat that I confirmed the *deployment target*, not a
live run on macOS < 15.2 hardware. (Rebuilds qemu, so it would go through staging.) Happy to
open a PR if this direction looks right.

## Note (separate, upstream — not blocking this)

Independently of the SDK bump, qemu arguably shouldn't hard-`g_assert`/abort here when built
against an SDK lacking these registers — degrading gracefully (skip SME2 advertisement +
warn) would be more robust. That's a separate, lower-priority QEMU upstream report; the
nixpkgs SDK bump is the actionable fix and the focus of this issue.

## Notify maintainers

@alyssais (qemu maintainer, per `qemu.meta.maintainers`). The Darwin-SDK history here is
#367606 / #368538 (apple-sdk_13) and the 2025-09 "use default SDK" change — cc whoever owns
that if appropriate.

## Metadata

- macOS 26.4 (build 25E246), Apple M5 Pro, Darwin 25.4.0 arm64
- qemu 11.0.0 (`nixpkgs-unstable` @ 9eac87a, 2026-06-14) and qemu 11.0.1 (nixpkgs master,
  official `cache.nixos.org` build) — both reproduce; default `apple-sdk` 14.4 in both
- nix 2.34.7

---

_Diagnosis and write-up prepared with AI assistance (Claude); every result above was
independently reproduced on the listed hardware/configuration before filing._

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532038
