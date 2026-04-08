From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Tandoor_Recipes_=E2=80=94_CustomIsShared_permits_DELETE/PUT_on_?= =?utf-8?q?RecipeBook_by_shared_(read-only)_users?=
Date: Wed, 08 Apr 2026 11:52:45 +0000
Message-ID: <507876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507876
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35488](https://nvd.nist.gov/vuln/detail/CVE-2026-35488)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0956)

## Description

Tandoor Recipes is an application for managing recipes, planning meals, and building shopping lists. Prior to 2.6.4, RecipeBookViewSet and RecipeBookEntryViewSet use CustomIsShared as an alternative permission class, but CustomIsShared.has_object_permission() returns True for all HTTP methods — including DELETE, PUT, and PATCH — without checking request.method in SAFE_METHODS. Any user who is in the shared list of a RecipeBook can delete or overwrite it, even though shared access is semantically read-only. This vulnerability is fixed in 2.6.4.

## References

- [https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-xvmf-cfrq-4j8f](https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-xvmf-cfrq-4j8f) (`x_refsource_CONFIRM`)
- [https://github.com/TandoorRecipes/recipes/releases/tag/2.6.4](https://github.com/TandoorRecipes/recipes/releases/tag/2.6.4) (`x_refsource_MISC`)

**8.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `tandoor-recipes` (2.6.0@nixos-25.11, 2.6.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507876
