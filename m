From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PAPPL through 1.4.13 Divide-by-Zero DoS via papplJobFilterImage
Date: Tue, 08 Dec 2026 14:14:22 +0000
Message-ID: <599323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599323
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3842)

## [CVE-2026-144437](https://tracker.security.nixos.org/suggestions/by-id/84017) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144437))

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

**PAPPL through 1.4.13 Divide-by-Zero DoS via papplJobFilterImage**
PAPPL through 1.4.13 contains a divide-by-zero vulnerability in papplJobFilterImage() in pappl/job-filter.c that allows unauthenticated remote attackers to crash the printer application. Attackers can submit an IPP Print-Job with a tiny image declaring very high resolution, yielding a zero scaled dimension that triggers SIGFPE and aborts all in-progress jobs.

### References

- [GitHub Security Advisory (GHSA-rwq7-c3hf-6q2g)](https://github.com/michaelrsweet/pappl/security/advisories/GHSA-rwq7-c3hf-6q2g) (`exploit`, `vendor-advisory`)
- https://github.com/michaelrsweet/pappl/commit/3f647f7cadb59083d714d122182ca52da4165d18 (`patch`)
- https://github.com/michaelrsweet/pappl/commit/5363b6bb5c55d705d2e37188edd04cbce9dada5d (`patch`)
- [VulnCheck Advisory: PAPPL through 1.4.13 Divide-by-Zero DoS via papplJobFilterImage](https://www.vulncheck.com/advisories/pappl-through-1.4.13-divide-by-zero-dos-via-pappljobfilterimage) (`third-party-advisory`)
- https://github.com/michaelrsweet/pappl/blob/33e5c2fd340d4b65631e60df235ae744551df8d5/pappl/job-filter.c#L317-L320 (`technical-description`)

## Affected packages

- `pappl` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pappl+in%3Atitle))
  - 1.4.12@master
  - 1.4.10@release-26.05
  - 1.4.12@release-26.11

## Affected package maintainers

@NotAShelf

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599323
