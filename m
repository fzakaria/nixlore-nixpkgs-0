From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Udisks: missing authorization check allows unprivileged users to back up luks headers via udisks d-bus api
Date: Fri, 27 Feb 2026 11:40:21 +0000
Message-ID: <494725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494725
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26104](https://nvd.nist.gov/vuln/detail/CVE-2026-26104)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0383)
- affected package maintainers: cc @JohnAZoidberg, @jtojnar

## Description

A flaw was found in the udisks storage management daemon that allows unprivileged users to back up LUKS encryption headers without authorization. The issue occurs because a privileged D-Bus method responsible for exporting encryption metadata does not perform a policy check. As a result, sensitive cryptographic metadata can be read and written to attacker-controlled locations. This weakens the confidentiality guarantees of encrypted storage volumes.

CVSS CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `udisks` (2.10.2@nixos-25.11, 2.11.0@nixos-unstable)
- `udisks2` (2.10.2@nixos-25.11, 2.11.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/storaged-project/udisks/security/advisories/GHSA-fcvx-497g-6xmw
Upstream patch: https://github.com/storaged-project/udisks/commit/4353c0610089218ac4813edc05cc1662b7a9d6dd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494725
