From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Authentication bypass in strawberry-graphql via legacy graphql-ws WebSocket subprotocol
Date: Wed, 08 Apr 2026 12:19:04 +0000
Message-ID: <507886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507886
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35523](https://nvd.nist.gov/vuln/detail/CVE-2026-35523)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0966)
- affected package maintainers: cc @Izorkin

## Description

Strawberry GraphQL is a library for creating GraphQL APIs. Strawberry up until version 0.312.3 is vulnerable to an authentication bypass on WebSocket subscription endpoints. The legacy graphql-ws subprotocol handler does not verify that a connection_init handshake has been completed before processing start (subscription) messages. This allows a remote attacker to skip the on_ws_connect authentication hook entirely by connecting with the graphql-ws subprotocol and sending a start message directly, without ever sending connection_init.  This vulnerability is fixed in 0.312.3.

## References

- [https://github.com/strawberry-graphql/strawberry/security/advisories/GHSA-vpwc-v33q-mq89](https://github.com/strawberry-graphql/strawberry/security/advisories/GHSA-vpwc-v33q-mq89) (`x_refsource_CONFIRM`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `python312Packages.strawberry-graphql` (0.278.0@nixos-25.11)
- `python313Packages.strawberry-graphql` (0.278.0@nixos-25.11, 0.289.2@nixos-unstable)
- `pkgsRocm.python3Packages.strawberry-graphql` (0.289.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507886
