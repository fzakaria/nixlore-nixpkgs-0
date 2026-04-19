From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firebird has a buffer overflow when parsing corrupted slice packets
Date: Sun, 19 Apr 2026 15:26:36 +0000
Message-ID: <511458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511458
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33337](https://nvd.nist.gov/vuln/detail/CVE-2026-33337)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1189)
- affected package maintainers: cc @MarcWeber, @bbenno

## Description

Firebird is an open-source relational database management system. In versions prior to 5.0.4, 4.0.7 and 3.0.14, when deserializing a slice packet, the xdr_datum() function does not validate that a cstring length conforms to the slice descriptor bounds, allowing a cstring longer than the allocated buffer to overflow it. An unauthenticated attacker can exploit this by sending a crafted packet to the server, potentially causing a crash or other security impact. This issue has been fixed in versions 5.0.4, 4.0.7 and 3.0.14.

## References

- [https://github.com/FirebirdSQL/firebird/security/advisories/GHSA-89mq-229g-x47p](https://github.com/FirebirdSQL/firebird/security/advisories/GHSA-89mq-229g-x47p) (`x_refsource_CONFIRM`)
- [https://github.com/FirebirdSQL/firebird/releases/tag/v3.0.14](https://github.com/FirebirdSQL/firebird/releases/tag/v3.0.14) (`x_refsource_MISC`)
- [https://github.com/FirebirdSQL/firebird/releases/tag/v4.0.7](https://github.com/FirebirdSQL/firebird/releases/tag/v4.0.7) (`x_refsource_MISC`)
- [https://github.com/FirebirdSQL/firebird/releases/tag/v5.0.4](https://github.com/FirebirdSQL/firebird/releases/tag/v5.0.4) (`x_refsource_MISC`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `firebird` (4.0.6@nixos-25.11, 4.0.6@nixos-unstable)
- `firebird_3` (3.0.13@nixos-25.11, 3.0.13@nixos-unstable)
- `firebird_4` (4.0.6@nixos-25.11, 4.0.6@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511458
