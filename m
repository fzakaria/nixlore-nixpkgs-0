From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HomeBox has Unauthorized API Access via Retained defaultGroup ID After Group Access Revocation
Date: Sun, 19 Apr 2026 15:07:22 +0000
Message-ID: <511416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511416
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40196](https://nvd.nist.gov/vuln/detail/CVE-2026-40196)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1153)

## Description

HomeBox is a home inventory and organization system. Versions prior to 0.25.0 contain a vulnerability where the defaultGroup ID remained permanently assigned to a user after being invited to a group, even after their access to that group was revoked. While the web interface correctly enforced the access revocation and prevented the user from viewing or modifying the group's contents, the API did not. Because the original group ID persisted as the user's defaultGroup, and this value was not properly validated when the X-Tenant header was omitted, the user could still perform full CRUD operations on the group's collections through the API, bypassing the intended access controls. This issue has been fixed in version 0.25.0.

## References

- [https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-6pvm-v73p-p6m9](https://github.com/sysadminsmedia/homebox/security/advisories/GHSA-6pvm-v73p-p6m9) (`x_refsource_CONFIRM`)
- [https://github.com/sysadminsmedia/homebox/releases/tag/v0.25.0](https://github.com/sysadminsmedia/homebox/releases/tag/v0.25.0) (`x_refsource_MISC`)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)

Affected packages
- `homebox` (0.24.0@nixos-25.11, 0.24.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511416
