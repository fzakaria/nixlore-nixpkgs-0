From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LibreNMS vulnerable to Stored Cross-site Scripting through unsanitized /device-groups name
Date: Thu, 26 Feb 2026 13:57:10 +0000
Message-ID: <494374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494374
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26991](https://nvd.nist.gov/vuln/detail/CVE-2026-26991)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0331)
- affected package maintainers: cc @unfokus, @NetaliDev, @yuyuyureka, @n0emis, @johannwagner

## Description

LibreNMS is an auto-discovering PHP/MySQL/SNMP based network monitoring tool. In versions 26.1.1 and below, the device group name is not sanitized, allowing attackers with admin privileges to perform Stored Cross-Site Scripting (XSS) attacks. When a user adds a device group, an HTTP POST request is sent to the Request-URI "/device-groups". The name of the newly created device group is stored in the value of the name parameter. After the device group is created, the entry is displayed along with relevant buttons such as Rediscover Devices, Edit, and Delete. This issue has been fixed in version 26.2.0.

Affected packages
- `librenms` (25.10.0@nixos-25.11, 25.12.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/librenms/librenms/security/advisories/GHSA-5pqf-54qp-32wx
Upstream patch: https://github.com/librenms/librenms/commit/64b31da444369213eb4559ec1c304ebfaa0ba12c
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494374
