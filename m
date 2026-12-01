From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FontForge through 20251009 Out-of-Bounds Read via PCF Glyph-Name Offsets
Date: Tue, 01 Dec 2026 20:51:51 +0000
Message-ID: <596256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596256
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3740)

## [CVE-2026-139880](https://tracker.security.nixos.org/suggestions/by-id/80963) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-139880))

**6.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**FontForge through 20251009 Out-of-Bounds Read via PCF Glyph-Name Offsets**
FontForge through 20251009 contains an out-of-bounds read vulnerability in PcfReadEncodingsNames() in fontforge/fvimportbdf.c that allows attackers to read outside heap buffers via unchecked glyph-name offsets. Attackers can supply a crafted .pcf file with out-of-range or negative offsets or an unterminated string block to crash the application when imported through the GUI or Import() command.

### References

- https://github.com/fontforge/fontforge/pull/5958 (`issue-tracking`, `patch`)
- https://github.com/fontforge/fontforge/commit/fc1f2ba2f7a997b2d1e62beb77c849210a2af506 (`patch`)
- https://github.com/fontforge/fontforge/blob/20251009/fontforge/fvimportbdf.c#L1719-L1760 (`technical-description`)
- [VulnCheck Advisory: FontForge through 20251009 Out-of-Bounds Read via PCF Glyph-Name Offsets](https://www.vulncheck.com/advisories/fontforge-through-20251009-out-of-bounds-read-via-pcf-glyph-name-offsets) (`third-party-advisory`)

## Affected packages

- `fontforge` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fontforge+in%3Atitle))
  - 20251009@master
  - 20251009@release-26.05
  - 20251009@release-26.11
- `fontforge-gtk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fontforge-gtk+in%3Atitle))
  - 20251009@master
  - 20251009@release-26.05
  - 20251009@release-26.11
- `fontforge-fonttools` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fontforge-fonttools+in%3Atitle))
  - 20251009@master
  - 20251009@release-26.05
  - 20251009@release-26.11
- `python313Packages.fontforge` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.fontforge+in%3Atitle))
  - 20251009@master
  - 20251009@release-26.05
  - 20251009@release-26.11
- `python314Packages.fontforge` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.fontforge+in%3Atitle))
  - 20251009@master
  - 20251009@release-26.05
  - 20251009@release-26.11

## Affected package maintainers

@philiptaron, @UlyssesZh

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596256
