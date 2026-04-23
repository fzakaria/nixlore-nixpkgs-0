From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Efivar: efivar: denial of service due to stack overflow in device path node parsing
Date: Thu, 23 Apr 2026 09:33:31 +0000
Message-ID: <512697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512697
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-6862](https://nvd.nist.gov/vuln/detail/CVE-2026-6862)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1226)

## Description

A flaw was found in libefiboot, a component of efivar. The device path node parser in libefiboot fails to validate that each node's Length field is at least 4 bytes, which is the minimum size for an EFI (Extensible Firmware Interface) device path node header. A local user could exploit this vulnerability by providing a specially crafted device path node. This can lead to infinite recursion, causing stack exhaustion and a process crash, resulting in a denial of service (DoS).

## References

- https://access.redhat.com/security/cve/CVE-2026-6862 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2459982](https://bugzilla.redhat.com/show_bug.cgi?id=2459982) (`issue-tracking`, `x_refsource_REDHAT`)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `efivar` (39@nixos-25.11, 39@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512697
