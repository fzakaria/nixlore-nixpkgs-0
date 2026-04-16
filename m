From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weblate: Improper access control for pending tasks in API
Date: Thu, 16 Apr 2026 07:48:50 +0000
Message-ID: <510512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510512
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33212](https://nvd.nist.gov/vuln/detail/CVE-2026-33212)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1130)
- affected package maintainers: cc @erictapen

## Description

Weblate is a web based localization tool. In versions prior to 5.17, the tasks API didn't verify user access for pending tasks. This could expose logs of in-progress operations to users who don't have access to given scope. The attacker needs to brute-force the random UUID of the task, so exploiting this is unlikely with the default API rate limits. This issue has been fixed in version 5.17.

## References

- [https://github.com/WeblateOrg/weblate/security/advisories/GHSA-vj45-x3pj-f4w4](https://github.com/WeblateOrg/weblate/security/advisories/GHSA-vj45-x3pj-f4w4) (`x_refsource_CONFIRM`)
- [https://github.com/WeblateOrg/weblate/commit/4e06b12cd05d087db68384e09d5f70fe883f2b70](https://github.com/WeblateOrg/weblate/commit/4e06b12cd05d087db68384e09d5f70fe883f2b70) (`x_refsource_MISC`)

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `weblate` (5.15.1@nixos-25.11, 5.16.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510512
