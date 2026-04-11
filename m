From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vikunja Link Share JWT tokens remain valid for 72 hours after share deletion or permission downgrade
Date: Sat, 11 Apr 2026 08:50:48 +0000
Message-ID: <508877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508877
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35594](https://nvd.nist.gov/vuln/detail/CVE-2026-35594)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1047)
- affected package maintainers: cc @leona-ya, @adamcstephens, @kolaente

## Description

Vikunja is an open-source self-hosted task management platform. Prior to 2.3.0, Vikunja's link share authentication (GetLinkShareFromClaims in pkg/models/link_sharing.go) constructs authorization objects entirely from JWT claims without any server-side database validation. When a project owner deletes a link share or downgrades its permissions, all previously issued JWTs continue to grant the original permission level for up to 72 hours (the default service.jwtttl). This vulnerability is fixed in 2.3.0.

## References

- [https://github.com/go-vikunja/vikunja/security/advisories/GHSA-96q5-xm3p-7m84](https://github.com/go-vikunja/vikunja/security/advisories/GHSA-96q5-xm3p-7m84) (`x_refsource_CONFIRM`)
- [https://github.com/go-vikunja/vikunja/pull/2581](https://github.com/go-vikunja/vikunja/pull/2581) (`x_refsource_MISC`)
- [https://github.com/go-vikunja/vikunja/commit/379d8a5c19334ffe4846003f590e202c31a75479](https://github.com/go-vikunja/vikunja/commit/379d8a5c19334ffe4846003f590e202c31a75479) (`x_refsource_MISC`)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:L/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)

Affected packages
- `vikunja` (2.2.2@nixos-25.11, 2.2.2@nixos-unstable)
- `vikunja-desktop` (2.2.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508877
