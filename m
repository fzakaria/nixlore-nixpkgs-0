From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dgraph: Pre-Auth Full Database Exfiltration via DQL Injection in Upsert Condition Field
Date: Mon, 27 Apr 2026 08:36:23 +0000
Message-ID: <513912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513912
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41327](https://nvd.nist.gov/vuln/detail/CVE-2026-41327)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1259)
- affected package maintainers: cc @sarahec, @sigma

## Description

Dgraph is an open source distributed GraphQL database. Prior to 25.3.3, a vulnerability has been found in Dgraph that gives an unauthenticated attacker full read access to every piece of data in the database. This affects Dgraph's default configuration where ACL is not enabled. The attack is a single HTTP POST to /mutate?commitNow=true containing a crafted cond field in an upsert mutation. The cond value is concatenated directly into a DQL query string via strings.Builder.WriteString after only a cosmetic strings.Replace transformation. No escaping, parameterization, or structural validation is applied. An attacker injects an additional DQL query block into the cond string, which the DQL parser accepts as a syntactically valid named query block. The injected query executes server-side and its results are returned in the HTTP response. This vulnerability is fixed in 25.3.3.

## References

- [https://github.com/dgraph-io/dgraph/security/advisories/GHSA-mrxx-39g5-ph77](https://github.com/dgraph-io/dgraph/security/advisories/GHSA-mrxx-39g5-ph77) (`x_refsource_CONFIRM`)
- [https://github.com/dgraph-io/dgraph/releases/tag/v25.3.3](https://github.com/dgraph-io/dgraph/releases/tag/v25.3.3) (`x_refsource_MISC`)
- https://github.com/dgraph-io/dgraph/security/advisories/GHSA-mrxx-39g5-ph77 (`exploit`)

**9.1 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): None (N)

Affected packages
- `dgraph` (25.0.0@nixos-25.11, 25.3.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513912
