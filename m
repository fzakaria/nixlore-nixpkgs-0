From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: icalendar: Denial of service via unbounded VALARM REPEAT expansion
Date: Thu, 24 Sep 2026 11:38:22 +0000
Message-ID: <566485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566485
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2745)

## [CVE-2026-77399](https://nvd.nist.gov/vuln/detail/CVE-2026-77399)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**icalendar: Denial of service via unbounded VALARM REPEAT expansion**
icalendar is an RFC 5545 compatible parser and generator of iCalendar files for Python. From 6.1.0 until 7.2.2, vInt.from_ical accepts an attacker-controlled VALARM REPEAT value and applications that request alarm times can eagerly expand it without an application-level limit. Alarms.times and Alarms.active reach the unbounded expansion in versions starting with 6.1.0, while Alarm.triggers adds a second affected path starting with 7.0.0. Parsing alone does not trigger the issue, but accessing these properties can consume excessive CPU time and heap memory and terminate or stall a service. This issue is fixed in version 7.2.2.

### References

- [https://github.com/collective/icalendar/security/advisories/GHSA-qjcq-q7h7-r74v](https://github.com/collective/icalendar/security/advisories/GHSA-qjcq-q7h7-r74v) (`x_refsource_CONFIRM`)
- [https://github.com/collective/icalendar/pull/1571](https://github.com/collective/icalendar/pull/1571) (`x_refsource_MISC`)
- [https://github.com/collective/icalendar/commit/157f85137c65565a308bbcf4fdcc7d8ebce01267](https://github.com/collective/icalendar/commit/157f85137c65565a308bbcf4fdcc7d8ebce01267) (`x_refsource_MISC`)
- [https://github.com/collective/icalendar/commit/cddd37226adbc52cca52a399f61d38a378221219](https://github.com/collective/icalendar/commit/cddd37226adbc52cca52a399f61d38a378221219) (`x_refsource_MISC`)
- [https://github.com/collective/icalendar/releases/tag/v7.2.2](https://github.com/collective/icalendar/releases/tag/v7.2.2) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.icalendar` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.icalendar+in%3Atitle+-%3E+in%3Atitle))
- `python314Packages.icalendar` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.icalendar+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @olcai

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/566485
