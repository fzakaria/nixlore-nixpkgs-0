From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreNMS: SQL Injection in ajax_table.php spreads through a covert data stream
Date: Thu, 26 Feb 2026 13:57:06 +0000
Message-ID: <494373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494373
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26988](https://nvd.nist.gov/vuln/detail/CVE-2026-26988)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0330)
- affected package maintainers: cc @unfokus, @NetaliDev, @yuyuyureka, @n0emis, @johannwagner

## Description

LibreNMS is an auto-discovering PHP/MySQL/SNMP based network monitoring tool. Versions 25.12.0 and below contain an SQL Injection vulnerability in the ajax_table.php endpoint. The application fails to properly sanitize or parameterize user input when processing IPv6 address searches. Specifically, the address parameter is split into an address and a prefix, and the prefix portion is directly concatenated into the SQL query string without validation. This allows an attacker to inject arbitrary SQL commands, potentially leading to unauthorized data access or database manipulation. This issue has been fixed in version 26.2.0.

Affected packages
- `librenms` (25.10.0@nixos-25.11, 25.12.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/librenms/librenms/security/advisories/GHSA-h3rv-q4rq-pqcv
Upstream patch: https://github.com/librenms/librenms/commit/15429580baba03ed1dd377bada1bde4b7a1175a1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494373
