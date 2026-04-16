From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SpiceDB: SPICEDB_DATASTORE_CONN_URI is leaked on startup logs
Date: Thu, 16 Apr 2026 07:37:24 +0000
Message-ID: <510503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510503
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40091](https://nvd.nist.gov/vuln/detail/CVE-2026-40091)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1123)
- affected package maintainers: cc @thoughtpolice, @squat

## Description

SpiceDB is an open source database system for creating and managing security-critical application permissions. In versions 1.49.0 through 1.51.0, when SpiceDB starts with log level info, the startup "configuration" log will include the full datastore DSN, including the plaintext password, inside DatastoreConfig.URI. This issue has been fixed in version 1.51.1. If users are unable to immediately upgrade, they can work around this issue by changing the log level to warn or error.

## References

- [https://github.com/authzed/spicedb/security/advisories/GHSA-jf4f-rr2c-9m58](https://github.com/authzed/spicedb/security/advisories/GHSA-jf4f-rr2c-9m58) (`x_refsource_CONFIRM`)
- [https://github.com/authzed/spicedb/releases/tag/v1.51.1](https://github.com/authzed/spicedb/releases/tag/v1.51.1) (`x_refsource_MISC`)

**6.0 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:H/UI:N/S:C/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `spicedb` (1.47.1@nixos-25.11, 1.51.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510503
