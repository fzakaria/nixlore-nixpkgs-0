From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PostGIS through 3.7.0 Out-of-Bounds Read via ST_Reclass Range Parsing
Date: Tue, 08 Dec 2026 16:00:50 +0000
Message-ID: <599434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599434
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3905)

## [CVE-2026-144604](https://tracker.security.nixos.org/suggestions/by-id/85755) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144604))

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

**PostGIS through 3.7.0 Out-of-Bounds Read via ST_Reclass Range Parsing**
PostGIS through 3.7.0 contains an out-of-bounds read vulnerability in RASTER_reclass that allows low-privileged database roles to crash the server by supplying a range consisting only of a bracket. Attackers can call ST_Reclass with a crafted reclass expression like '(:1' to read past the token array, triggering SIGSEGV and a cluster restart that drops all sessions.

### References

- https://github.com/postgis/postgis/commit/ab5b0255a487b5859db3ce94636f46446158b379 (`patch`)
- https://github.com/postgis/postgis/blob/3.7.0/raster/rt_pg/rtpg_mapalgebra.c#L3829-L3870 (`technical-description`)
- [VulnCheck Advisory: PostGIS through 3.7.0 Out-of-Bounds Read via ST_Reclass Range Parsing](https://www.vulncheck.com/advisories/postgis-through-3.7.0-out-of-bounds-read-via-st-reclass-range-parsing) (`third-party-advisory`)

## Affected packages

- `postgresqlPackages.postgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresqlPackages.postgis+in%3Atitle))
  - 3.6.4@master
  - 3.6.4@release-26.05
  - 3.6.4@release-26.11
- `postgresql14Packages.postgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql14Packages.postgis+in%3Atitle))
  - 3.6.4@release-26.05
- `postgresql15Packages.postgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql15Packages.postgis+in%3Atitle))
  - 3.6.4@master
  - 3.6.4@release-26.05
  - 3.6.4@release-26.11
- `postgresql16Packages.postgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql16Packages.postgis+in%3Atitle))
  - 3.6.4@master
  - 3.6.4@release-26.05
  - 3.6.4@release-26.11
- `postgresql17Packages.postgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql17Packages.postgis+in%3Atitle))
  - 3.6.4@master
  - 3.6.4@release-26.05
  - 3.6.4@release-26.11
- `postgresql18Packages.postgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql18Packages.postgis+in%3Atitle))
  - 3.6.4@master
  - 3.6.4@release-26.05
  - 3.6.4@release-26.11
- `postgresql19Packages.postgis` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql19Packages.postgis+in%3Atitle))
  - 3.6.4@master
  - 3.6.4@release-26.11

## Affected package maintainers

@nh2, @willcohen, @imincik, @l0b0, @nialov, @sikmir, @autra

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599434
