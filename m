From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vikunja Affected by Privilege Escalation via Project Reparenting
Date: Sat, 11 Apr 2026 08:51:11 +0000
Message-ID: <508884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508884
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35595](https://nvd.nist.gov/vuln/detail/CVE-2026-35595)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1054)
- affected package maintainers: cc @leona-ya, @adamcstephens

## Description

Vikunja is an open-source self-hosted task management platform. Prior to 2.3.0, the CanUpdate check at pkg/models/project_permissions.go:139-148 only requires CanWrite on the new parent project when changing parent_project_id. However, Vikunja's permission model uses a recursive CTE that walks up the project hierarchy to compute permissions. Moving a project under a different parent changes the permission inheritance chain. When a user has inherited Write access (from a parent project share) and reparents the child project under their own project tree, the CTE resolves their ownership of the new parent as Admin (permission level 2) on the moved project. This vulnerability is fixed in 2.3.0.

## References

- [https://github.com/go-vikunja/vikunja/security/advisories/GHSA-2vq4-854f-5c72](https://github.com/go-vikunja/vikunja/security/advisories/GHSA-2vq4-854f-5c72) (`x_refsource_CONFIRM`)
- [https://github.com/go-vikunja/vikunja/pull/2583](https://github.com/go-vikunja/vikunja/pull/2583) (`x_refsource_MISC`)
- [https://github.com/go-vikunja/vikunja/commit/c03d682f48aff890eeb3c8b41d38226069722827](https://github.com/go-vikunja/vikunja/commit/c03d682f48aff890eeb3c8b41d38226069722827) (`x_refsource_MISC`)

**8.3 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)

Affected packages
- `vikunja` (2.2.2@nixos-25.11, 2.2.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508884
