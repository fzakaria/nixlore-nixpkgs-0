From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JWCrypto: JWE ZIP decompression bomb
Date: Wed, 08 Apr 2026 12:22:31 +0000
Message-ID: <507925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507925
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-39373](https://nvd.nist.gov/vuln/detail/CVE-2026-39373)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1004)

## Description

JWCrypto implements JWK, JWS, and JWE specifications using python-cryptography. Prior to 1.5.7, an unauthenticated attacker can exhaust server memory by sending crafted JWE tokens with ZIP compression. The existing patch for CVE-2024-28102  limits input token size to 250KB but does not validate the decompressed output size. An unauthenticated attacker can cause memory exhaustion on memory-constrained systems. A token under the 250KB input limit can decompress to approximately 100MB. This vulnerability is fixed in 1.5.7.

## References

- [https://github.com/latchset/jwcrypto/security/advisories/GHSA-fjrm-76x2-c4q4](https://github.com/latchset/jwcrypto/security/advisories/GHSA-fjrm-76x2-c4q4) (`x_refsource_CONFIRM`)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `python312Packages.jwcrypto` (1.5.6@nixos-25.11)
- `python313Packages.jwcrypto` (1.5.6@nixos-25.11, 1.5.6@nixos-unstable)
- `python314Packages.jwcrypto` (1.5.6@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507925
