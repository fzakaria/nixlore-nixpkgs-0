From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weblate: Remote code execution during backup restoration
Date: Thu, 16 Apr 2026 07:48:56 +0000
Message-ID: <510516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510516
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33435](https://nvd.nist.gov/vuln/detail/CVE-2026-33435)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1133)
- affected package maintainers: cc @erictapen

## Description

Weblate is a web based localization tool. In versions prior to 5.17, the project backup didn't filter Git and Mercurial configuration files which could lead to remote code execution under certain circumstances. This issue has been fixed in version 5.17. If developers are unable to update immediately, they can limit the scope of the vulnerability by restricting access to the project backup, as it is only accessible to users who can create projects.

## References

- [https://github.com/WeblateOrg/weblate/security/advisories/GHSA-558g-h753-6m33](https://github.com/WeblateOrg/weblate/security/advisories/GHSA-558g-h753-6m33) (`x_refsource_CONFIRM`)
- [https://github.com/WeblateOrg/weblate/pull/18549](https://github.com/WeblateOrg/weblate/pull/18549) (`x_refsource_MISC`)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:H/PR:H/UI:N/S:C/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `weblate` (5.15.1@nixos-25.11, 5.16.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510516
