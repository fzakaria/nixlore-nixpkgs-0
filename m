From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: Path Traversal can Lead to Arbitrary File Write and Potential Code Execution
Date: Thu, 26 Feb 2026 11:14:29 +0000
Message-ID: <494340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494340
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26065](https://nvd.nist.gov/vuln/detail/CVE-2026-26065)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0327)
- affected package maintainers: cc @pSub

## Description

calibre is a cross-platform e-book manager for viewing, converting, editing, and cataloging e-books. Versions 9.2.1 and below are vulnerable to Path Traversal through PDB readers (both 132-byte and 202-byte header variants) that allow arbitrary file writes with arbitrary extension and arbitrary content anywhere the user has write permissions. Files are written in 'wb' mode, silently overwriting existing files. This can lead to potential code execution and Denial of Service through file corruption. This issue has been fixed in version 9.3.0.

Affected packages
- `calibre` (8.14.0@nixos-25.11, 8.16.2@nixos-unstable)
- `pkgsRocm.calibre` (8.14.0@nixos-25.11, 8.16.2@nixos-unstable)
- `calibre-no-speech` (8.16.2@nixos-unstable)
- `pkgsRocm.calibre-no-speech` (8.16.2@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/kovidgoyal/calibre/security/advisories/GHSA-vmfh-7mr7-pp2w
Upstream patch: https://github.com/kovidgoyal/calibre/commit/b6da1c3878c06eb1356cb0ec1106cb66e0e9bfb8
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494340
