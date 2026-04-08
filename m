From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pi-hole FTL: CLI API sessions can import Teleporter archives and modify configuration
Date: Wed, 08 Apr 2026 12:22:04 +0000
Message-ID: <507915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507915
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35491](https://nvd.nist.gov/vuln/detail/CVE-2026-35491)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0994)
- affected package maintainers: cc @averyvigolo

## Description

FTLDNS (pihole-FTL) provides an interactive API and also generates statistics for Pi-hole's Web interface. From 6.0 to before 6.6, Pi-hole FTL supports a CLI password feature (webserver.api.cli_pw) that creates “CLI” API sessions intended to be read-only for configuration changes. While /api/config correctly blocks CLI sessions from mutating configuration, /api/teleporter allowed Teleporter imports for CLI sessions, enabling a CLI-scoped session to overwrite configuration via a Teleporter archive (authorization bypass). This vulnerability is fixed in 6.6.

## References

- [https://github.com/pi-hole/FTL/security/advisories/GHSA-r7g8-3fj7-m5qq](https://github.com/pi-hole/FTL/security/advisories/GHSA-r7g8-3fj7-m5qq) (`x_refsource_CONFIRM`)

**6.1 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:L
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): Low (L)

Affected packages
- `pihole-ftl` (6.2.3@nixos-25.11, 6.4.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507915
