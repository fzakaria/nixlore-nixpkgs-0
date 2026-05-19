From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Joplin: Path traversal in OneNote importer allows overwriting arbitrary files
Date: Tue, 19 May 2026 09:44:40 +0000
Message-ID: <521887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521887
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-22810](https://nvd.nist.gov/vuln/detail/CVE-2026-22810)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1671)
- affected package maintainers: cc @fugidev

## Description

Joplin is an open source note-taking and to-do application that organises notes and lists into notebooks. Versions prior to 3.5.7 contain a path traversal vulnerability in the importer which allows overwriting arbitrary files on disk. The OneNote converter does not sanitize the names of embedded files before writing them to disk. As a result, it's possible for an attacker to create a malicious .one file that includes file names containing ../../, that are then interpreted as part of the target path when extracting attachments from the .one file. This issue has been patched in version 3.5.7.

## References

- [https://github.com/laurent22/joplin/security/advisories/GHSA-gcmj-c9gg-9vh6](https://github.com/laurent22/joplin/security/advisories/GHSA-gcmj-c9gg-9vh6) (`x_refsource_CONFIRM`)
- [https://github.com/laurent22/joplin/pull/13736](https://github.com/laurent22/joplin/pull/13736) (`x_refsource_MISC`)
- [https://github.com/laurent22/joplin/commit/791668455e1aae50501ff57ea4783b3fba9d377c](https://github.com/laurent22/joplin/commit/791668455e1aae50501ff57ea4783b3fba9d377c) (`x_refsource_MISC`)
- [https://github.com/laurent22/joplin/releases/tag/v3.5.7](https://github.com/laurent22/joplin/releases/tag/v3.5.7) (`x_refsource_MISC`)

**8.2 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

Affected packages
- `joplin-desktop` (3.5.12@nixos-25.11, 3.5.13@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521887
