From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Audiobookshelf: Collection endpoints bypass library access controls exposing restricted library data
Date: Tue, 12 May 2026 11:45:25 +0000
Message-ID: <519358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519358
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42884](https://nvd.nist.gov/vuln/detail/CVE-2026-42884)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1499)
- affected package maintainers: cc @tebriel, @jvanbruegge, @adamcstephens

## Description

Audiobookshelf is a self-hosted audiobook and podcast server. Prior to 2.32.2, the GET /api/collections and GET /api/collections/:id endpoints return collections from all libraries without checking whether the requesting user has access to each collection's library. An authenticated user with access to any library can enumerate and read collections (including full book metadata) from libraries they are explicitly restricted from accessing. This vulnerability is fixed in 2.32.2.

## References

- [https://github.com/advplyr/audiobookshelf/security/advisories/GHSA-rxw2-h55w-ffmh](https://github.com/advplyr/audiobookshelf/security/advisories/GHSA-rxw2-h55w-ffmh) (`x_refsource_CONFIRM`)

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

Affected packages
- `audiobookshelf` (2.32.0@nixos-25.11, 2.34.0@nixos-unstable)
- `pkgsRocm.audiobookshelf` (2.34.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519358
