From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PostGIS before 3.7.0 Integer Overflow via rt_raster_generate_new_band
Date: Tue, 08 Dec 2026 14:20:05 +0000
Message-ID: <599351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599351
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3864)

## [CVE-2026-144603](https://tracker.security.nixos.org/suggestions/by-id/85353) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144603))

**7.2 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:L/VI:L/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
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

**PostGIS before 3.7.0 Integer Overflow via rt_raster_generate_new_band**
PostGIS before 3.7.0 contains an integer overflow vulnerability in rt_raster_generate_new_band that allows authenticated database roles to access out-of-bounds memory by creating oversized raster bands. Attackers can call ST_MakeEmptyRaster and ST_AddBand with large dimensions, then ST_Value or ST_SetValue to read or write backend heap memory, crashing the cluster.

### References

- [PostGIS 3.7.0 Release Notes](https://github.com/postgis/postgis/releases/tag/3.7.0) (`release-notes`)
- https://github.com/postgis/postgis/blob/3.6.4/raster/rt_core/rt_raster.c#L489-L524 (`technical-description`)
- https://github.com/postgis/postgis/commit/0fabe1e64e060a59f0bd4ddecf90775b8b3f2515 (`patch`)
- https://github.com/postgis/postgis/commit/b76210d7907abc3a7a4bf38b0dbf93194dde36a2 (`patch`)
- [VulnCheck Advisory: PostGIS before 3.7.0 Integer Overflow via rt_raster_generate_new_band](https://www.vulncheck.com/advisories/postgis-before-3.7.0-integer-overflow-via-rt-raster-generate-new-band) (`third-party-advisory`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599351
