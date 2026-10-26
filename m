From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wasmtime: Bit-packing in Cranelift compiler causes silent overflow and miscompilation
Date: Mon, 26 Oct 2026 08:27:22 +0000
Message-ID: <579127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579127
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3180)

## [CVE-2026-115889](https://tracker.security.nixos.org/suggestions/by-id/60407) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-115889))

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

**Wasmtime: Bit-packing in Cranelift compiler causes silent overflow and miscompilation**
Wasmtime is a runtime for WebAssembly. Prior to 36.0.19 and 43.0.0, the Cranelift compiler backend bit-packs SSA value indices in a way that can silently overflow in release builds when compiling a sufficiently large or specially crafted Wasm function with many SSA values. The overflow can make Cranelift reference incorrect IR values, causing arbitrary miscompilation, type confusion, and other attacker-controlled effects that may escape the Wasm sandbox on any architecture using the default Cranelift backend. This issue is fixed in versions 36.0.19 and 43.0.0.

### References

- [https://github.com/bytecodealliance/wasmtime/security/advisories/GHSA-897f-g5gm-fmxm](https://github.com/bytecodealliance/wasmtime/security/advisories/GHSA-897f-g5gm-fmxm) (`x_refsource_CONFIRM`)
- [https://github.com/bytecodealliance/wasmtime/pull/12613](https://github.com/bytecodealliance/wasmtime/pull/12613) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/pull/14818](https://github.com/bytecodealliance/wasmtime/pull/14818) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/commit/ba8f7d70caa1825b7f64fa75cd9d03f4a438dae0](https://github.com/bytecodealliance/wasmtime/commit/ba8f7d70caa1825b7f64fa75cd9d03f4a438dae0) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/commit/f517bd6e890c7c1291ab9fe05d8cc0c9f11e56aa](https://github.com/bytecodealliance/wasmtime/commit/f517bd6e890c7c1291ab9fe05d8cc0c9f11e56aa) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/releases/tag/v36.0.19](https://github.com/bytecodealliance/wasmtime/releases/tag/v36.0.19) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/releases/tag/v43.0.0](https://github.com/bytecodealliance/wasmtime/releases/tag/v43.0.0) (`x_refsource_MISC`)

## Affected packages

- `wasmtime_36` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wasmtime_36+in%3Atitle+-%3E+in%3Atitle))
  - 36.0.18@master

## Affected package maintainers

@nekowinston, @ereslibre

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579127
