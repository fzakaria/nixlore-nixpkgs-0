From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Starman versions before 0.4018 for Perl allows HTTP Request Smuggling via Improper Header Precedence
Date: Wed, 29 Apr 2026 08:30:18 +0000
Message-ID: <514676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514676
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40560](https://nvd.nist.gov/vuln/detail/CVE-2026-40560)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1283)

## Description

Starman versions before 0.4018 for Perl allows HTTP Request Smuggling via Improper Header Precedence.

Starman incorrectly prioritizes "Content-Length" over "Transfer-Encoding: chunked" when both headers are present in an HTTP request. Per RFC 7230 3.3.3, Transfer-Encoding must take precedence.

An attacker could exploit this to smuggle malicious HTTP requests via a front-end reverse proxy.

## References

- https://github.com/miyagawa/Starman/commit/ced205f0805027e9d9c0731f8c40b104220604ed.patch (`patch`)
- https://metacpan.org/release/MIYAGAWA/Starman-0.4018/changes (`release-notes`)

Affected packages
- `perlPackages.Starman` (0.4017@nixos-25.11, 0.4017@nixos-unstable)
- `perl5Packages.Starman` (0.4017@nixos-unstable)
- `perl538Packages.Starman` (0.4017@nixos-25.11)
- `perl540Packages.Starman` (0.4017@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514676
