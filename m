From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CImg Library: Integer overflow in PNM size check bypasses memory guard (_load_pnm)
Date: Wed, 06 May 2026 07:48:49 +0000
Message-ID: <517178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517178
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42144](https://nvd.nist.gov/vuln/detail/CVE-2026-42144)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1389)

## Description

CImg Library is a C++ library for image processing. Prior to commit 4ca26bc, there is an integer overflow vulnerability in the W*H*D size computation inside _load_pnm() that can bypass the memory allocation guard. A crafted PNM/PGM/PPM file with large dimension values causes the overflow to wrap around, allocating an undersized buffer and potentially triggering a heap buffer overflow. Any application using CImg to load untrusted image files is affected. This issue has been patched via commit 4ca26bc.

## References

- [https://github.com/GreycLab/CImg/security/advisories/GHSA-4663-63fm-44gc](https://github.com/GreycLab/CImg/security/advisories/GHSA-4663-63fm-44gc) (`x_refsource_CONFIRM`)
- [https://github.com/GreycLab/CImg/issues/478](https://github.com/GreycLab/CImg/issues/478) (`x_refsource_MISC`)
- [https://github.com/GreycLab/CImg/commit/4ca26bce4d8c61fcd1507d5f9401b9fb1222c27d](https://github.com/GreycLab/CImg/commit/4ca26bce4d8c61fcd1507d5f9401b9fb1222c27d) (`x_refsource_MISC`)
- [https://github.com/GreycLab/CImg/releases/tag/v.3.7.5](https://github.com/GreycLab/CImg/releases/tag/v.3.7.5) (`x_refsource_MISC`)

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:L/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)

Affected packages
- `cimg` (3.6.3@nixos-25.11, 3.6.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517178
