From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Busybox: busybox: arbitrary file modification and privilege escalation via unvalidated tar archive entries
Date: Sun, 15 Feb 2026 15:03:41 +0000
Message-ID: <490697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490697
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26158](https://nvd.nist.gov/vuln/detail/CVE-2026-26158)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0247)
- affected package maintainers: cc @alyssais, @TethysSvensson, @Ericson2314, @06kellyjac, @Gskartwii, @pyrox0, @emilytrau, @siraben, @alejandrosame, @Artturin

## Description

A flaw was found in BusyBox. This vulnerability allows an attacker to modify files outside of the intended extraction directory by crafting a malicious tar archive containing unvalidated hardlink or symlink entries. If the tar archive is extracted with elevated privileges, this flaw can lead to privilege escalation, enabling an attacker to gain unauthorized access to critical system files.

CVSS CVSS:3.1/AV:L/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `busybox` (1.36.1@nixos-25.11, 1.37.0@nixos-unstable)
- `busybox-sandbox-shell` (1.36.1@nixos-25.11, 1.37.0@nixos-unstable)
- `minimal-bootstrap.busybox-static` (1.36.1@nixos-unstable)

## Additional comment
```
Upstream patch: https://git.busybox.net/busybox/commit/archival?id=3fb6b31c716669e12f75a2accd31bb7685b1a1cb
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490697
