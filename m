From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Capstone has a NULL Pointer Dereference with 3DNow! opcodes
Date: Thu, 23 Jul 2026 19:13:48 +0000
Message-ID: <544981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544981
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2251)

## [CVE-2026-47143](https://nvd.nist.gov/vuln/detail/CVE-2026-47143)

**5.1 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Capstone has a NULL Pointer Dereference with 3DNow! opcodes**
Capstone is a disassembly framework. Versions prior to 6.0.0-Alpha8 and 5.0.8 have a NULL pointer dereference in `modRMRequired()` and `decode()` when disassembling 3DNow! opcodes (`0F 0F`) in builds compiled with `-DCAPSTONE_X86_REDUCE`, allowing a remote attacker to crash any application using the reduced X86 Capstone library by supplying a crafted input containing the 4-byte sequence `0F 0F <modrm> <imm8>`. Versions 6.0.0-Alpha8 and 5.0.8 patch the issue.

### References

- [https://github.com/capstone-engine/capstone/security/advisories/GHSA-289w-cm54-fgrm](https://github.com/capstone-engine/capstone/security/advisories/GHSA-289w-cm54-fgrm) (`x_refsource_CONFIRM`)
- [https://github.com/capstone-engine/capstone/pull/2924](https://github.com/capstone-engine/capstone/pull/2924) (`x_refsource_MISC`)
- [https://github.com/capstone-engine/capstone/commit/a0201371719b5aaa91d318ab2898843718f92d1f](https://github.com/capstone-engine/capstone/commit/a0201371719b5aaa91d318ab2898843718f92d1f) (`x_refsource_MISC`)
- [https://github.com/capstone-engine/capstone/commit/fab595205fee206f5c21be6ed8ad2eaf9225f1c7](https://github.com/capstone-engine/capstone/commit/fab595205fee206f5c21be6ed8ad2eaf9225f1c7) (`x_refsource_MISC`)

### Affected packages

- `capstone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+capstone+in%3Atitle+-%3E+in%3Atitle))
  - 5.0.7@nixos-26.05
  - 5.0.9@nixos-unstable
- `capstone_4` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+capstone_4+in%3Atitle+-%3E+in%3Atitle))
  - 4.0.2@nixos-26.05
  - 4.0.2@nixos-unstable
Affected package maintainers: cc @thoughtpolice, @risicle

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544981
