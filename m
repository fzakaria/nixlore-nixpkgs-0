From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PoDoFo: Double-free vulnerability in compute_hash_to_sign()
Date: Fri, 15 May 2026 14:28:58 +0000
Message-ID: <520488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520488
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-44348](https://nvd.nist.gov/vuln/detail/CVE-2026-44348)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1584)
- affected package maintainers: cc @kuflierl

## Description

PoDoFo is a C++17 PDF manipulation library. From 1.0.0 to before 1.0.4, a double-free vulnerability exists in compute_hash_to_sign() in src/podofo/private/OpenSSLInternal_Ripped.cpp. If EVP_DigestFinal fails after buf has already been freed, the Error label frees buf a second time, causing heap corruption. This vulnerability is fixed in 1.0.4.

## References

- [https://github.com/podofo/podofo/security/advisories/GHSA-8fq6-rqpv-xq72](https://github.com/podofo/podofo/security/advisories/GHSA-8fq6-rqpv-xq72) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/podofo/podofo/commit/696d765c3a71ef224d4abffe1f174fef11292d7e](https://github.com/podofo/podofo/commit/696d765c3a71ef224d4abffe1f174fef11292d7e) (`x_refsource_MISC`)

**2.5 LOW** | CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

Affected packages
- `podofo` (1.0.3@nixos-25.11, 1.1.0@nixos-unstable)
- `podofo_1_0` (1.0.3@nixos-25.11, 1.1.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/520488
