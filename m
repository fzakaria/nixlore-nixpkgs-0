From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weblate has an argument injection in management console
Date: Thu, 16 Apr 2026 07:48:46 +0000
Message-ID: <510510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510510
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-24126](https://nvd.nist.gov/vuln/detail/CVE-2026-24126)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1128)
- affected package maintainers: cc @erictapen

## Description

Weblate is a web based localization tool. Prior to 5.16.0, the SSH management console did not validate the passed input while adding the SSH host key, which could lead to an argument injection to `ssh-add`. Version 5.16.0 fixes the issue. As a workaround, properly limit access to the management console.

## References

- [https://github.com/WeblateOrg/weblate/security/advisories/GHSA-33fm-6gp7-4p47](https://github.com/WeblateOrg/weblate/security/advisories/GHSA-33fm-6gp7-4p47) (`x_refsource_CONFIRM`)
- [https://github.com/WeblateOrg/weblate/pull/17722](https://github.com/WeblateOrg/weblate/pull/17722) (`x_refsource_MISC`)
- [https://github.com/WeblateOrg/weblate/commit/78773cc141ce0a97900c11341e6cf856451395fd](https://github.com/WeblateOrg/weblate/commit/78773cc141ce0a97900c11341e6cf856451395fd) (`x_refsource_MISC`)

**6.6 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:C/C:L/I:L/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)

Affected packages
- `weblate` (5.15.1@nixos-25.11, 5.15.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510510
