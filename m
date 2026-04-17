From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SiYuan: Publish Reader Path Traversal Delete via `removeUnusedAttributeView`
Date: Fri, 17 Apr 2026 12:17:16 +0000
Message-ID: <510878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510878
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40318](https://nvd.nist.gov/vuln/detail/CVE-2026-40318)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1147)
- affected package maintainers: cc @L-Trump, @TomaSajt

## Description

SiYuan is an open-source personal knowledge management system. In versions 3.6.3 and prior, the /api/av/removeUnusedAttributeView endpoint constructs a filesystem path using the user-controlled id parameter without validation or path boundary enforcement. An attacker can inject path traversal sequences such as ../ into the id value to escape the intended directory and delete arbitrary .json files on the server, including global configuration files and workspace metadata. This issue has been fixed in version 3.6.4.

## References

- [https://github.com/siyuan-note/siyuan/security/advisories/GHSA-vw86-c94w-v3x4](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-vw86-c94w-v3x4) (`x_refsource_CONFIRM`)
- [https://github.com/siyuan-note/siyuan/releases/tag/v3.6.4](https://github.com/siyuan-note/siyuan/releases/tag/v3.6.4) (`x_refsource_MISC`)

**8.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:N/I:L/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)

Affected packages
- `siyuan` (3.6.2@nixos-25.11, 3.6.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510878
