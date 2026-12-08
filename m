From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgRouting through 4.0.3 Denial of Service via pgr_turnRestrictedPath NULL Restriction Path
Date: Tue, 08 Dec 2026 16:00:44 +0000
Message-ID: <599433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599433
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3904)

## [CVE-2026-144602](https://tracker.security.nixos.org/suggestions/by-id/85745) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144602))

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

**pgRouting through 4.0.3 Denial of Service via pgr_turnRestrictedPath NULL Restriction Path**
pgRouting through 4.0.3 contains a NULL pointer dereference vulnerability in pgr_turnRestrictedPath that allows database users to crash the PostgreSQL backend by supplying restriction rows with NULL or empty path arrays. Attackers can influence the restrictions query so the Rule constructor calls back() and pop_back() on an empty vector, triggering a segmentation fault that terminates all sessions and forces crash recovery.

### References

- https://github.com/pgRouting/pgrouting/blob/v4.0.3/src/cpp_common/rule.cpp#L36-L43 (`technical-description`)
- https://github.com/pgRouting/pgrouting/blob/v4.0.3/src/cpp_common/get_check_data.cpp#L533-L545 (`technical-description`)
- https://github.com/pgRouting/pgrouting/blob/v4.0.3/src/ksp/turnRestrictedPath_driver.cpp#L142-L150 (`technical-description`)
- [VulnCheck Advisory: pgRouting through 4.0.3 Denial of Service via pgr_turnRestrictedPath NULL Restriction Path](https://www.vulncheck.com/advisories/pgrouting-through-4.0.3-denial-of-service-via-pgr-turnrestrictedpath-null-restriction-path) (`third-party-advisory`)

## Affected packages

- `postgresqlPackages.pgrouting` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresqlPackages.pgrouting+in%3Atitle))
  - 4.0.3@master
  - 4.0.1@release-26.05
  - 4.0.2@release-26.11
- `postgresql14Packages.pgrouting` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql14Packages.pgrouting+in%3Atitle))
  - 4.0.1@release-26.05
- `postgresql15Packages.pgrouting` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql15Packages.pgrouting+in%3Atitle))
  - 4.0.3@master
  - 4.0.1@release-26.05
  - 4.0.2@release-26.11
- `postgresql16Packages.pgrouting` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql16Packages.pgrouting+in%3Atitle))
  - 4.0.3@master
  - 4.0.1@release-26.05
  - 4.0.2@release-26.11
- `postgresql17Packages.pgrouting` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql17Packages.pgrouting+in%3Atitle))
  - 4.0.3@master
  - 4.0.1@release-26.05
  - 4.0.2@release-26.11
- `postgresql18Packages.pgrouting` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql18Packages.pgrouting+in%3Atitle))
  - 4.0.3@master
  - 4.0.1@release-26.05
  - 4.0.2@release-26.11
- `postgresql19Packages.pgrouting` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql19Packages.pgrouting+in%3Atitle))
  - 4.0.3@master
  - 4.0.2@release-26.11

## Affected package maintainers

@nh2, @willcohen, @imincik, @l0b0, @nialov, @sikmir, @autra, @steve-chavez

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599433
