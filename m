From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Out-of-bounds Write in Firecracker virtio-pci Transport
Date: Wed, 08 Apr 2026 12:21:44 +0000
Message-ID: <507910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507910
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5747](https://nvd.nist.gov/vuln/detail/CVE-2026-5747)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0990)
- affected package maintainers: cc @qjoly, @usertam, @thoughtpolice, @techknowlogick

## Description

An out-of-bounds write issue in the virtio PCI transport in Amazon Firecracker 1.13.0 through 1.14.3 and 1.15.0 on x86_64 and aarch64 might allow a local guest user with root privileges to crash the Firecracker VMM process or potentially execute arbitrary code on the host via modification of virtio queue configuration registers after device activation. Achieving code execution on the host requires additional preconditions, such as the use of a custom guest kernel or specific snapshot configurations.

To remediate this, users should upgrade to Firecracker 1.14.4 or 1.15.1 and later.

## References

- https://github.com/firecracker-microvm/firecracker/releases/tag/v1.15.1 (`patch`)
- https://github.com/firecracker-microvm/firecracker/releases/tag/v1.14.4 (`patch`)
- https://github.com/firecracker-microvm/firecracker/security/advisories/GHSA-776c-mpj7-jm3r (`third-party-advisory`)

**7.5 HIGH** | CVSS:3.1/AV:L/AC:H/PR:H/UI:N/S:C/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `firecracker` (1.13.2@nixos-25.11, 1.14.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507910
