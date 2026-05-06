From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: n8n: SQL Injection in Snowflake and MySQL Nodes
Date: Wed, 06 May 2026 07:51:08 +0000
Message-ID: <517205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517205
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42237](https://nvd.nist.gov/vuln/detail/CVE-2026-42237)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1415)
- affected package maintainers: cc @wrbbz, @sweenu, @AdrienLemaire, @gepbird

## Description

n8n is an open source workflow automation platform. Prior to versions 1.123.32, 2.17.4, and 2.18.1, the fix for GHSA-f3f2-mcxc-pwjx did not cover the Snowflake node or the legacy MySQL v1 node. Both nodes construct SQL queries by directly interpolating user-controlled table names, column names, and update keys into query strings without identifier escaping, enabling SQL injection against the connected database. This issue has been patched in versions 1.123.32, 2.17.4, and 2.18.1.

## References

- [https://github.com/n8n-io/n8n/security/advisories/GHSA-hp3c-vfpm-q4f7](https://github.com/n8n-io/n8n/security/advisories/GHSA-hp3c-vfpm-q4f7) (`x_refsource_CONFIRM`)

Affected packages
- `n8n` (1.123.27@nixos-25.11, 2.15.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517205
