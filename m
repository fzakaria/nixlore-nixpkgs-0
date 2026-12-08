From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PostGIS through 3.7.0 Out-of-Bounds Read via rtpg_chartrim in ST_Reclass
Date: Tue, 08 Dec 2026 14:15:56 +0000
Message-ID: <599339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599339
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3857)

## [CVE-2026-144605](https://tracker.security.nixos.org/suggestions/by-id/85264) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144605))

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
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

**PostGIS through 3.7.0 Out-of-Bounds Read via rtpg_chartrim in ST_Reclass**
PostGIS through 3.7.0 contains an out-of-bounds read vulnerability in rtpg_chartrim that allows low-privileged database roles to read past string bounds by supplying delimiter-only ST_Reclass range tokens. Attackers can pass a reclass expression containing a token such as '()' so the trim loops overrun the string, aborting queries or crashing the backend.

### References

- https://github.com/postgis/postgis/commit/54ee375b4d06d713d9524e9493a30f36eeac091d (`patch`)
- https://github.com/postgis/postgis/blob/3.7.0/raster/rt_pg/rtpg_internal.c#L109-L137 (`technical-description`)
- [VulnCheck Advisory: PostGIS through 3.7.0 Out-of-Bounds Read via rtpg_chartrim in ST_Reclass](https://www.vulncheck.com/advisories/postgis-through-3.7.0-out-of-bounds-read-via-rtpg-chartrim-in-st-reclass) (`third-party-advisory`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599339
