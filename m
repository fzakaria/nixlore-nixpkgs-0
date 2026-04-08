From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tandoor has a Stored CSS Injection via <style> Tag in Recipe Instructions (API-Level)
Date: Wed, 08 Apr 2026 11:57:20 +0000
Message-ID: <507879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507879
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35046](https://nvd.nist.gov/vuln/detail/CVE-2026-35046)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0959)

## Description

Tandoor Recipes is an application for managing recipes, planning meals, and building shopping lists. Prior to 2.6.4, Tandoor Recipes allows authenticated users to inject arbitrary <style> tags into recipe step instructions. The bleach.clean() sanitizer explicitly whitelists the <style> tag, causing the backend to persist and serve unsanitized CSS payloads via the API. Any client consuming instructions_markdown from the API and rendering it as HTML without additional sanitization will execute attacker-controlled CSS — enabling UI redressing, phishing overlays, visual defacement, and CSS-based data exfiltration. This vulnerability is fixed in 2.6.4.

## References

- [https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-9hhh-g2fc-r8x2](https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-9hhh-g2fc-r8x2) (`x_refsource_CONFIRM`)
- [https://github.com/TandoorRecipes/recipes/releases/tag/2.6.4](https://github.com/TandoorRecipes/recipes/releases/tag/2.6.4) (`x_refsource_MISC`)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:L/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `tandoor-recipes` (2.6.0@nixos-25.11, 2.6.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507879
