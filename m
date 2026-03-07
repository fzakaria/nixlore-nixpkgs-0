From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dbt-common: commonprefix() doesn't protect against path traversal
Date: Sat, 07 Mar 2026 13:56:14 +0000
Message-ID: <497568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497568
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29790](https://nvd.nist.gov/vuln/detail/CVE-2026-29790)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0527)

## Description

dbt-common is the shared common utilities for dbt-core and adapter implementations use. Prior to versions 1.34.2 and 1.37.3, a path traversal vulnerability exists in dbt-common's safe_extract() function used when extracting tarball archives. The function uses os.path.commonprefix() to validate that extracted files remain within the intended destination directory. However, commonprefix() compares paths character-by-character rather than by path components, allowing a malicious tarball to write files to sibling directories with matching name prefixes. This issue has been patched in versions 1.34.2 and 1.37.3.

Affected packages
- `python312Packages.dbt-common` (1.28.0-unstable-2025-08-14@nixos-25.11)
- `python313Packages.dbt-common` (1.28.0-unstable-2025-08-14@nixos-25.11, 1.37.2-unstable-2026-02-16@nixos-unstable)
- `python314Packages.dbt-common` (1.37.2-unstable-2026-02-16@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/497568
