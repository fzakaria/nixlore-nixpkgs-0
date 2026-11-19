From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Poppler pdfdetach 24.03.0 through 26.11.0 Path Traversal via Embedded File Names
Date: Thu, 19 Nov 2026 11:02:12 +0000
Message-ID: <590362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590362
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3526)

## [CVE-2026-131842](https://tracker.security.nixos.org/suggestions/by-id/73484) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-131842))

**5.7 MEDIUM** | CVSS:4.0/AV:L/AC:H/AT:P/PR:N/UI:P/VC:N/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**Poppler pdfdetach 24.03.0 through 26.11.0 Path Traversal via Embedded File Names**
Poppler pdfdetach 24.03.0 through 26.11.0 contains a path traversal vulnerability in utils/pdfdetach.cc that allows attackers to write files outside the output directory by bypassing a string-prefix containment check. Attackers can craft PDFs with embedded file names containing '..' sequences or absolute paths, so -saveall or -savefile extraction creates or overwrites files with the invoking user's privileges.

### References

- https://gitlab.freedesktop.org/poppler/poppler/-/work_items/1826 (`issue-tracking`)
- https://gitlab.freedesktop.org/poppler/poppler/-/blob/poppler-26.11.0/utils/pdfdetach.cc#L221-227 (`technical-description`)
- https://gitlab.freedesktop.org/poppler/poppler/-/commit/d8e7a8a9dd4ddd642c35f5fd1538396be2a68aa9 (`technical-description`)
- [VulnCheck Advisory: Poppler pdfdetach 24.03.0 through 26.11.0 Path Traversal via Embedded File Names](https://www.vulncheck.com/advisories/poppler-pdfdetach-24.03.0-through-26.11.0-path-traversal-via-embedded-file-names) (`third-party-advisory`)

## Affected packages

- `poppler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+poppler+in%3Atitle))
  - 26.11.0@master
  - 26.11.0@release-26.05
- `poppler_gi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+poppler_gi+in%3Atitle))
  - 26.11.0@master
  - 26.11.0@release-26.05
- `poppler_min` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+poppler_min+in%3Atitle))
  - 26.11.0@master
  - 26.11.0@release-26.05
- `poppler_data` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+poppler_data+in%3Atitle))
  - 0.4.12@master
  - 0.4.12@release-26.05
- `poppler-utils` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+poppler-utils+in%3Atitle))
  - 26.11.0@master
  - 26.11.0@release-26.05
- `libsForQt5.poppler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsForQt5.poppler+in%3Atitle))
  - 26.11.0@master
  - 26.11.0@release-26.05
- `kdePackages.poppler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+kdePackages.poppler+in%3Atitle))
  - 26.11.0@master
  - 26.11.0@release-26.05
- `qt6Packages.poppler` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+qt6Packages.poppler+in%3Atitle))
  - 26.11.0@master
  - 26.11.0@release-26.05

## Affected package maintainers

@Hythera, @hesiod, @jtojnar

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590362
