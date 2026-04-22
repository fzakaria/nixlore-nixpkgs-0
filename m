From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: goshs: Empty-username SFTP password authentication bypass in goshs
Date: Wed, 22 Apr 2026 14:51:56 +0000
Message-ID: <512423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512423
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40884](https://nvd.nist.gov/vuln/detail/CVE-2026-40884)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1219)
- affected package maintainers: cc @matthiasbeyer, @SEIAROTg, @fabaff

## Description

goshs is a SimpleHTTPServer written in Go. Prior to 2.0.0-beta.6, goshs contains an SFTP authentication bypass when the documented empty-username basic-auth syntax is used. If the server is started with -b ':pass' together with -sftp, goshs accepts that configuration but does not install any SFTP password handler. As a result, an unauthenticated network attacker can connect to the SFTP service and access files without a password. This vulnerability is fixed in 2.0.0-beta.6.

## References

- [https://github.com/patrickhener/goshs/security/advisories/GHSA-c29w-qq4m-2gcv](https://github.com/patrickhener/goshs/security/advisories/GHSA-c29w-qq4m-2gcv) (`x_refsource_CONFIRM`)

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `goshs` (2.0.0-beta.3@nixos-25.11, 2.0.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512423
