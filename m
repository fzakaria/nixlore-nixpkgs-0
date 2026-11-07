From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich: security issues < 3.2.0
Date: Sat, 07 Nov 2026 11:51:55 +0000
Message-ID: <584415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584415
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3375)

## [CVE-2026-77439](https://tracker.security.nixos.org/suggestions/by-id/66543) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-77439))

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Immich: Album Editor can escalate to Owner role and remove Owner-role members via unguarded API endpoints**
Immich is a self-hosted photo and video management solution. Prior to 3.0.3, an authenticated user with editor access to a shared album can change the existing owner's role because album member role updates do not protect the owner from modification. By demoting the owner and then promoting themselves, an editor can take ownership of the album, remove the original owner, and delete the album. This vulnerability is fixed in version 3.0.3.

### References

- [https://github.com/immich-app/immich/security/advisories/GHSA-c9mf-h82r-8p4j](https://github.com/immich-app/immich/security/advisories/GHSA-c9mf-h82r-8p4j) (`x_refsource_CONFIRM`)
- [https://github.com/immich-app/immich/pull/29883](https://github.com/immich-app/immich/pull/29883) (`x_refsource_MISC`)
- [https://github.com/immich-app/immich/commit/84dff19ca9a467752d848ff54763d62c04ebf960](https://github.com/immich-app/immich/commit/84dff19ca9a467752d848ff54763d62c04ebf960) (`x_refsource_MISC`)
- [https://github.com/immich-app/immich/releases/tag/v3.0.3](https://github.com/immich-app/immich/releases/tag/v3.0.3) (`x_refsource_MISC`)

## [CVE-2026-104867](https://tracker.security.nixos.org/suggestions/by-id/66707) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-104867))

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Immich calendar heatmap endpoint discloses cross-user activity through broken access control**
Immich is a high-performance self-hosted photo and video management solution. From 3.0.0 until 3.2.0, the GET /api/admin/users/{id}/calendar-heatmap route in server/src/controllers/user-admin.controller.ts uses the ordinary Permission.UserRead permission without an admin-route requirement, and UserAdminService.getCalendarHeatmap in server/src/services/user-admin.service.ts does not compare the authenticated user with the requested user identifier or perform a separate access check. Any authenticated non-admin user can therefore request another account's upload or capture-date activity heatmap for an arbitrary date range. AssetRepository.getCalendarHeatmap in server/src/repositories/asset.repository.ts filters by owner, date, and deletion state but not visibility, so the returned daily counts and total count include archived and locked assets. The route exposes counts and activity dates but does not return asset metadata or content, and it does not affect integrity or availability. This issue is fixed in version 3.2.0.

### References

- [https://github.com/immich-app/immich/security/advisories/GHSA-g82p-27g4-864h](https://github.com/immich-app/immich/security/advisories/GHSA-g82p-27g4-864h) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/immich-app/immich/pull/30310](https://github.com/immich-app/immich/pull/30310) (`x_refsource_MISC`)
- [https://github.com/immich-app/immich/commit/6c86d39f6d9955fc5e2998ce808e6f794b5ebd5e](https://github.com/immich-app/immich/commit/6c86d39f6d9955fc5e2998ce808e6f794b5ebd5e) (`x_refsource_MISC`)
- [https://github.com/immich-app/immich/commit/f68815e35f4677dbc3a8ff58a7402952672dfceb](https://github.com/immich-app/immich/commit/f68815e35f4677dbc3a8ff58a7402952672dfceb) (`x_refsource_MISC`)
- [https://github.com/immich-app/immich/releases/tag/v3.2.0](https://github.com/immich-app/immich/releases/tag/v3.2.0) (`x_refsource_MISC`)

## Affected packages

- `immich` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+immich+in%3Atitle))
  - 3.3.6@master
  - 2.7.5@release-26.05

## Affected package maintainers

@jvanbruegge, @Titaniumtown, @diogotcorreia, @Scrumplex, @dotlambda

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584415
