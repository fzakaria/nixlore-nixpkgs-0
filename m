From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Speedtest Tracker 1.11.0 through 1.15.3 Prometheus IP Allowlist Bypass via IPv6 CIDR
Date: Tue, 08 Dec 2026 14:02:02 +0000
Message-ID: <599278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599278
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3802)

## [CVE-2026-142308](https://tracker.security.nixos.org/suggestions/by-id/83236) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-142308))

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**Speedtest Tracker 1.11.0 through 1.15.3 Prometheus IP Allowlist Bypass via IPv6 CIDR**
Speedtest Tracker 1.11.0 through 1.15.3 contains an access control bypass in PrometheusAllowedIpMiddleware that lets unauthenticated IPv6 clients pass IPv6 CIDR allowlist checks. Because Network::ipInRange uses ip2long without checking for IPv6 failure, attackers can read /prometheus speed test results and instance metrics when /32-or-shorter IPv6 ranges are configured.

### References

- https://github.com/alexjustesen/speedtest-tracker/blob/v1.15.3/app/Helpers/Network.php#L10-L21 (`technical-description`)
- [VulnCheck Advisory: Speedtest Tracker 1.11.0 through 1.15.3 Prometheus IP Allowlist Bypass via IPv6 CIDR](https://www.vulncheck.com/advisories/speedtest-tracker-1.11.0-through-1.15.3-prometheus-ip-allowlist-bypass-via-ipv6-cidr) (`third-party-advisory`)
- https://github.com/alexjustesen/speedtest-tracker/blob/v1.15.3/app/Http/Middleware/PrometheusAllowedIpMiddleware.php#L22-L42 (`technical-description`)

## Affected packages

- `speedtest-tracker` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+speedtest-tracker+in%3Atitle))
  - 1.15.1@master
  - 1.15.1@release-26.05
  - 1.15.1@release-26.11

## Affected package maintainers

@katexochen

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599278
