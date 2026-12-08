From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ser2net 4.2.1 before 4.6.10 Format String via Admin Interface YAML Command
Date: Tue, 08 Dec 2026 13:56:58 +0000
Message-ID: <599266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599266
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3792)

## [CVE-2026-146756](https://tracker.security.nixos.org/suggestions/by-id/86835) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146756))

**9.2 CRITICAL** | CVSS:4.0/AV:N/AC:H/AT:P/PR:N/UI:N/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**ser2net 4.2.1 before 4.6.10 Format String via Admin Interface YAML Command**
ser2net from 4.2.1 before 4.6.10 contains a format string vulnerability that allows admin port clients to control controller_outputf() format arguments by sending YAML commands. Attackers can embed %p, %s, or %n conversions in command names or ids to leak memory addresses, crash ser2net, or overwrite return addresses to run commands as root on musl builds.

### References

- [ser2net v4.6.10 Release Notes](https://github.com/cminyard/ser2net/releases/tag/v4.6.10) (`release-notes`)
- https://github.com/cminyard/ser2net/blob/v4.6.9/controller.c#L415-L428 (`technical-description`)
- [GitHub Security Advisory (GHSA-mc87-h323-gqh5)](https://github.com/cminyard/ser2net/security/advisories/GHSA-mc87-h323-gqh5) (`vendor-advisory`)
- https://github.com/cminyard/ser2net/commit/5e5ec44f5cf96af991cb3a3626050a22c01cfd12 (`patch`)
- https://github.com/cminyard/ser2net/commit/a6e5f1e344509541eb00b2abb7a776bdeadd9968 (`patch`)
- [VulnCheck Advisory: ser2net 4.2.1 before 4.6.10 Format String via Admin Interface YAML Command](https://www.vulncheck.com/advisories/ser2net-4.2.1-before-4.6.10-format-string-via-admin-interface-yaml-command) (`third-party-advisory`)

## Affected packages

- `ser2net` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+ser2net+in%3Atitle))
  - 4.6.7@master
  - 4.6.7@release-26.05
  - 4.6.7@release-26.11

## Affected package maintainers

@Emantor

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599266
