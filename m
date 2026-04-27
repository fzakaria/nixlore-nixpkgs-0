From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SiYuan: Incomplete Fix Bypass for CVE-2026-30869: Path Traversal via Double URL Encoding in `/export/` Endpoint
Date: Mon, 27 Apr 2026 08:36:32 +0000
Message-ID: <513914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513914
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41894](https://nvd.nist.gov/vuln/detail/CVE-2026-41894)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1261)
- affected package maintainers: cc @L-Trump, @TomaSajt

## Description

SiYuan is an open-source personal knowledge management system. Prior to 3.6.5, the fix for CVE-2026-30869 only added a denylist check (IsSensitivePath) but did not address the root cause — a redundant url.PathUnescape() call in serveExport(). An authenticated attacker can use double URL encoding (%252e%252e) to traverse directories and read arbitrary workspace files including the full SQLite database (siyuan.db), kernel log, and all user documents. This vulnerability is fixed in 3.6.5.

## References

- [https://github.com/siyuan-note/siyuan/security/advisories/GHSA-hjh7-r5w8-5872](https://github.com/siyuan-note/siyuan/security/advisories/GHSA-hjh7-r5w8-5872) (`x_refsource_CONFIRM`)
- [https://github.com/siyuan-note/siyuan/commit/bb481e1290c4a34255652ede85a546504505d2a7](https://github.com/siyuan-note/siyuan/commit/bb481e1290c4a34255652ede85a546504505d2a7) (`x_refsource_MISC`)

Affected packages
- `siyuan` (3.6.2@nixos-25.11, 3.6.3@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513914
