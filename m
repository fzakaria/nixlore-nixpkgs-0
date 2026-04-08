From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tandoor Recipes Affected by Private Recipe Exposure and Unauthorized Modification
Date: Wed, 08 Apr 2026 11:56:12 +0000
Message-ID: <507878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507878
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35045](https://nvd.nist.gov/vuln/detail/CVE-2026-35045)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0958)

## Description

Tandoor Recipes is an application for managing recipes, planning meals, and building shopping lists. Prior to 2.6.4, the PUT /api/recipe/batch_update/ endpoint in Tandoor Recipes allows any authenticated user within a Space to modify any recipe in that Space, including recipes marked as private by other users. This bypasses all object-level authorization checks enforced on standard single-recipe endpoints (PUT /api/recipe/{id}/), enabling forced exposure of private recipes, unauthorized self-grant of access via the shared list, and metadata tampering. This vulnerability is fixed in 2.6.4.

## References

- [https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-v8x3-w674-55p5](https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-v8x3-w674-55p5) (`x_refsource_CONFIRM`)
- [https://github.com/TandoorRecipes/recipes/releases/tag/2.6.4](https://github.com/TandoorRecipes/recipes/releases/tag/2.6.4) (`x_refsource_MISC`)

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
- `tandoor-recipes` (2.6.0@nixos-25.11, 2.6.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507878
