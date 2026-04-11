From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: goshs is Missing Write Protection for Parametric Data Values
Date: Sat, 11 Apr 2026 08:52:43 +0000
Message-ID: <508903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508903
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40188](https://nvd.nist.gov/vuln/detail/CVE-2026-40188)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1073)
- affected package maintainers: cc @SEIAROTg, @matthiasbeyer, @fabaff

## Description

goshs is a SimpleHTTPServer written in Go. From 1.0.7 to before 2.0.0-beta.4, the SFTP command rename sanitizes only the source path and not the destination, so it is possible to write outside of the root directory of the SFTP. This vulnerability is fixed in 2.0.0-beta.4.

## References

- [https://github.com/patrickhener/goshs/security/advisories/GHSA-2943-crp8-38xx](https://github.com/patrickhener/goshs/security/advisories/GHSA-2943-crp8-38xx) (`x_refsource_CONFIRM`)
- [https://github.com/patrickhener/goshs/commit/141c188ce270ffbec087844a50e5e695b7da7744](https://github.com/patrickhener/goshs/commit/141c188ce270ffbec087844a50e5e695b7da7744) (`x_refsource_MISC`)
- [https://github.com/patrickhener/goshs/releases/tag/v2.0.0-beta.4](https://github.com/patrickhener/goshs/releases/tag/v2.0.0-beta.4) (`x_refsource_MISC`)

**7.7 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:N/I:H/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)

Affected packages
- `goshs` (1.1.2@nixos-25.11, 1.1.4@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508903
