From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Udisks: missing authorization check allows unprivileged users to restore luks headers via udisks d-bus api
Date: Fri, 27 Feb 2026 11:40:29 +0000
Message-ID: <494729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494729
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26103](https://nvd.nist.gov/vuln/detail/CVE-2026-26103)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0387)
- affected package maintainers: cc @JohnAZoidberg, @jtojnar

## Description

A flaw was found in the udisks storage management daemon that exposes a privileged D-Bus API for restoring LUKS encryption headers without proper authorization checks. The issue allows a local unprivileged user to instruct the root-owned udisks daemon to overwrite encryption metadata on block devices. This can permanently invalidate encryption keys and render encrypted volumes inaccessible. Successful exploitation results in a denial-of-service condition through irreversible data loss.

CVSS CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `udisks` (2.10.2@nixos-25.11, 2.11.0@nixos-unstable)
- `udisks2` (2.10.2@nixos-25.11, 2.11.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/storaged-project/udisks/security/advisories/GHSA-c75h-phf8-ccjm
Upstream patch: https://github.com/storaged-project/udisks/commit/dca17c25c12d99a5d4f257b96f9df59c9c02952a
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494729
