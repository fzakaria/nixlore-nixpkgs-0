From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SurrealDB: Edge PERMISSIONS FOR delete bypassed when a connected node is deleted
Date: Mon, 20 Jul 2026 19:47:22 +0000
Message-ID: <543958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543958
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2173)

## [CVE-2026-49997](https://nvd.nist.gov/vuln/detail/CVE-2026-49997)

**5.4 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**SurrealDB: Edge PERMISSIONS FOR delete bypassed when a connected node is deleted**
SurrealDB is a scalable, distributed, collaborative, document-graph database for the realtime web. Prior to 3.1.0, Document::purge_edges in surrealdb/core/src/doc/delete.rs automatically removed graph edge records with permissions disabled through opt.clone().with_perms(false) when a connected node was deleted, bypassing the edge table's PERMISSIONS FOR delete and PERMISSIONS FOR select clauses. This issue is fixed in version 3.1.0.

### References

- [https://github.com/surrealdb/surrealdb/security/advisories/GHSA-whwg-vh4f-pmmf](https://github.com/surrealdb/surrealdb/security/advisories/GHSA-whwg-vh4f-pmmf) (`x_refsource_CONFIRM`)
- [https://github.com/surrealdb/surrealdb/commit/500f4060349580b9cbb9c07b8112a487551c4616](https://github.com/surrealdb/surrealdb/commit/500f4060349580b9cbb9c07b8112a487551c4616) (`x_refsource_MISC`)
- [https://github.com/surrealdb/surrealdb/releases/tag/v3.1.0](https://github.com/surrealdb/surrealdb/releases/tag/v3.1.0) (`x_refsource_MISC`)

### Affected packages

- `surrealdb` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+surrealdb+in%3Atitle+-%3E+in%3Atitle))
  - 2.6.1@nixos-26.05
  - 2.6.1@nixos-unstable
Affected package maintainers: cc @siriobalmelli, @happysalada, @sikmir

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/543958
