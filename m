From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zarf: Symlink targets in archives are not validated against destination directory
Date: Sat, 07 Mar 2026 16:46:29 +0000
Message-ID: <497628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497628
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29064](https://nvd.nist.gov/vuln/detail/CVE-2026-29064)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0552)
- affected package maintainers: cc @brainrake, @ragingpastry

## Description

Zarf is an Airgap Native Packager Manager for Kubernetes. From version 0.54.0 to before version 0.73.1, a path traversal vulnerability in archive extraction allows a specifically crafted Zarf package to create symlinks pointing outside the destination directory, enabling arbitrary file read or write on the system processing the package. This issue has been patched in version 0.73.1.

CVSS CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:C/C:H/I:H/A:N
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)

Affected packages
- `zarf` (0.64.0@nixos-25.11, 0.70.1@nixos-unstable)
- `idrisPackages.hezarfen` (2018-02-03@nixos-25.11, 2018-02-03@nixos-unstable)

## Additional comment
```
https://github.com/zarf-dev/zarf/security/advisories/GHSA-hcm4-6hpj-vghm
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497628
