From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Granian: Unauthenticated DoS via WebSocket subprotocol header panic
Date: Wed, 13 May 2026 09:07:32 +0000
Message-ID: <519715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519715
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-42544](https://nvd.nist.gov/vuln/detail/CVE-2026-42544)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1552)
- affected package maintainers: cc @lucastso10, @pbsds

## Description

Granian is a Rust HTTP server for Python applications. From 1.2.0 to 2.7.4, Granian aborts a worker process when an unauthenticated client sends a WebSocket upgrade request whose Sec-WebSocket-Protocol header contains non-ASCII bytes. The crash happens in Granian's WebSocket scope construction path, before the ASGI application is invoked. This vulnerability is fixed in 2.7.4.

## References

- [https://github.com/emmett-framework/granian/security/advisories/GHSA-vrg7-482j-p6f6](https://github.com/emmett-framework/granian/security/advisories/GHSA-vrg7-482j-p6f6) (`x_refsource_CONFIRM`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

Affected packages
- `granian` (2.5.6@nixos-25.11, 2.7.2@nixos-unstable)
- `python312Packages.granian` (2.5.6@nixos-25.11)
- `python313Packages.granian` (2.5.6@nixos-25.11, 2.7.2@nixos-unstable)
- `python314Packages.granian` (2.7.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519715
