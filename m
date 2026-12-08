From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rembg through 2.0.88 SSRF Filter Bypass via /api/remove
Date: Tue, 08 Dec 2026 15:53:49 +0000
Message-ID: <599407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599407
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3886)

## [CVE-2026-144575](https://tracker.security.nixos.org/suggestions/by-id/85574) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-144575))

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:L/VI:N/VA:N/SC:L/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): Low (L)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): Low (L)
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

**rembg through 2.0.88 SSRF Filter Bypass via /api/remove**
rembg through 2.0.88 contains a server-side request forgery filter bypass that allows unauthenticated attackers to reach internal hosts via the /api/remove URL parameter because _is_blocked_ip() does not block the 100.64.0.0/10 shared address range. Attackers can supply literal addresses, resolving hostnames, or redirects into that range to query carrier-grade NAT and cloud-internal services, including the Alibaba Cloud metadata service.

### References

- https://github.com/danielgatis/rembg/blob/v2.0.88/rembg/commands/s_command.py#L79-L95 (`technical-description`)
- https://github.com/danielgatis/rembg/blob/v2.0.88/rembg/commands/s_command.py#L557-L573 (`technical-description`)
- [VulnCheck Advisory: rembg through 2.0.88 SSRF Filter Bypass via /api/remove](https://www.vulncheck.com/advisories/rembg-through-2.0.88-ssrf-filter-bypass-via-api-remove) (`third-party-advisory`)

## Affected packages

- `rembg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rembg+in%3Atitle))
  - 2.0.86@master
  - 2.0.75@release-26.05
  - 2.0.86@release-26.11
- `pkgsRocm.rembg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.rembg+in%3Atitle))
  - 2.0.86@master
  - 2.0.75@release-26.05
  - 2.0.86@release-26.11
- `python313Packages.rembg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.rembg+in%3Atitle))
  - 2.0.86@master
  - 2.0.75@release-26.05
  - 2.0.86@release-26.11
- `python314Packages.rembg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.rembg+in%3Atitle))
  - 2.0.86@master
  - 2.0.75@release-26.05
  - 2.0.86@release-26.11
- `pkgsRocm.python3Packages.rembg` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.rembg+in%3Atitle))
  - 2.0.86@master
  - 2.0.75@release-26.05
  - 2.0.86@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599407
