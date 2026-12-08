From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tgt through 1.0.99 Uninitialized Memory Disclosure via SCSI Read Buffer
Date: Tue, 08 Dec 2026 13:51:52 +0000
Message-ID: <599254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599254
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3782)

## [CVE-2026-146754](https://tracker.security.nixos.org/suggestions/by-id/86544) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146754))

**8.7 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:H/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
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

**tgt through 1.0.99 Uninitialized Memory Disclosure via SCSI Read Buffer**
tgt through 1.0.99 contains an uninitialized memory disclosure vulnerability that allows logged-in iSCSI initiators to read heap memory because iscsi_tcp_alloc_data_buf() does not clear read buffers. Attackers can send TEST UNIT READY with the read flag and a large expected length to leak other targets' disk data and addresses that defeat ASLR.

### References

- https://github.com/fujita/tgt/blob/v1.0.99/usr/target.c#L1142 (`technical-description`)
- https://github.com/fujita/tgt/commit/52e17a47b532bb9d5add23c3a08bcdc54fba6d3e (`patch`)
- [VulnCheck Advisory: tgt through 1.0.99 Uninitialized Memory Disclosure via SCSI Read Buffer](https://www.vulncheck.com/advisories/tgt-through-1.0.99-uninitialized-memory-disclosure-via-scsi-read-buffer) (`third-party-advisory`)

## Affected packages

- `tgt` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tgt+in%3Atitle))
  - 1.0.95@master
  - 1.0.95@release-26.05
  - 1.0.95@release-26.11

## Affected package maintainers

@JohnAZoidberg

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/599254
