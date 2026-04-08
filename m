From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: File Browser has an access rule bypass via HasPrefix without trailing separator in path matching
Date: Wed, 08 Apr 2026 12:19:00 +0000
Message-ID: <507885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507885
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35605](https://nvd.nist.gov/vuln/detail/CVE-2026-35605)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0965)
- affected package maintainers: cc @HritwikSinghal

## Description

File Browser is a file managing interface for uploading, deleting, previewing, renaming, and editing files within a specified directory. Prior to 2.63.1, the Matches() function in rules/rules.go uses strings.HasPrefix() without a trailing directory separator when matching paths against access rules. A rule for /uploads also matches /uploads_backup/, granting or denying access to unintended directories.  This vulnerability is fixed in 2.63.1.

## References

- [https://github.com/filebrowser/filebrowser/security/advisories/GHSA-5q48-q4fm-g3m6](https://github.com/filebrowser/filebrowser/security/advisories/GHSA-5q48-q4fm-g3m6) (`x_refsource_CONFIRM`)
- [https://github.com/filebrowser/filebrowser/pull/5889](https://github.com/filebrowser/filebrowser/pull/5889) (`x_refsource_MISC`)

Affected packages
- `filebrowser` (2.61.2@nixos-25.11, 2.61.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507885
