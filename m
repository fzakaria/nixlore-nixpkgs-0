From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plv8 through 3.2.5 Denial of Service via Window Function Argument Accessors
Date: Tue, 08 Dec 2026 16:05:19 +0000
Message-ID: <599455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599455
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3923)

## [CVE-2026-145816](https://tracker.security.nixos.org/suggestions/by-id/86461) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145816))

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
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
- Modified Privileges Required (MPR): Low (L)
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

**plv8 through 3.2.5 Denial of Service via Window Function Argument Accessors**
plv8 through 3.2.5 contains an out-of-bounds read vulnerability that allows low-privileged roles to crash the database server by passing unvalidated argument indexes to window function accessors. Attackers who can create a plv8 WINDOW function can call winobj.get_func_arg_current, get_func_arg_in_partition, or get_func_arg_in_frame with out-of-range indexes to repeatedly segfault backends and terminate all sessions.

### References

- https://github.com/plv8/plv8/blob/v3.2.5/plv8_func.cc#L1424-L1466 (`technical-description`)
- https://github.com/plv8/plv8/blob/v3.2.5/plv8_func.cc#L1514-L1541 (`technical-description`)
- https://github.com/plv8/plv8/commit/1fc4e4e3075034b095ee1008ebb7741390064118 (`patch`)
- [VulnCheck Advisory: plv8 through 3.2.5 Denial of Service via Window Function Argument Accessors](https://www.vulncheck.com/advisories/plv8-through-3.2.5-denial-of-service-via-window-function-argument-accessors) (`third-party-advisory`)

## Affected packages

- `postgresqlPackages.plv8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresqlPackages.plv8+in%3Atitle))
  - 3.2.4@release-26.05
- `postgresql14Packages.plv8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql14Packages.plv8+in%3Atitle))
  - 3.2.4@release-26.05
- `postgresql15Packages.plv8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql15Packages.plv8+in%3Atitle))
  - 3.2.4@release-26.05
- `postgresql16Packages.plv8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql16Packages.plv8+in%3Atitle))
  - 3.2.4@release-26.05
- `postgresql17Packages.plv8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql17Packages.plv8+in%3Atitle))
  - 3.2.4@release-26.05
- `postgresql18Packages.plv8` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql18Packages.plv8+in%3Atitle))
  - 3.2.4@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599455
