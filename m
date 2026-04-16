From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Composer is vulnerable to Command Injection via Malicious Perforce Repository
Date: Thu, 16 Apr 2026 07:35:39 +0000
Message-ID: <510499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510499
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40176](https://nvd.nist.gov/vuln/detail/CVE-2026-40176)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1119)

## Description

Composer is a dependency manager for PHP. Versions 1.0 through 2.2.26 and 2.3 through 2.9.5 contain a command injection vulnerability in the Perforce::generateP4Command() method, which constructs shell commands by interpolating user-supplied Perforce connection parameters (port, user, client) without proper escaping. An attacker can inject arbitrary commands through these values in a malicious composer.json declaring a Perforce VCS repository, leading to command execution in the context of the user running Composer, even if Perforce is not installed. VCS repositories are only loaded from the root composer.json or the composer config directory, so this cannot be exploited through composer.json files of packages installed as dependencies. Users are at risk if they run Composer commands on untrusted projects with attacker-supplied composer.json files. This issue has been fixed in Composer 2.2.27 (2.2 LTS) and 2.9.6 (mainline).

## References

- [https://github.com/composer/composer/security/advisories/GHSA-wg36-wvj6-r67p](https://github.com/composer/composer/security/advisories/GHSA-wg36-wvj6-r67p) (`x_refsource_CONFIRM`)
- [https://github.com/composer/composer/releases/tag/2.9.6](https://github.com/composer/composer/releases/tag/2.9.6) (`x_refsource_MISC`)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `phpPackages.composer` (2.8.12@nixos-25.11, 2.9.5@nixos-unstable)
- `php82Packages.composer` (2.8.12@nixos-25.11, 2.9.5@nixos-unstable)
- `php83Packages.composer` (2.8.12@nixos-25.11, 2.9.5@nixos-unstable)
- `php84Packages.composer` (2.8.12@nixos-25.11, 2.9.5@nixos-unstable)
- `php85Packages.composer` (2.8.12@nixos-25.11, 2.9.5@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510499
