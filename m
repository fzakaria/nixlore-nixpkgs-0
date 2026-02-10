From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Litestar has a CORS origin allowlist bypass due to unescaped regex metacharacters in allowed origins
Date: Tue, 10 Feb 2026 08:03:24 +0000
Message-ID: <488988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488988
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25478](https://nvd.nist.gov/vuln/detail/CVE-2026-25478)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0203)
- affected package maintainers: cc @Bot-wxt1221

## Description

Litestar is an Asynchronous Server Gateway Interface (ASGI) framework. Prior to 2.20.0, CORSConfig.allowed_origins_regex is constructed using a regex built from configured allowlist values and used with fullmatch() for validation. Because metacharacters are not escaped, a malicious origin can match unexpectedly. The check relies on allowed_origins_regex.fullmatch(origin). This vulnerability is fixed in 2.20.0.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `litestar` (2.18.0@nixos-25.11, 2.18.0@nixos-unstable)
- `python312Packages.litestar` (2.18.0@nixos-25.11)
- `python313Packages.litestar` (2.18.0@nixos-25.11, 2.18.0@nixos-unstable)
- `python314Packages.litestar` (2.18.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/litestar-org/litestar/security/advisories/GHSA-2p2x-hpg8-cqp2
Upstream patch: https://github.com/litestar-org/litestar/commit/eb87703b309efcc0d1b087dcb12784e76b003d5a
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/488988
