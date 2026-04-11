From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vikunja has Missing Authorization on CalDAV Task Read
Date: Sat, 11 Apr 2026 08:51:28 +0000
Message-ID: <508888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508888
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35598](https://nvd.nist.gov/vuln/detail/CVE-2026-35598)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1058)
- affected package maintainers: cc @leona-ya, @adamcstephens, @kolaente

## Description

Vikunja is an open-source self-hosted task management platform. Prior to 2.3.0, the CalDAV GetResource and GetResourcesByList methods fetch tasks by UID from the database without verifying that the authenticated user has access to the task's project. Any authenticated CalDAV user who knows (or guesses) a task UID can read the full task data from any project on the instance. This vulnerability is fixed in 2.3.0.

## References

- [https://github.com/go-vikunja/vikunja/security/advisories/GHSA-48ch-p4gq-x46x](https://github.com/go-vikunja/vikunja/security/advisories/GHSA-48ch-p4gq-x46x) (`x_refsource_CONFIRM`)
- [https://github.com/go-vikunja/vikunja/pull/2579](https://github.com/go-vikunja/vikunja/pull/2579) (`x_refsource_MISC`)
- [https://github.com/go-vikunja/vikunja/commit/879462d717351fe5d276ddec5246bdec31b41661](https://github.com/go-vikunja/vikunja/commit/879462d717351fe5d276ddec5246bdec31b41661) (`x_refsource_MISC`)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `vikunja` (2.2.2@nixos-25.11, 2.2.2@nixos-unstable)
- `vikunja-desktop` (2.2.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508888
