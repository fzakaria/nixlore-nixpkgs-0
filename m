From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Glances has CQL Injection in its Cassandra Export Module via Unsanitized Config Values
Date: Wed, 22 Apr 2026 14:50:47 +0000
Message-ID: <512400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512400
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35588](https://nvd.nist.gov/vuln/detail/CVE-2026-35588)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1197)
- affected package maintainers: cc @k0ral, @MiniHarinn

## Description

Glances is an open-source system cross-platform monitoring tool. Prior to version 4.5.4, the Cassandra export module (`glances/exports/glances_cassandra/__init__.py`) interpolates `keyspace`, `table`, and `replication_factor` configuration values directly into CQL statements without validation. A user with write access to `glances.conf` can redirect all monitoring data to an attacker-controlled Cassandra keyspace. Version 4.5.4 contains a fix.

## References

- [https://github.com/nicolargo/glances/security/advisories/GHSA-grp3-h8m8-45p7](https://github.com/nicolargo/glances/security/advisories/GHSA-grp3-h8m8-45p7) (`x_refsource_CONFIRM`)
- [https://github.com/nicolargo/glances/commit/d339181f03a14bb15506307e9d58f876e23d8160](https://github.com/nicolargo/glances/commit/d339181f03a14bb15506307e9d58f876e23d8160) (`x_refsource_MISC`)
- [https://github.com/nicolargo/glances/commit/e41b665576f9fd5374e3152078726cc59a01e48c](https://github.com/nicolargo/glances/commit/e41b665576f9fd5374e3152078726cc59a01e48c) (`x_refsource_MISC`)

**6.3 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:H/UI:N/S:U/C:H/I:H/A:L
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): High (H)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)

Affected packages
- `glances` (4.3.3@nixos-25.11, 4.5.3.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512400
