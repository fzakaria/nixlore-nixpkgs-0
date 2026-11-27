From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libical before 4.0.7 Denial of Service via icalparser_clean() Nesting Level
Date: Fri, 27 Nov 2026 14:01:36 +0000
Message-ID: <594183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594183
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3718)

## [CVE-2026-136199](https://tracker.security.nixos.org/suggestions/by-id/78737) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-136199))

**5.7 MEDIUM** | CVSS:4.0/AV:L/AC:H/AT:P/PR:N/UI:P/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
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

**libical before 4.0.7 Denial of Service via icalparser_clean() Nesting Level**
libical before 4.0.7 contains a denial of service vulnerability because icalparser_clean() does not reset the parser nesting level when reusing an icalparser. Attackers can submit a single malformed calendar with unclosed or mismatched BEGIN/END lines, causing later calendars to be silently dropped and memory to grow unbounded.

### References

- https://github.com/libical/libical/issues/1442 (`issue-tracking`)
- https://github.com/libical/libical/commit/3b537b37f2b3ead5284453b9b69d1617d8224cdf (`patch`)
- [libical v4.0.7 Release Notes](https://github.com/libical/libical/releases/tag/v4.0.7) (`release-notes`)
- https://github.com/libical/libical/blob/v4.0.6/src/libical/icalparser.c#L1169-L1198 (`technical-description`)
- https://github.com/libical/libical/blob/v4.0.6/src/libical/icalparser.c#L798-L812 (`technical-description`)
- [VulnCheck Advisory: libical before 4.0.7 Denial of Service via icalparser_clean() Nesting Level](https://www.vulncheck.com/advisories/libical-before-4.0.7-denial-of-service-via-icalparser-clean-nesting-level) (`third-party-advisory`)

## Affected packages

- `libical` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libical+in%3Atitle))
  - 3.0.20@master
  - 3.0.20@release-26.05
  - 3.0.20@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594183
