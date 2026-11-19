From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Poppler 21.01.0 through 26.11.0 TOCTOU Race Condition in signDocument()
Date: Thu, 19 Nov 2026 11:03:17 +0000
Message-ID: <590367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590367
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3529)

## [CVE-2026-131845](https://tracker.security.nixos.org/suggestions/by-id/73603) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-131845))

**4.1 MEDIUM** | CVSS:4.0/AV:L/AC:H/AT:P/PR:L/UI:P/VC:N/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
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
- Modified Privileges Required (MPR): Low (L)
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

**Poppler 21.01.0 through 26.11.0 TOCTOU Race Condition in signDocument()**
Poppler 21.01.0 through 26.11.0 contains a time-of-check time-of-use race condition in FormWidgetSignature::signDocument() that allows local attackers to obtain valid signatures over altered content. Attackers with write access to the output file or directory can overwrite or swap the PDF between writing and hashing, causing the signer's key to sign attacker-controlled content.

### References

- https://gitlab.freedesktop.org/poppler/poppler/-/work_items/1854 (`issue-tracking`)
- https://gitlab.freedesktop.org/poppler/poppler/-/blob/poppler-26.11.0/poppler/Form.cc#L655-L704 (`technical-description`)
- [VulnCheck Advisory: Poppler 21.01.0 through 26.11.0 TOCTOU Race Condition in signDocument()](https://www.vulncheck.com/advisories/poppler-21.01.0-through-26.11.0-toctou-race-condition-in-signdocument) (`third-party-advisory`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/590367
