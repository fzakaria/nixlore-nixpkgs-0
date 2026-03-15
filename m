From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Type Confusion in Lexbor Fragment Parser
Date: Sun, 15 Mar 2026 16:39:43 +0000
Message-ID: <500120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500120
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-29079](https://nvd.nist.gov/vuln/detail/CVE-2026-29079)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0632)

## Description

Lexbor is a web browser engine library. Prior to 2.7.0, a type‑confusion vulnerability exists in Lexbor’s HTML fragment parser. When ns = UNDEF, a comment is created using the “unknown element” constructor. The comment’s data are written into the element’s fields via an unsafe cast, corrupting the qualified_name field. That corrupted value is later used as a pointer and dereferenced near the zero page. This vulnerability is fixed in 2.7.0.

Affected packages
- `lexbor` (2.6.0-unstable-2025-11-24@nixos-25.11, 2.6.0-unstable-2025-11-24@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/lexbor/lexbor/security/advisories/GHSA-mrpr-v36q-2vp8
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/500120
