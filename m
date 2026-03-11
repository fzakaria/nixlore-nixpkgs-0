From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Envoy has an off-by-one write in JsonEscaper::escapeString()
Date: Wed, 11 Mar 2026 11:45:46 +0000
Message-ID: <498819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498819
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-26309](https://nvd.nist.gov/vuln/detail/CVE-2026-26309)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0589)
- affected package maintainers: cc @lukegb, @adamcstephens, @katexochen

## Description

Envoy is a high-performance edge/middle/service proxy. Prior to 1.37.1, 1.36.5, 1.35.8, and 1.34.13, an off-by-one write in Envoy::JsonEscaper::escapeString() can corrupt std::string null-termination, causing undefined behavior and potentially leading to crashes or out-of-bounds reads when the resulting string is later treated as a C-string. This vulnerability is fixed in 1.37.1, 1.36.5, 1.35.8, and 1.34.13.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `envoy` (1.36.2@nixos-25.11, 1.36.2@nixos-unstable)
- `envoy-bin` (1.36.4@nixos-25.11, 1.37.0@nixos-unstable)

## Additional comment
```
https://github.com/envoyproxy/envoy/security/advisories/GHSA-56cj-wgg3-x943
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498819
