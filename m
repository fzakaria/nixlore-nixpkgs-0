From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pg_hint_plan through 1.9.0 Uncontrolled Recursion DoS via Leading Hint Parser
Date: Tue, 08 Dec 2026 14:51:02 +0000
Message-ID: <599370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599370
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3871)

## [CVE-2026-144601](https://tracker.security.nixos.org/suggestions/by-id/85421) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144601))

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

**pg_hint_plan through 1.9.0 Uncontrolled Recursion DoS via Leading Hint Parser**
pg_hint_plan through 1.9.0 contains an uncontrolled recursion vulnerability in parse_parentheses_Leading_in that allows any database user to crash the server via deeply nested hints. Attackers can submit a query comment with a Leading hint containing hundreds of thousands of nested parentheses, exhausting the backend C stack and forcing a cluster-wide restart.

### References

- https://github.com/ossc-db/pg_hint_plan/blob/REL18_1_8_1/pg_hint_plan.c#L1739-L1782 (`technical-description`)
- https://github.com/ossc-db/pg_hint_plan/commit/5b6abb5d11255320c3c0be221969826d4e78b664 (`patch`)
- https://github.com/ossc-db/pg_hint_plan/commit/bab5ea41247b16b467144f981399f958e775aa33 (`patch`)
- [VulnCheck Advisory: pg_hint_plan through 1.9.0 Uncontrolled Recursion DoS via Leading Hint Parser](https://www.vulncheck.com/advisories/pg-hint-plan-through-1.9.0-uncontrolled-recursion-dos-via-leading-hint-parser) (`third-party-advisory`)

## Affected packages

- `postgresqlPackages.pg_hint_plan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresqlPackages.pg_hint_plan+in%3Atitle))
  - 1.8.1@master
  - 1.7.1@release-26.05
  - 1.8.1@release-26.11
- `postgresql14Packages.pg_hint_plan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql14Packages.pg_hint_plan+in%3Atitle))
  - 1.4.4@release-26.05
- `postgresql15Packages.pg_hint_plan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql15Packages.pg_hint_plan+in%3Atitle))
  - 1.5.4@master
  - 1.5.3@release-26.05
  - 1.5.4@release-26.11
- `postgresql16Packages.pg_hint_plan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql16Packages.pg_hint_plan+in%3Atitle))
  - 1.6.3@master
  - 1.6.2@release-26.05
  - 1.6.3@release-26.11
- `postgresql17Packages.pg_hint_plan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql17Packages.pg_hint_plan+in%3Atitle))
  - 1.7.2@master
  - 1.7.1@release-26.05
  - 1.7.2@release-26.11
- `postgresql18Packages.pg_hint_plan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql18Packages.pg_hint_plan+in%3Atitle))
  - 1.8.1@master
  - 1.8.0@release-26.05
  - 1.8.1@release-26.11
- `postgresql19Packages.pg_hint_plan` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+postgresql19Packages.pg_hint_plan+in%3Atitle))
  - 1.9.0@master
  - 1.9.0@release-26.11

## Affected package maintainers

@1000101

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599370
