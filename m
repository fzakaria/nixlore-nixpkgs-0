From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dgraph: Unauthenticated pprof endpoint leaks admin auth token
Date: Thu, 16 Apr 2026 07:37:20 +0000
Message-ID: <510502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510502
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40173](https://nvd.nist.gov/vuln/detail/CVE-2026-40173)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1122)
- affected package maintainers: cc @sarahec, @sigma

## Description

Dgraph is an open source distributed GraphQL database. Versions 25.3.1 and prior contain an unauthenticated credential disclosure vulnerability where the /debug/pprof/cmdline endpoint is registered on the default mux and reachable without authentication, exposing the full process command line including the admin token configured via the --security "token=..." startup flag. An attacker can retrieve the leaked token and reuse it in the X-Dgraph-AuthToken header to gain unauthorized access to admin-only endpoints such as /admin/config/cache_mb, bypassing the adminAuthHandler token validation. This enables unauthorized privileged administrative access including configuration changes and operational control actions in any deployment where the Alpha HTTP port is reachable by untrusted parties. This issue has been fixed in version 25.3.2.

## References

- [https://github.com/dgraph-io/dgraph/security/advisories/GHSA-95mq-xwj4-r47p](https://github.com/dgraph-io/dgraph/security/advisories/GHSA-95mq-xwj4-r47p) (`x_refsource_CONFIRM`)
- [https://github.com/dgraph-io/dgraph/releases/tag/v25.3.2](https://github.com/dgraph-io/dgraph/releases/tag/v25.3.2) (`x_refsource_MISC`)

**9.4 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)

Affected packages
- `dgraph` (25.0.0@nixos-25.11, 25.3.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510502
