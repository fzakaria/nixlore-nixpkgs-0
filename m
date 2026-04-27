From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unauthenticated Admin Token Disclosure Leading to Authentication Bypass via /debug/vars in Dgraph
Date: Mon, 27 Apr 2026 08:36:39 +0000
Message-ID: <513917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513917
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41492](https://nvd.nist.gov/vuln/detail/CVE-2026-41492)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1264)
- affected package maintainers: cc @sarahec, @sigma

## Description

Dgraph is an open source distributed GraphQL database. Prior to 25.3.3, Dgraphl exposes the process command line through the unauthenticated /debug/vars endpoint on Alpha. Because the admin token is commonly supplied via the --security "token=..." startup flag, an unauthenticated attacker can retrieve that token and replay it in the X-Dgraph-AuthToken header to access admin-only endpoints. This is a variant of the previously fixed /debug/pprof/cmdline issue, but the current fix is incomplete because it blocks only /debug/pprof/cmdline and still serves http.DefaultServeMux, which includes expvar's /debug/vars handler. This vulnerability is fixed in 25.3.3.

## References

- [https://github.com/dgraph-io/dgraph/security/advisories/GHSA-vvf7-6rmr-m29q](https://github.com/dgraph-io/dgraph/security/advisories/GHSA-vvf7-6rmr-m29q) (`x_refsource_CONFIRM`)
- [https://github.com/dgraph-io/dgraph/releases/tag/v25.3.3](https://github.com/dgraph-io/dgraph/releases/tag/v25.3.3) (`x_refsource_MISC`)
- https://github.com/dgraph-io/dgraph/security/advisories/GHSA-vvf7-6rmr-m29q (`exploit`)

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `dgraph` (25.0.0@nixos-25.11, 25.3.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513917
