From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Composer has Command Injection via Malicious Perforce Reference
Date: Thu, 16 Apr 2026 07:35:32 +0000
Message-ID: <510498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510498
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40261](https://nvd.nist.gov/vuln/detail/CVE-2026-40261)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1118)

## Description

Composer is a dependency manager for PHP. Versions 1.0 through 2.2.26 and 2.3 through 2.9.5 contain a command injection vulnerability in the Perforce::syncCodeBase() method, which appends the $sourceReference parameter to a shell command without proper escaping, and additionally in the Perforce::generateP4Command() method as in GHSA-wg36-wvj6-r67p / CVE-2026-40176, which interpolates user-supplied Perforce connection parameters (port, user, client) from the source url field without proper escaping. An attacker can inject arbitrary commands through crafted source reference or source url values containing shell metacharacters, even if Perforce is not installed. Unlike CVE-2026-40176, the source reference and url are provided as part of package metadata, meaning any compromised or malicious Composer repository can serve package metadata declaring perforce as a source type with malicious values. This vulnerability is exploitable when installing or updating dependencies from source, including the default behavior when installing dev-prefixed versions. This issue has been fixed in Composer 2.2.27 (2.2 LTS) and 2.9.6 (mainline). If developers are unable to immediately update, they can avoid installing dependencies from source by using --prefer-dist or the preferred-install: dist config setting, and only use trusted Composer repositories as a workaround.

## References

- [https://github.com/composer/composer/security/advisories/GHSA-gqw4-4w2p-838q](https://github.com/composer/composer/security/advisories/GHSA-gqw4-4w2p-838q) (`x_refsource_CONFIRM`)
- [https://github.com/composer/composer/releases/tag/2.9.6](https://github.com/composer/composer/releases/tag/2.9.6) (`x_refsource_MISC`)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/510498
