From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Concurrent modification of RPZ data can lead to denial of servce
Date: Thu, 23 Apr 2026 09:34:21 +0000
Message-ID: <512709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512709
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33259](https://nvd.nist.gov/vuln/detail/CVE-2026-33259)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1238)
- affected package maintainers: cc @rnhmjoj

## Description

Having many concurrent transfers of the same RPZ can lead to inconsistent RPZ data, use after free and/or a crash of the recursor. Normally concurrent transfers of the same RPZ zone can only occur with a malfunctioning RPZ provider.

## References

- https://docs.powerdns.com/recursor/security-advisories/powerdns-advisory-powerdns-2026-03.html

**5.0 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:H/UI:N/S:U/C:N/I:L/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)

Affected packages
- `pdns-recursor` (5.2.8@nixos-25.11, 5.4.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512709
