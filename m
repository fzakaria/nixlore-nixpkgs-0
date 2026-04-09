From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NiceGUI has a Path Traversal in NiceGUI Upload Filename on Windows via Backslash Bypass of PurePosixPath Sanitization
Date: Thu, 09 Apr 2026 07:44:32 +0000
Message-ID: <508229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508229
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-39844](https://nvd.nist.gov/vuln/detail/CVE-2026-39844)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1027)
- affected package maintainers: cc @fabaff

## Description

NiceGUI is a Python-based UI framework. Prior to 3.10.0, Since PurePosixPath only recognizes forward slashes (/) as path separators, an attacker can bypass this sanitization on Windows by using backslashes (\) in the upload filename. Applications that construct file paths using file.name (a pattern demonstrated in NiceGUI's bundled examples) are vulnerable to arbitrary file write on Windows. This vulnerability is fixed in 3.10.0.

## References

- [https://github.com/zauberzeug/nicegui/security/advisories/GHSA-w8wv-vfpc-hw2w](https://github.com/zauberzeug/nicegui/security/advisories/GHSA-w8wv-vfpc-hw2w) (`x_refsource_CONFIRM`)
- [https://github.com/zauberzeug/nicegui/commit/d38a702e3af2da5b0708f689be8d71413fc77056](https://github.com/zauberzeug/nicegui/commit/d38a702e3af2da5b0708f689be8d71413fc77056) (`x_refsource_MISC`)
- [https://github.com/zauberzeug/nicegui/releases/tag/v3.10.0](https://github.com/zauberzeug/nicegui/releases/tag/v3.10.0) (`x_refsource_MISC`)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)

Affected packages
- `python312Packages.nicegui` (3.1.0@nixos-25.11)
- `python313Packages.nicegui` (3.1.0@nixos-25.11, 3.7.1@nixos-unstable)
- `python314Packages.nicegui` (3.7.1@nixos-unstable)
- `python312Packages.nicegui-highcharts` (3.1.0@nixos-25.11)
- `python313Packages.nicegui-highcharts` (3.1.0@nixos-25.11, 3.2.1@nixos-unstable)
- `python314Packages.nicegui-highcharts` (3.2.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508229
