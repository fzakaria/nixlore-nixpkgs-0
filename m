From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Weblate's API Token Not Invalidated on Password Change
Date: Fri, 08 May 2026 10:35:11 +0000
Message-ID: <518006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518006
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41519](https://nvd.nist.gov/vuln/detail/CVE-2026-41519)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1431)
- affected package maintainers: cc @erictapen

## Description

Weblate is a web based localization tool. Prior to version 5.17.1, when a user changes their password, browser sessions are correctly invalidated via "cycle_session_keys()", but DRF API tokens ("wlu_*" prefix) stored in "authtoken_token" are not revoked. This issue has been patched in version 5.17.1.

## References

- [https://github.com/WeblateOrg/weblate/security/advisories/GHSA-6j8j-4qp3-36p2](https://github.com/WeblateOrg/weblate/security/advisories/GHSA-6j8j-4qp3-36p2) (`x_refsource_CONFIRM`)
- [https://github.com/WeblateOrg/weblate/pull/19057](https://github.com/WeblateOrg/weblate/pull/19057) (`x_refsource_MISC`)
- [https://github.com/WeblateOrg/weblate/commit/649a2da81700542f95c0807b3c625fc3bb0eaf95](https://github.com/WeblateOrg/weblate/commit/649a2da81700542f95c0807b3c625fc3bb0eaf95) (`x_refsource_MISC`)

**4.2 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

Affected packages
- `weblate` (5.15.1@nixos-25.11, 5.17@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/518006
