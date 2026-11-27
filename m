From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenEXR: Misaligned pointer store in HTJ2K decoder causes undefined behavior
Date: Fri, 27 Nov 2026 13:59:18 +0000
Message-ID: <594156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594156
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3692)

## [CVE-2026-133466](https://tracker.security.nixos.org/suggestions/by-id/79581) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-133466))

**7.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:L/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): High (H)

**OpenEXR: Misaligned pointer store in HTJ2K decoder causes undefined behavior**
OpenEXR is the reference implementation and specification for the EXR image format, widely used in the motion picture industry. From versions 3.4.0 through 3.4.18 and 3.5.0 through 3.5.2, decoding a crafted HT-compressed EXR chunk can cause ht_undo_impl() to write a 4-byte pixel value through a pointer that is not 4-byte aligned. This happens when the channels sum to a bytes-per-scanline stride that is not a multiple of four. This issue is fixed in versions 3.4.19 and 3.5.3.

### References

- [https://github.com/AcademySoftwareFoundation/openexr/security/advisories/GHSA-hrp4-xjp5-cq7j](https://github.com/AcademySoftwareFoundation/openexr/security/advisories/GHSA-hrp4-xjp5-cq7j) (`x_refsource_CONFIRM`)
- [https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.4.19](https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.4.19) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.5.3](https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.5.3) (`x_refsource_MISC`)

## Affected packages

- `openexr` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openexr+in%3Atitle))
  - 3.5.2@master
  - 3.4.15@release-26.05
  - 3.5.2@release-26.11

## Affected package maintainers

@paperdigits

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594156
