From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dracut: dracut: root code execution via dhcp options command injection in networkmanager initrd module
Date: Thu, 23 Jul 2026 19:13:54 +0000
Message-ID: <544983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544983
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2253)

## [CVE-2026-16445](https://nvd.nist.gov/vuln/detail/CVE-2026-16445)

**7.5 HIGH** | CVSS:3.1/AV:A/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Adjacent (A)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Dracut: dracut: root code execution via dhcp options command injection in networkmanager initrd module**
A flaw was found in dracut. A remote attacker on the adjacent network can exploit this vulnerability by providing specially crafted DHCP options, such as a malicious root-path, next-server, or bootfile name, to a system using dracut's NetworkManager-based initrd network module. These options are improperly handled and written into a temporary shell script without proper escaping, leading to command injection. This allows the attacker to achieve root code execution within the initramfs during system boot.

### References

- [RHSA-2026:26534](https://access.redhat.com/errata/RHSA-2026:26534) (`x_refsource_REDHAT`, `vendor-advisory`)
- https://access.redhat.com/security/cve/CVE-2026-16445 (`x_refsource_REDHAT`, `vdb-entry`)
- https://bugzilla.redhat.com/show_bug.cgi?id=2459963
- [RHBZ#2503147](https://bugzilla.redhat.com/show_bug.cgi?id=2503147) (`issue-tracking`, `x_refsource_REDHAT`)
- https://github.com/dracutdevs/dracut/commit/e509c638e6

### Affected packages

- `dracut` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dracut+in%3Atitle+-%3E+in%3Atitle))
  - 059@nixos-26.05
  - 111@nixos-unstable
Affected package maintainers: cc @tbutter

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544983
