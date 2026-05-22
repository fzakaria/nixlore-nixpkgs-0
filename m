From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: WSL2: no platform detection, no CI coverage - silent regressions go uncaught
Date: Fri, 22 May 2026 13:12:21 +0000
Message-ID: <523027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523027
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

WSL2 runs `x86_64-linux` Nix, but is not `x86_64-linux`. Packages that build and pass tests on standard Linux can segfault on WSL2, and nobody knows until users report it.

Two recent examples:
- `bun` segfaults on WSL2 → [#523047](https://github.com/NixOS/nixpkgs/issues/523047)
- `opencode` segfaults on WSL2 → [#520383](https://github.com/NixOS/nixpkgs/issues/520383)

These are silent regressions. There is no build or test signal for WSL2, so maintainers cannot catch them proactively. Downstream maintainers get bug reports for a platform they have no visibility into.

## Why this matters

Windows users depend on WSL2 to run Nix. WSL2 issues consistently get high engagement (thumbs-ups, duplicates), suggesting significant user volume. Yet nixpkgs has no infrastructure to validate WSL2 compatibility.

## Two open questions

**1. Platform detection (`isWsl2`)**

WSL2 reports as `x86_64-linux`, so packages cannot branch behavior at build time. This means:
- No way to apply WSL2-specific patches or workarounds
- No way to skip tests that are known-broken on WSL2
- The only alternative is per-package `-wsl` derivations, which is unsustainable at scale

As noted in [#520383 (comment)](https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4519431629), there is currently no mechanism to differentiate WSL2 from standard Linux. See also the discussion on package naming implications: [#520383 (comment)](https://github.com/NixOS/nixpkgs/issues/520383#issuecomment-4519579591).

Is there a path to defining WSL2 as a detectable platform (or pseudo-platform) within Nix?

**2. CI / test builds for WSL2**

Can nixpkgs add WSL2 as a test target? Even partial coverage (e.g., a subset of `pkgs.tests` or a `tests.wsl2` attrset) would catch the most impactful regressions before they reach users.

## Ask

Input from infra maintainers, platform architects, and WSL2 users on:
- Is WSL2 CI feasible? What would it take?
- Can `isWsl2` (or equivalent) be made available without fracturing `x86_64-linux`?
- Are there precedents in nixpkgs for handling "same-arch, different-kernel-behavior" platforms?

## Related

https://github.com/NixOS/nixpkgs/issues/446380

---
GitHub: https://github.com/NixOS/nixpkgs/issues/523027
