From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python-Multipart affected by Denial of Service via large multipart preamble or epilogue data
Date: Wed, 22 Apr 2026 14:51:07 +0000
Message-ID: <512408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512408
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40347](https://nvd.nist.gov/vuln/detail/CVE-2026-40347)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1205)
- affected package maintainers: cc @risicle

## Description

Python-Multipart is a streaming multipart parser for Python. Versions prior to 0.0.26 have a denial of service vulnerability when parsing crafted `multipart/form-data` requests with large preamble or epilogue sections. Upgrade to version 0.0.26 or later, which skips ahead to the next boundary candidate when processing leading CR/LF data and immediately discards epilogue data after the closing boundary.

## References

- [https://github.com/Kludex/python-multipart/security/advisories/GHSA-mj87-hwqh-73pj](https://github.com/Kludex/python-multipart/security/advisories/GHSA-mj87-hwqh-73pj) (`x_refsource_CONFIRM`)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `python312Packages.python-multipart` (0.0.20@nixos-25.11)
- `python313Packages.python-multipart` (0.0.20@nixos-25.11, 0.0.21@nixos-unstable)
- `python314Packages.python-multipart` (0.0.21@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512408
