From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geopy through 2.5.0 ReDoS via Point.from_string POINT_PATTERN
Date: Tue, 08 Dec 2026 14:15:36 +0000
Message-ID: <599336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599336
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3854)

## [CVE-2026-144574](https://tracker.security.nixos.org/suggestions/by-id/85241) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144574))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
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

**geopy through 2.5.0 ReDoS via Point.from_string POINT_PATTERN**
geopy through 2.5.0 contains a regular expression denial of service vulnerability in Point.from_string() that allows remote attackers to exhaust CPU by supplying crafted strings under the 256-character cap. Attackers can send short strings of digits separated by runs of spaces with a trailing non-matching character to geopy.Point() or reverse(), pinning workers for minutes per request.

### References

- https://github.com/geopy/geopy/blob/2.5.0/geopy/point.py#L14-L40 (`technical-description`)
- https://github.com/geopy/geopy/blob/2.5.0/geopy/point.py#L438-L442 (`technical-description`)
- [VulnCheck Advisory: geopy through 2.5.0 ReDoS via Point.from_string POINT_PATTERN](https://www.vulncheck.com/advisories/geopy-through-2.5.0-redos-via-point-from-string-point-pattern) (`third-party-advisory`)

## Affected packages

- `python313Packages.geopy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.geopy+in%3Atitle))
  - 2.5.0@master
  - 2.4.1@release-26.05
  - 2.5.0@release-26.11
- `python314Packages.geopy` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.geopy+in%3Atitle))
  - 2.5.0@master
  - 2.4.1@release-26.05
  - 2.5.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599336
