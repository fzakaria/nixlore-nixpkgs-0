From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Asterisk vulnerable to potential privilege escalation
Date: Sat, 07 Feb 2026 18:11:32 +0000
Message-ID: <488042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488042
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-23740](https://nvd.nist.gov/vuln/detail/CVE-2026-23740)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0152)
- affected package maintainers: cc @yorickvP, @auntieNeo, @DerTim1

## Description

Asterisk is an open source private branch exchange and telephony toolkit. Prior to versions 20.7-cert9, 20.18.2, 21.12.1, 22.8.2, and 23.2.2, when ast_coredumper writes its gdb init and output files to a directory that is world-writable (for example /tmp), an attacker with write permission(which is all users on a linux system) to that directory can cause root to execute arbitrary commands or overwrite arbitrary files by controlling the gdb init file and output paths. This issue has been patched in versions 20.7-cert9, 20.18.2, 21.12.1, 22.8.2, and 23.2.2.

CVSS CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:C/C:N/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `asterisk_18`
- `asterisk_20` (20.18.0@nixos-25.11, 20.18.0@nixos-unstable)
- `asterisk_22` (22.8.0@nixos-25.11, 22.8.0@nixos-unstable)
- `asterisk_23` (23.2.0@nixos-25.11, 23.2.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/asterisk/asterisk/security/advisories/GHSA-xpc6-x892-v83c
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488042
