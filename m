From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenBao allows SQL Injection in PostgreSQL database secrets engine
Date: Wed, 22 Apr 2026 14:51:58 +0000
Message-ID: <512424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512424
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-39946](https://nvd.nist.gov/vuln/detail/CVE-2026-39946)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1220)
- affected package maintainers: cc @emilylange, @brianmay

## Description

OpenBao is an open source identity-based secrets management system. Prior to version 2.5.3, when OpenBao revoked privileges on a role in the PostgreSQL database secrets engine, OpenBao failed to use proper database quoting on schema names provided by PostgreSQL. This could lead to role revocation failures, or more rarely, SQL injection as the management user. This vulnerability was original from HashiCorp Vault. The vulnerability is addressed in v2.5.3. As a workaround, audit table schemas and ensure database users cannot create new schemas and grant privileges on them.

## References

- [https://github.com/openbao/openbao/security/advisories/GHSA-6vgr-cp5c-ffx3](https://github.com/openbao/openbao/security/advisories/GHSA-6vgr-cp5c-ffx3) (`x_refsource_CONFIRM`)

Affected packages
- `openbao` (2.5.2@nixos-25.11, 2.5.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512424
