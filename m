From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Symlink Following in txtai leads to arbitrary file write when loading untrusted embedding indices
Date: Sat, 01 Nov 2025 16:05:08 +0000
Message-ID: <457571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457571
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2025-10854](https://nvd.nist.gov/vuln/detail/CVE-2025-10854)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2025-0004)
- affected package maintainers: cc `@happysalada`, `@fabaff`

## Description

The txtai framework allows the loading of compressed tar files as embedding indices. While the validate function is intended to prevent path traversal vulnerabilities by ensuring safe filenames, it does not account for symbolic links within the tar file. An attacker is able to write a file anywhere in the filesystem when txtai is used to load untrusted embedding indices

CVSS CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack vector (AV): NETWORK
- Attack complexity (AC): HIGH
- Privileges required (PR): NONE
- User interaction (UI): NONE
- Scope (S): UNCHANGED
- Confidentiality impact (C): HIGH
- Integrity impact (I): HIGH
- Availability impact (A): HIGH

Affected packages
- `python312Packages.txtai` (8.2.0@nixos-25.05, 9.0.0@nixos-unstable)
- `python313Packages.txtai` (8.2.0@nixos-25.05, 9.0.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457571
