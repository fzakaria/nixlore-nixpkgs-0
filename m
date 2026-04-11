From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vikunja has an iCalendar Property Injection via CRLF in CalDAV Task Output
Date: Sat, 11 Apr 2026 08:50:45 +0000
Message-ID: <508876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508876
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35601](https://nvd.nist.gov/vuln/detail/CVE-2026-35601)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1046)
- affected package maintainers: cc @leona-ya, @adamcstephens

## Description

Vikunja is an open-source self-hosted task management platform. Prior to 2.3.0, the CalDAV output generator builds iCalendar VTODO entries via raw string concatenation without applying RFC 5545 TEXT value escaping. User-controlled task titles containing CRLF characters break the iCalendar property boundary, allowing injection of arbitrary iCalendar properties such as ATTACH, VALARM, or ORGANIZER. This vulnerability is fixed in 2.3.0.

## References

- [https://github.com/go-vikunja/vikunja/security/advisories/GHSA-2g7h-7rqr-9p4r](https://github.com/go-vikunja/vikunja/security/advisories/GHSA-2g7h-7rqr-9p4r) (`x_refsource_CONFIRM`)
- [https://github.com/go-vikunja/vikunja/pull/2580](https://github.com/go-vikunja/vikunja/pull/2580) (`x_refsource_MISC`)

**4.1 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:C/C:N/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `vikunja` (2.2.2@nixos-25.11, 2.2.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508876
