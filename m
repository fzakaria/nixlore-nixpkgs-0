From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dragonfly through 2.1.0 Pre-Authentication Memory Exhaustion via RESP Bulk Length Header
Date: Tue, 08 Dec 2026 16:05:07 +0000
Message-ID: <599453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599453
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3921)

## [CVE-2026-145820](https://tracker.security.nixos.org/suggestions/by-id/86444) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145820))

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

**Dragonfly through 2.1.0 Pre-Authentication Memory Exhaustion via RESP Bulk Length Header**
Dragonfly through 2.1.0 contains a memory exhaustion vulnerability in RespSrvParser::ParseArg that allows remote unauthenticated attackers to force 1 MiB preallocation per connection via RESP bulk length headers. Attackers can open many connections sending small $1048576 headers before authentication, bypassing maxmemory accounting to exhaust host memory and crash the server.

### References

- https://github.com/dragonflydb/dragonfly/pull/8882 (`patch`, `issue-tracking`)
- https://github.com/dragonflydb/dragonfly/blob/v2.1/src/common/backed_args.h#L114-L118 (`technical-description`)
- https://github.com/dragonflydb/dragonfly/commit/a7d94f878c8ec27c0f6ed0651c41f2b06b5fa59f (`patch`)
- https://github.com/dragonflydb/dragonfly/blob/v2.1/src/facade/resp_srv_parser.cc#L253-L279 (`technical-description`)
- [VulnCheck Advisory: Dragonfly through 2.1.0 Pre-Authentication Memory Exhaustion via RESP Bulk Length Header](https://www.vulncheck.com/advisories/dragonfly-through-2.1.0-pre-authentication-memory-exhaustion-via-resp-bulk-length-header) (`third-party-advisory`)

## Affected packages

- `dragonflydb` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dragonflydb+in%3Atitle))
  - 1.39.0@master
  - 1.39.0@release-26.05
  - 1.39.0@release-26.11

## Affected package maintainers

@typedrat, @Yureien

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599453
