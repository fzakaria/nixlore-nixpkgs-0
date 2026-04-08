From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strawberry GraphQL affected by a Denial of Service via unbounded WebSocket subscriptions
Date: Wed, 08 Apr 2026 12:22:33 +0000
Message-ID: <507926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507926
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35526](https://nvd.nist.gov/vuln/detail/CVE-2026-35526)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1005)
- affected package maintainers: cc @Izorkin

## Description

Strawberry GraphQL is a library for creating GraphQL APIs. Prior to 0.312.3, Strawberry GraphQL's WebSocket subscription handlers for both the graphql-transport-ws and legacy graphql-ws protocols allocate an asyncio.Task and associated Operation object for every incoming subscribe message without enforcing any limit on the number of active subscriptions per connection. An unauthenticated attacker can open a single WebSocket connection, send connection_init, and then flood subscribe messages with unique IDs. Each message unconditionally spawns a new asyncio.Task and async generator, causing linear memory growth and event loop saturation. This leads to server degradation or an OOM crash. This vulnerability is fixed in 0.312.3.

## References

- [https://github.com/strawberry-graphql/strawberry/security/advisories/GHSA-hv3w-m4g2-5x77](https://github.com/strawberry-graphql/strawberry/security/advisories/GHSA-hv3w-m4g2-5x77) (`x_refsource_CONFIRM`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `python312Packages.strawberry-graphql` (0.278.0@nixos-25.11)
- `python313Packages.strawberry-graphql` (0.278.0@nixos-25.11, 0.289.2@nixos-unstable)
- `pkgsRocm.python3Packages.strawberry-graphql` (0.289.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507926
