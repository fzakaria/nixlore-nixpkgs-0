From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Busybox: busybox: arbitrary file overwrite and potential code execution via incomplete path sanitization
Date: Sun, 15 Feb 2026 15:03:49 +0000
Message-ID: <490699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490699
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26157](https://nvd.nist.gov/vuln/detail/CVE-2026-26157)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0249)
- affected package maintainers: cc @alyssais, @TethysSvensson, @Ericson2314, @06kellyjac, @Gskartwii, @pyrox0, @emilytrau, @siraben, @alejandrosame, @Artturin

## Description

A flaw was found in BusyBox. Incomplete path sanitization in its archive extraction utilities allows an attacker to craft malicious archives that when extracted, and under specific conditions, may write to files outside the intended directory. This can lead to arbitrary file overwrite, potentially enabling code execution through the modification of sensitive system files.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/490699
