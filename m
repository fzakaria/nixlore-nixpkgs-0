From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rucio SQL injection in postgres_meta DID search path compromises PostgreSQL metadata database
Date: Thu, 07 May 2026 12:19:48 +0000
Message-ID: <517657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517657
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29090](https://nvd.nist.gov/vuln/detail/CVE-2026-29090)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1421)
- affected package maintainers: cc @veprbl

## Description

### Summary

A SQL injection vulnerability exists in Rucio versions 1.30.0 and later before 35.8.5, 38.5.5, 39.4.2, and 40.1.1, in `FilterEngine.create_postgres_query()`. This allows any authenticated Rucio user to execute arbitrary SQL against the PostgreSQL metadata database through the DID search endpoint (`GET /dids/<scope>/dids/search`). When the `postgres_meta` metadata plugin is configured, attacker-controlled filter keys and values are interpolated directly into raw SQL strings via Python `.format()`, then passed to `psycopg3`'s `sql.SQL()` which treats the string as trusted SQL syntax.

Depending on the database privileges assigned to the service account, exploitation can expose sensitive tables, modify or delete metadata, access server-side files, or achieve code execution through PostgreSQL features such as COPY ... FROM PROGRAM. This issue affects deployments that explicitly use the postgres_meta metadata plugin. This vulnerability has been fixed in versions 35.8.5, 38.5.5, 39.4.2, and 40.1.1.

## References

- [https://github.com/rucio/rucio/security/advisories/GHSA-6j7p-qjhg-9947](https://github.com/rucio/rucio/security/advisories/GHSA-6j7p-qjhg-9947) (`x_refsource_CONFIRM`)

Affected packages
- `rucio` (38.5.1@nixos-25.11, 39.3.1@nixos-unstable)
- `python312Packages.rucio` (38.5.1@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517657
