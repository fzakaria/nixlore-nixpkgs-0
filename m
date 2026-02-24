From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreNMS has Time-Based Blind SQL Injection in address-search.inc.php
Date: Tue, 24 Feb 2026 22:47:56 +0000
Message-ID: <493827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493827
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26990](https://nvd.nist.gov/vuln/detail/CVE-2026-26990)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0312)
- affected package maintainers: cc @unfokus, @NetaliDev, @yuyuyureka, @n0emis, @johannwagner

## Description

LibreNMS is an auto-discovering PHP/MySQL/SNMP based network monitoring tool. Versions 25.12.0 and below have a Time-Based Blind SQL Injection vulnerability in address-search.inc.php via the address parameter. When a crafted subnet prefix is supplied, the prefix value is concatenated directly into an SQL query without proper parameter binding, allowing an attacker to manipulate query logic and infer database information through time-based conditional responses. This vulnerability requires authentication and is exploitable by any authenticated user. This issue has been fixedd in version 26.2.0.

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `librenms` (25.10.0@nixos-25.11, 25.12.0@nixos-unstable)

## Additional comment
```
https://github.com/librenms/librenms/commit/15429580baba03ed1dd377bada1bde4b7a1175a1
https://github.com/librenms/librenms/pull/18777
https://github.com/librenms/librenms/security/advisories/GHSA-79q9-wc6p-cf92
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/493827
