From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tgt through 1.0.99 Integer Overflow NULL Pointer Write in iscsid.c
Date: Tue, 08 Dec 2026 13:51:55 +0000
Message-ID: <599255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599255
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3783)

## [CVE-2026-146755](https://tracker.security.nixos.org/suggestions/by-id/87199) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-146755))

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

**tgt through 1.0.99 Integer Overflow NULL Pointer Write in iscsid.c**
tgt through 1.0.99 contains an integer overflow in iscsi_scsi_cmd_rx_start() that stores Expected Data Transfer Length in a signed int, preventing buffer allocation. Attackers logged into a target with no CHAP account can send a single 48-byte INQUIRY with length 0x80000060 to crash tgtd and take all served disks offline.

### References

- https://github.com/fujita/tgt/blob/v1.0.99/usr/iscsi/iscsid.c#L1673-L1703 (`technical-description`)
- https://github.com/fujita/tgt/commit/cc9cbe86b67ebdf4f257debd86ec946fe9c16969 (`patch`)
- [VulnCheck Advisory: tgt through 1.0.99 Integer Overflow NULL Pointer Write in iscsid.c](https://www.vulncheck.com/advisories/tgt-through-1.0.99-integer-overflow-null-pointer-write-in-iscsid-c) (`third-party-advisory`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/599255
