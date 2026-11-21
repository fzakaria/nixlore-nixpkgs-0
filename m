From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tandoor Recipes before 2.7.4 SSRF via Nextcloud Storage WebDAV Client
Date: Sat, 21 Nov 2026 12:47:09 +0000
Message-ID: <591278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591278
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3582)

## [CVE-2026-133235](https://tracker.security.nixos.org/suggestions/by-id/75572) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-133235))

**8.3 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:N/VA:N/SC:H/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): High (H)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): None (N)
- Modified Subsequent System Impact Confidentiality (MSC): High (H)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**Tandoor Recipes before 2.7.4 SSRF via Nextcloud Storage WebDAV Client**
Tandoor Recipes before 2.7.4 contains a server-side request forgery vulnerability that allows space admins to reach internal hosts because Nextcloud.get_client builds WebDAV clients from Storage.url without calling safe_request. Attackers can create a NEXTCLOUD storage via POST /api/storage/ pointing at internal hosts, import a file, then call GET /api/get_recipe_file/<id>/ to read internal service or cloud metadata responses.

### References

- [GitHub Security Advisory (GHSA-qgw5-hm36-x26x)](https://github.com/TandoorRecipes/recipes/security/advisories/GHSA-qgw5-hm36-x26x) (`exploit`, `vendor-advisory`)
- https://github.com/TandoorRecipes/recipes/commit/fd7fbe4d61cf18623a77104018f5352702a2bb76 (`patch`)
- [recipes 2.7.4 Release Notes](https://github.com/TandoorRecipes/recipes/releases/tag/2.7.4) (`release-notes`)
- https://github.com/TandoorRecipes/recipes/blob/2.7.2/cookbook/provider/nextcloud.py#L17-L27 (`technical-description`)
- https://github.com/TandoorRecipes/recipes (`product`)
- [VulnCheck Advisory: Tandoor Recipes before 2.7.4 SSRF via Nextcloud Storage WebDAV Client](https://www.vulncheck.com/advisories/tandoor-recipes-before-2.7.4-ssrf-via-nextcloud-storage-webdav-client) (`third-party-advisory`)

## Affected packages

- `tandoor-recipes` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+tandoor-recipes+in%3Atitle))
  - 2.7.2@master
  - 2.7.2@release-26.05

## Affected package maintainers

@jvanbruegge, @ryand56

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591278
