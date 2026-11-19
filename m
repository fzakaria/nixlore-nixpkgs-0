From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wavelog: Authenticated Arbitrary File Deletion via QSL Image Filename Path Traversal
Date: Thu, 19 Nov 2026 12:32:15 +0000
Message-ID: <590423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590423
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3558)

## [CVE-2026-55506](https://tracker.security.nixos.org/suggestions/by-id/74845) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-55506))

**9.6 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Wavelog: Authenticated Arbitrary File Deletion via QSL Image Filename Path Traversal**
Wavelog is web-based amateur radio logging software. Prior to 2.5, the filename parameter accepted by POST /qsl/addQsoToQsl in application/controllers/Qsl.php addQsoToQsl() is stored without rejecting directory separators or relative path components, and POST /qsl/delete reaches application/models/Qsl_model.php deleteQsl(), which passes the planted qsl_images filename to unlink(). A standard authenticated user can associate the malicious filename with the user's own QSO, satisfy the ownership check, escape the per-user QSL image directory, and delete files writable by the PHP worker. Deleting configuration or operational files can cause denial of service, while deleting installer gate files can reopen the unauthenticated installer and enable application identity takeover through attacker-controlled database configuration. This issue is fixed in version 2.5.

### References

- [https://github.com/wavelog/wavelog/security/advisories/GHSA-gxjg-q5fc-94q3](https://github.com/wavelog/wavelog/security/advisories/GHSA-gxjg-q5fc-94q3) (`x_refsource_CONFIRM`)
- [https://github.com/wavelog/wavelog/pull/3250](https://github.com/wavelog/wavelog/pull/3250) (`x_refsource_MISC`)
- [https://github.com/wavelog/wavelog/commit/73023a2cdda5ef9b0c2f1b8a09bbd5a5fc2f1a80](https://github.com/wavelog/wavelog/commit/73023a2cdda5ef9b0c2f1b8a09bbd5a5fc2f1a80) (`x_refsource_MISC`)
- [https://github.com/wavelog/wavelog/releases/tag/2.5](https://github.com/wavelog/wavelog/releases/tag/2.5) (`x_refsource_MISC`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/590423
