From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wasmtime: Cranelift backend on aarch64 can jump to incorrect target on large Wasm `br_table` instruction
Date: Mon, 26 Oct 2026 08:27:20 +0000
Message-ID: <579126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579126
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3179)

## [CVE-2026-115893](https://tracker.security.nixos.org/suggestions/by-id/60423) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115893))

**9.9 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Wasmtime: Cranelift backend on aarch64 can jump to incorrect target on large Wasm `br_table` instruction**
Wasmtime is a runtime for WebAssembly. Prior to 36.0.19, 48.0.7, and 49.0.4, the Cranelift compiler backend on aarch64 can compile a Wasm br_table instruction with more than approximately 256,000 targets so that it has an incorrect conditional branch target. The branch can then jump to arbitrary other code at a user-controlled offset, allowing a user-controlled Wasm module to escape the sandbox on aarch64 engines using the default Cranelift backend. This issue is fixed in versions 36.0.19, 48.0.7, and 49.0.4.

### References

- [https://github.com/bytecodealliance/wasmtime/security/advisories/GHSA-mghf-wjfp-p5xm](https://github.com/bytecodealliance/wasmtime/security/advisories/GHSA-mghf-wjfp-p5xm) (`x_refsource_CONFIRM`)
- [https://github.com/bytecodealliance/wasmtime/pull/14818](https://github.com/bytecodealliance/wasmtime/pull/14818) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/pull/14819](https://github.com/bytecodealliance/wasmtime/pull/14819) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/pull/14820](https://github.com/bytecodealliance/wasmtime/pull/14820) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/pull/14826](https://github.com/bytecodealliance/wasmtime/pull/14826) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/commit/222ff3a65dab9aa7011f8c246937751a0bac5abd](https://github.com/bytecodealliance/wasmtime/commit/222ff3a65dab9aa7011f8c246937751a0bac5abd) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/commit/994549891c8a706cb4f2809f9d17b9f67b31e618](https://github.com/bytecodealliance/wasmtime/commit/994549891c8a706cb4f2809f9d17b9f67b31e618) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/commit/e61df1b454be9313d61a5f8de07722a421139bbe](https://github.com/bytecodealliance/wasmtime/commit/e61df1b454be9313d61a5f8de07722a421139bbe) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/commit/f517bd6e890c7c1291ab9fe05d8cc0c9f11e56aa](https://github.com/bytecodealliance/wasmtime/commit/f517bd6e890c7c1291ab9fe05d8cc0c9f11e56aa) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/releases/tag/v36.0.19](https://github.com/bytecodealliance/wasmtime/releases/tag/v36.0.19) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/releases/tag/v48.0.7](https://github.com/bytecodealliance/wasmtime/releases/tag/v48.0.7) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/releases/tag/v49.0.4](https://github.com/bytecodealliance/wasmtime/releases/tag/v49.0.4) (`x_refsource_MISC`)

## Affected packages

- `wasmtime` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wasmtime+in%3Atitle+-%3E+in%3Atitle))
  - 49.0.2@master
  - 45.0.2@release-26.05
- `wasmtime_36` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wasmtime_36+in%3Atitle+-%3E+in%3Atitle))
  - 36.0.18@master

## Affected package maintainers

@nekowinston, @ereslibre

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579126
