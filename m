From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The Asterisk embedded web server 's /httpstatus page echos user supplied values(cookie and query string) without sanitization
Date: Sat, 07 Feb 2026 17:55:29 +0000
Message-ID: <488035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488035
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-23738](https://nvd.nist.gov/vuln/detail/CVE-2026-23738)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0149)
- affected package maintainers: cc @yorickvP, @auntieNeo, @DerTim1

## Description

Asterisk is an open source private branch exchange and telephony toolkit. Prior to versions 20.7-cert9, 20.18.2, 21.12.1, 22.8.2, and 23.2.2, user supplied/control values for Cookies and any GET variable query Parameter are directly interpolated into the HTML of the page using ast_str_append. The endpoint at GET /httpstatus is the potential vulnerable endpoint relating to asterisk/main /http.c. This issue has been patched in versions 20.7-cert9, 20.18.2, 21.12.1, 22.8.2, and 23.2.2.

CVSS CVSS:3.1/AV:A/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Adjacent (A)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `asterisk_18`
- `asterisk_20` (20.18.0@nixos-25.11, 20.18.0@nixos-unstable)
- `asterisk_22` (22.8.0@nixos-25.11, 22.8.0@nixos-unstable)
- `asterisk_23` (23.2.0@nixos-25.11, 23.2.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/asterisk/asterisk/security/advisories/GHSA-v6hp-wh3r-cwxh
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488035
