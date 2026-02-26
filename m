From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre: Path Traversal Vulnerability Enables Arbitrary File Write and Remote Code Execution
Date: Thu, 26 Feb 2026 11:14:27 +0000
Message-ID: <494339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494339
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26064](https://nvd.nist.gov/vuln/detail/CVE-2026-26064)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0326)
- affected package maintainers: cc @pSub

## Description

calibre is a cross-platform e-book manager for viewing, converting, editing, and cataloging e-books. Versions 9.2.1 and below contain a Path Traversal vulnerability that allows arbitrary file writes anywhere the user has write permissions. On Windows, this leads to Remote Code Execution by writing a payload to the Startup folder, which executes on next login. Function extract_pictures only checks startswith('Pictures'), and does not sanitize '..' sequences. calibre's own ZipFile.extractall() in utils/zipfile.py does sanitize '..' via _get_targetpath(), but extract_pictures() bypasses this by using manual zf.read() + open(). This issue has been fixed in version 9.3.0.

Affected packages
- `calibre` (8.14.0@nixos-25.11, 8.16.2@nixos-unstable)
- `pkgsRocm.calibre` (8.14.0@nixos-25.11, 8.16.2@nixos-unstable)
- `calibre-no-speech` (8.16.2@nixos-unstable)
- `pkgsRocm.calibre-no-speech` (8.16.2@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/kovidgoyal/calibre/security/advisories/GHSA-72ch-3hqc-pgmp
Upstream patch: https://github.com/kovidgoyal/calibre/commit/e1b5f9b45a5e8fa96c136963ad9a1d35e6adac62
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494339
