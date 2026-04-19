From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firebird has Pre-Auth DOS when Processing Out of Order CNCT_specific_data Segments
Date: Sun, 19 Apr 2026 15:24:45 +0000
Message-ID: <511428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511428
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27890](https://nvd.nist.gov/vuln/detail/CVE-2026-27890)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1159)
- affected package maintainers: cc @MarcWeber, @bbenno

## Description

Firebird is an open-source relational database management system. In versions prior to 5.0.4, 4.0.7 and 3.0.14, when processing CNCT_specific_data segments during authentication, the server assumes segments arrive in strictly ascending order. If segments arrive out of order, the Array class's grow() method computes a negative size value, causing a SIGSEGV crash. An unauthenticated attacker who knows only the server's IP and port can exploit this to crash the server. This issue has been fixed in versions 5.0.4, 4.0.7 and 3.0.14.

## References

- [https://github.com/FirebirdSQL/firebird/security/advisories/GHSA-6crx-4g37-7j49](https://github.com/FirebirdSQL/firebird/security/advisories/GHSA-6crx-4g37-7j49) (`x_refsource_CONFIRM`)

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:L/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)

Affected packages
- `firebird` (4.0.6@nixos-25.11, 4.0.6@nixos-unstable)
- `firebird_3` (3.0.13@nixos-25.11, 3.0.13@nixos-unstable)
- `firebird_4` (4.0.6@nixos-25.11, 4.0.6@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511428
