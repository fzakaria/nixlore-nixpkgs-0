From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wavelog: Authenticated SSRF-to-Local-File-Read via LotW Import file:// Scheme
Date: Thu, 19 Nov 2026 12:32:41 +0000
Message-ID: <590432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590432
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3567)

## [CVE-2026-55505](https://tracker.security.nixos.org/suggestions/by-id/75096) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-55505))

**4.9 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:H/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): High (H)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Wavelog: Authenticated SSRF-to-Local-File-Read via LotW Import file:// Scheme**
Wavelog is web-based amateur radio logging software. Prior to 3.2.4, the application/controllers/Lotw.php import() workflow passes the lotw_download_url configuration value to curl without scheme validation, accepts file:// content, and writes the response to a predictable path under ./uploads/ that can be retrieved through an unauthenticated HTTP request. A standard user can trigger the LotW import, although changing lotw_download_url normally requires installer administrator access, and related vulnerabilities can remove that prerequisite. The same missing status-validation pattern affects the LotW lotw_users fetch helper and per-user download helper. This exposes files readable by the www-data user, including environment data, mounted secrets, and application configuration. This issue is fixed in version 3.2.4.

### References

- [https://github.com/wavelog/wavelog/security/advisories/GHSA-5xph-jv49-jjr8](https://github.com/wavelog/wavelog/security/advisories/GHSA-5xph-jv49-jjr8) (`x_refsource_CONFIRM`)
- [https://github.com/wavelog/wavelog/pull/3886](https://github.com/wavelog/wavelog/pull/3886) (`x_refsource_MISC`)
- [https://github.com/wavelog/wavelog/commit/6f16eaccea942e2fb91af4658ce4ae106087daec](https://github.com/wavelog/wavelog/commit/6f16eaccea942e2fb91af4658ce4ae106087daec) (`x_refsource_MISC`)
- [https://github.com/wavelog/wavelog/releases/tag/3.2.4](https://github.com/wavelog/wavelog/releases/tag/3.2.4) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## Affected packages

- `wavelog` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+wavelog+in%3Atitle))
  - 3.2.5@master
  - 2.4.2@release-26.05

## Affected package maintainers

@ethancedwards8

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/590432
