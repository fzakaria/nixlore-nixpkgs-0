From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vikunja has HTML Injection via Task Titles in Overdue Email Notifications
Date: Sat, 11 Apr 2026 08:51:25 +0000
Message-ID: <508887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508887
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35600](https://nvd.nist.gov/vuln/detail/CVE-2026-35600)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1057)
- affected package maintainers: cc @leona-ya, @adamcstephens

## Description

Vikunja is an open-source self-hosted task management platform. Prior to 2.3.0, task titles are embedded directly into Markdown link syntax in overdue email notifications without escaping Markdown special characters. When rendered by goldmark and sanitized by bluemonday (which allows <a> and <img> tags), injected Markdown constructs produce phishing links and tracking pixels in legitimate notification emails. This vulnerability is fixed in 2.3.0.

## References

- [https://github.com/go-vikunja/vikunja/security/advisories/GHSA-45q4-x4r9-8fqj](https://github.com/go-vikunja/vikunja/security/advisories/GHSA-45q4-x4r9-8fqj) (`x_refsource_CONFIRM`)
- [https://github.com/go-vikunja/vikunja/pull/2580](https://github.com/go-vikunja/vikunja/pull/2580) (`x_refsource_MISC`)
- [https://github.com/go-vikunja/vikunja/commit/0f3730d045f20e261e3cdfc6d93c325653395b64](https://github.com/go-vikunja/vikunja/commit/0f3730d045f20e261e3cdfc6d93c325653395b64) (`x_refsource_MISC`)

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
- `vikunja` (2.2.2@nixos-25.11, 2.2.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508887
