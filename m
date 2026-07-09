From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wasmtime: WASI hard links bypass wasmtime-wasi's FilePerms for destination
Date: Thu, 09 Jul 2026 09:18:53 +0000
Message-ID: <539904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539904
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2127)

## [CVE-2026-58494](https://nvd.nist.gov/vuln/detail/CVE-2026-58494)

**6.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:C/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Wasmtime: WASI hard links bypass wasmtime-wasi's FilePerms for destination**
Wasmtime is a runtime for WebAssembly. Prior to 24.0.11, 36.0.12, 45.0.3, and 46.0.1, wasmtime-wasi hard-link creation and renaming check directory permissions but not matching FilePerms on source and destination preopens, allowing a WASI guest with a read-only source file capability to overwrite host files exposed as FilePerms::READ through wasip1, wasip2, or wasip3 filesystem interfaces. This issue is fixed in versions 24.0.11, 36.0.12, 45.0.3, and 46.0.1.

### References

- [https://github.com/bytecodealliance/wasmtime/security/advisories/GHSA-4ch3-9j33-3pmj](https://github.com/bytecodealliance/wasmtime/security/advisories/GHSA-4ch3-9j33-3pmj) (`x_refsource_CONFIRM`)
- [https://github.com/bytecodealliance/wasmtime/commit/5ddfd5f1ef28f2041fa07d237ad0336e167b0e0c](https://github.com/bytecodealliance/wasmtime/commit/5ddfd5f1ef28f2041fa07d237ad0336e167b0e0c) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/commit/7db94cdcf0c79cb3dfde884b534b653f2dd83367](https://github.com/bytecodealliance/wasmtime/commit/7db94cdcf0c79cb3dfde884b534b653f2dd83367) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/commit/8a250aac0962ca1364b5f16525720e9d0b39edcd](https://github.com/bytecodealliance/wasmtime/commit/8a250aac0962ca1364b5f16525720e9d0b39edcd) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/commit/d3ceb56ec35f39e02496eeb4e2d9c7f4fb964d9e](https://github.com/bytecodealliance/wasmtime/commit/d3ceb56ec35f39e02496eeb4e2d9c7f4fb964d9e) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/releases/tag/v24.0.11](https://github.com/bytecodealliance/wasmtime/releases/tag/v24.0.11) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/releases/tag/v36.0.12](https://github.com/bytecodealliance/wasmtime/releases/tag/v36.0.12) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/releases/tag/v45.0.3](https://github.com/bytecodealliance/wasmtime/releases/tag/v45.0.3) (`x_refsource_MISC`)
- [https://github.com/bytecodealliance/wasmtime/releases/tag/v46.0.1](https://github.com/bytecodealliance/wasmtime/releases/tag/v46.0.1) (`x_refsource_MISC`)

### Affected packages

- `wasmtime` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wasmtime+in%3Atitle+-%3E+in%3Atitle))
  - 44.0.1@nixos-26.05
  - 45.0.1@nixos-unstable
Affected package maintainers: cc @nekowinston, @ereslibre

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539904
