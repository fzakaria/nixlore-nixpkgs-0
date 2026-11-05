From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ProxySQL: Uninitialized heap read in MySQL compressed packet decompression via zlib path
Date: Thu, 05 Nov 2026 18:38:51 +0000
Message-ID: <583730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583730
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3355)

## [CVE-2026-102664](https://tracker.security.nixos.org/suggestions/by-id/66368) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-102664))

**7.1 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**ProxySQL: Uninitialized heap read in MySQL compressed packet decompression via zlib path**
ProxySQL is a proxy for MySQL and its forks, as well as PostgreSQL. Prior to 3.0.10, 3.1.10, and 4.0.10, decompress_mysql_payload() in lib/mysql_data_stream.cpp accepts a zlib stream when uncompress() returns Z_OK without checking that the actual output length equals the attacker-controlled payload_length. An authenticated MySQL client that negotiates compression can overstate payload_length, causing buffer2array() to parse the uninitialized tail of a heap buffer as MySQL packet headers and forward stale data to the backend. Backend error responses can disclose prior SQL queries, result data, credentials, or session state, and malformed lengths can also cause excessive allocations. This issue is fixed in versions 3.0.10, 3.1.10, and 4.0.10.

### References

- [https://github.com/sysown/proxysql/security/advisories/GHSA-fvch-fpgq-pwfx](https://github.com/sysown/proxysql/security/advisories/GHSA-fvch-fpgq-pwfx) (`x_refsource_CONFIRM`)
- [https://github.com/sysown/proxysql/commit/396c742f7d50b1f479e1157e296ee9d0aff1b724](https://github.com/sysown/proxysql/commit/396c742f7d50b1f479e1157e296ee9d0aff1b724) (`x_refsource_MISC`)
- [https://github.com/sysown/proxysql/commit/a8c1cef4d44c4beea7f6aa21b8a09a7cb8c75520](https://github.com/sysown/proxysql/commit/a8c1cef4d44c4beea7f6aa21b8a09a7cb8c75520) (`x_refsource_MISC`)
- [https://github.com/sysown/proxysql/releases/tag/v3.0.10](https://github.com/sysown/proxysql/releases/tag/v3.0.10) (`x_refsource_MISC`)
- [https://github.com/sysown/proxysql/releases/tag/v3.1.10](https://github.com/sysown/proxysql/releases/tag/v3.1.10) (`x_refsource_MISC`)
- [https://github.com/sysown/proxysql/releases/tag/v4.0.10](https://github.com/sysown/proxysql/releases/tag/v4.0.10) (`x_refsource_MISC`)

## Affected packages

- `proxysql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+proxysql+in%3Atitle))
  - 3.0.2@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583730
