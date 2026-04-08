From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Tandoor_Recipes_=E2=80=94_`amount`/`unit`_bypass_serializer_in_?= =?utf-8?q?`food/{id}/shopping/`?=
Date: Wed, 08 Apr 2026 11:55:23 +0000
Message-ID: <507877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507877
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35489](https://nvd.nist.gov/vuln/detail/CVE-2026-35489)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0957)

## Description

Tandoor Recipes is an application for managing recipes, planning meals, and building shopping lists. Prior to 2.6.4, the POST /api/food/{id}/shopping/ endpoint reads amount and unit directly from request.data and passes them without validation to ShoppingListEntry.objects.create(). Invalid amount values (non-numeric strings) cause an unhandled exception and HTTP 500. A unit ID from a different Space can be associated cross-space, leaking foreign-key references across tenant boundaries. All other endpoints creating ShoppingListEntry use ShoppingListEntrySerializer, which validates and sanitizes these fields. This vulnerability is fixed in 2.6.4.

## References

- [https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-8w8h-3pv2-3554](https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-8w8h-3pv2-3554) (`x_refsource_CONFIRM`)
- [https://github.com/TandoorRecipes/recipes/releases/tag/2.6.4](https://github.com/TandoorRecipes/recipes/releases/tag/2.6.4) (`x_refsource_MISC`)
- https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-8w8h-3pv2-3554 (`exploit`)

**7.3 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:L/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)

Affected packages
- `tandoor-recipes` (2.6.0@nixos-25.11, 2.6.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507877
