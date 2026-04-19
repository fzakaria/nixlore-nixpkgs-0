From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firebird: Path Traversal + Arbitrary File Write Leads to Remote Code Execution
Date: Sun, 19 Apr 2026 15:24:51 +0000
Message-ID: <511431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511431
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40342](https://nvd.nist.gov/vuln/detail/CVE-2026-40342)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1162)
- affected package maintainers: cc @MarcWeber, @bbenno

## Description

Firebird is an open-source relational database management system. In versions prior to 5.0.4, 4.0.7 and 3.0.14, the external engine plugin loader concatenates a user-supplied engine name into a filesystem path without filtering path separators or .. components. An authenticated user with CREATE FUNCTION privileges can use a crafted ENGINE name to load an arbitrary shared library from anywhere on the filesystem via path traversal. The library's initialization code executes immediately during loading, before Firebird validates the module, achieving code execution as the server's OS account. This issue has been fixed in versions 5.0.4, 4.0.7 and 3.0.14.

## References

- [https://github.com/FirebirdSQL/firebird/security/advisories/GHSA-7pxc-h3rv-r257](https://github.com/FirebirdSQL/firebird/security/advisories/GHSA-7pxc-h3rv-r257) (`x_refsource_CONFIRM`)

**10.0 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `firebird` (4.0.6@nixos-25.11, 4.0.6@nixos-unstable)
- `firebird_3` (3.0.13@nixos-25.11, 3.0.13@nixos-unstable)
- `firebird_4` (4.0.6@nixos-25.11, 4.0.6@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511431
