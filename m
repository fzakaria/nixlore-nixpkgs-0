From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Netdata through 2.13.0 Use-After-Free via Data API Cardinality Limit
Date: Tue, 08 Dec 2026 13:59:24 +0000
Message-ID: <599271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599271
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3796)

## [CVE-2026-146587](https://tracker.security.nixos.org/suggestions/by-id/87300) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146587))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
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

**Netdata through 2.13.0 Use-After-Free via Data API Cardinality Limit**
Netdata Agent through 2.13.0 contains a use-after-free vulnerability in query result formatting that allows unauthenticated remote attackers to read freed heap memory via the data API. Attackers can send crafted /api/v2/data or /api/v3/data requests with a low cardinality_limit and options=details to leak heap contents or crash hardened agents.

### References

- https://github.com/netdata/netdata/pull/24897 (`issue-tracking`, `patch`)
- https://github.com/netdata/netdata/commit/4c269621f489d6ab398988c4f73efb856ac3e473 (`patch`)
- https://github.com/netdata/netdata/blob/v2.13.0/src/web/api/queries/query-cardinality-limit.c#L390 (`technical-description`)
- https://github.com/netdata/netdata/blob/v2.13.0/src/web/api/formatters/jsonwrap-objects-tree.c#L156 (`technical-description`)
- [VulnCheck Advisory: Netdata through 2.13.0 Use-After-Free via Data API Cardinality Limit](https://www.vulncheck.com/advisories/netdata-through-2.13.0-use-after-free-via-data-api-cardinality-limit) (`third-party-advisory`)

## Affected packages

- `netdata` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+netdata+in%3Atitle))
  - 2.12.3@master
  - 2.10.3@release-26.05
  - 2.12.3@release-26.11
- `netdataCloud` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+netdataCloud+in%3Atitle))
  - 2.12.3@master
  - 2.10.3@release-26.05
  - 2.12.3@release-26.11

## Affected package maintainers

@mkg20001, @rhoriguchi

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599271
