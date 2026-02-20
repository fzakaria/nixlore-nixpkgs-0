From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stalwart Mail Server has Out-of-Memory Denial of Service via Malformed Nested MIME Messages
Date: Fri, 20 Feb 2026 07:54:58 +0000
Message-ID: <492397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492397
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26312](https://nvd.nist.gov/vuln/detail/CVE-2026-26312)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0291)
- affected package maintainers: cc @happysalada, @oddlama, @onny, @norpl, @Pandapip1

## Description

Stalwart is a mail and collaboration server. A denial-of-service vulnerability exists in Stalwart Mail Server versions 0.13.0 through 0.15.4 where accessing a specially crafted email containing malformed nested `message/rfc822` MIME parts via IMAP or JMAP causes excessive CPU and memory consumption, potentially leading to an out-of-memory condition and server crash. The malformed structure causes the `mail-parser` crate to produce cyclical references in its parsed representation, which Stalwart then follows indefinitely. Version 0.15.5 contains a patch.

CVSS CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `stalwart` (0.15.5@nixos-unstable)
- `stalwart-mail` (0.14.1@nixos-25.11, 0.15.5@nixos-unstable)
- `stalwart-enterprise` (0.15.5@nixos-unstable)
- `stalwart-mail-enterprise` (0.14.1@nixos-25.11)

## Additional comment
```
Upstream advisory: https://github.com/stalwartlabs/stalwart/security/advisories/GHSA-jm95-876q-c9gw
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/492397
