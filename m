From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: radare2 6.1.6 through 6.2.6 OS Command Injection via RPRJ Project Map URIs
Date: Tue, 08 Dec 2026 15:53:28 +0000
Message-ID: <599402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599402
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3882)

## [CVE-2026-145173](https://tracker.security.nixos.org/suggestions/by-id/85522) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-145173))

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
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

**radare2 6.1.6 through 6.2.6 OS Command Injection via RPRJ Project Map URIs**
radare2 6.1.6 through 6.2.6 contains an OS command injection vulnerability that allows attackers to execute commands by supplying crafted r2pipe:// map URIs in RPRJ project files. The rprj_maps_restore() function passes these URIs to r_io_open_nomap() unrestricted, so opening a malicious RPRJ file runs commands with the user's privileges.

### References

- https://github.com/radareorg/radare2/issues/27494 (`issue-tracking`)
- [GitHub Security Advisory (GHSA-cgg8-43mg-rp6h)](https://github.com/radareorg/radare2/security/advisories/GHSA-cgg8-43mg-rp6h) (`vendor-advisory`)
- https://github.com/radareorg/radare2/commit/e7cd9b81761576e359f9528e1797b7c9f716b19e (`patch`)
- https://github.com/radareorg/radare2/blob/6.2.6/libr/core/p/newprj/maps.inc.c#L406-L434 (`technical-description`)
- [VulnCheck Advisory: radare2 6.1.6 through 6.2.6 OS Command Injection via RPRJ Project Map URIs](https://www.vulncheck.com/advisories/radare2-6.1.6-through-6.2.6-os-command-injection-via-rprj-project-map-uris) (`third-party-advisory`)

## Affected packages

- `radare2` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+radare2+in%3Atitle))
  - 6.2.6@master
  - 6.1.8@release-26.05
  - 6.2.6@release-26.11

## Affected package maintainers

@makefu, @azahi, @arkivm, @Mic92, @7c6f434c

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599402
