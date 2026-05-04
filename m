From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Starlet versions through 0.31 for Perl allows HTTP Request Smuggling via Improper Header Precedence
Date: Mon, 04 May 2026 11:14:15 +0000
Message-ID: <516463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516463
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40561](https://nvd.nist.gov/vuln/detail/CVE-2026-40561)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1374)

## Description

Starlet versions through 0.31 for Perl allows HTTP Request Smuggling via Improper Header Precedence.

Starlet incorrectly prioritizes "Content-Length" over "Transfer-Encoding: chunked" when both headers are present in an HTTP request. Per RFC 7230 3.3.3, Transfer-Encoding must take precedence.

An attacker could exploit this to smuggle malicious HTTP requests via a front-end reverse proxy.

## References

- https://github.com/kazuho/Starlet/commit/a7d5dfd1862aafa43e5eaca0fdb6acf4cc15b2d0.patch (`patch`)
- http://www.openwall.com/lists/oss-security/2026/05/03/1

Affected packages
- `perlPackages.Starlet` (0.31@nixos-25.11, 0.31@nixos-unstable)
- `perl5Packages.Starlet` (0.31@nixos-unstable)
- `perl538Packages.Starlet` (0.31@nixos-25.11)
- `perl540Packages.Starlet` (0.31@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516463
