From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GPAC through 26.07.0 Out-of-Bounds Read in vobsub_get_subpic_duration Command Loop
Date: Tue, 08 Dec 2026 14:15:12 +0000
Message-ID: <599332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599332
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3850)

## [CVE-2026-142781](https://tracker.security.nixos.org/suggestions/by-id/84772) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142781))

**4.8 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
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
- Modified Vulnerable System Impact Availability (MVA): Low (L)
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

**GPAC through 26.07.0 Out-of-Bounds Read in vobsub_get_subpic_duration Command Loop**
GPAC through 26.07.0 contains an out-of-bounds read vulnerability in vobsub_get_subpic_duration() that allows attackers to read past heap buffers by supplying crafted VobSub files. Attackers can craft a .idx/.sub pair whose control sequence commands end exactly at the packet end without termination, causing a one-byte heap over-read that crashes the application.

### References

- https://github.com/gpac/gpac (`product`)
- https://github.com/gpac/gpac/pull/4101 (`patch`, `issue-tracking`)
- https://github.com/gpac/gpac/issues/4097 (`issue-tracking`)
- https://github.com/gpac/gpac/commit/798d9d5c738c39e327b7144b48a97b82a3b9985d (`patch`)
- https://github.com/gpac/gpac/blob/v26.07.0/src/media_tools/vobsub.c#L501-L536 (`technical-description`)
- [VulnCheck Advisory: GPAC through 26.07.0 Out-of-Bounds Read in vobsub_get_subpic_duration Command Loop](https://www.vulncheck.com/advisories/gpac-through-26.07.0-out-of-bounds-read-in-vobsub-get-subpic-duration-command-loop) (`third-party-advisory`)

## Affected packages

- `gpac` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gpac+in%3Atitle))
  - 26.07.0@master
  - 26.07.0@release-26.05
  - 26.07.0@release-26.11
- `gpac-unstable` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gpac-unstable+in%3Atitle))
  - 26.07.0-unstable-2026-11-18@master
  - 26.07.0-unstable-2026-08-04@release-26.05
  - 26.07.0-unstable-2026-11-18@release-26.11

## Affected package maintainers

@mgdelacroix, @thesn10

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599332
