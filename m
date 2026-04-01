From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cryptography has incomplete DNS name constraint enforcement on peer names
Date: Wed, 01 Apr 2026 06:54:54 +0000
Message-ID: <505591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505591
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34073](https://nvd.nist.gov/vuln/detail/CVE-2026-34073)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0907)

## Description

cryptography is a package designed to expose cryptographic primitives and recipes to Python developers. Prior to version 46.0.6, DNS name constraints were only validated against SANs within child certificates, and not the "peer name" presented during each validation. Consequently, cryptography would allow a peer named bar.example.com to validate against a wildcard leaf certificate for *.example.com, even if the leaf's parent certificate (or upwards) contained an excluded subtree constraint for bar.example.com. This issue has been patched in version 46.0.6.

Affected packages
- `python312Packages.cryptography` (46.0.5@nixos-25.11)
- `python313Packages.cryptography` (46.0.5@nixos-25.11, 46.0.5@nixos-unstable)
- `python314Packages.cryptography` (46.0.5@nixos-unstable)

## Additional comment
```
https://github.com/pyca/cryptography/security/advisories/GHSA-m959-cc7f-wv43
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/505591
