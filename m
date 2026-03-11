From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreshRSS has an authentication bypass due to truncated bcrypt hash [edge branch]
Date: Wed, 11 Mar 2026 12:22:27 +0000
Message-ID: <498841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498841
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-68402](https://nvd.nist.gov/vuln/detail/CVE-2025-68402)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0608)
- affected package maintainers: cc @etu, @Stunkymonkey

## Description

FreshRSS is a free, self-hostable RSS aggregator. From 57e1a37 - 00f2f04, the lengths of the nonce was changed from 40 chars to 64. password_verify() is currently being called with a constructed string (SHA-256 nonce + part of a bcrypt hash) instead of the raw user password. Due to bcrypt’s 72-byte input truncation, this causes password verification to succeed even when the user enters an incorrect password. This vulnerability is fixed in 1.27.2-dev (476e57b). The issue was only present in the edge branch and never in a stable release.

Affected packages
- `freshrss` (1.27.1@nixos-25.11, 1.28.1@nixos-unstable)

## Additional comment
```
https://github.com/NixOS/nixpkgs/pull/473921

Patches not backported yet.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498841
