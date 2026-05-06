From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libModSecurity3 denial of service via segfault when using t:hexDecode on single-character query strings
Date: Wed, 06 May 2026 07:50:39 +0000
Message-ID: <517197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517197
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-30923](https://nvd.nist.gov/vuln/detail/CVE-2026-30923)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1408)
- affected package maintainers: cc @Izorkin

## Description

ModSecurity is an open source, cross platform web application firewall (WAF) engine for Apache, IIS and Nginx. Libmodsecurity is one component of the ModSecurity v3 project. A segmentation fault occurs when a rule using the t:hexDecode transformation inspects a query string parameter containing a single character. An attacker can exploit this to crash worker processes, causing a denial of service. Service resumes once the attack stops as worker processes recover from the segfault. All versions before 3.0.15 of libModSecurity3 are affected. This has been patched in version 3.0.15.

## References

- [https://github.com/owasp-modsecurity/ModSecurity/security/advisories/GHSA-qrjc-3jpc-3h2g](https://github.com/owasp-modsecurity/ModSecurity/security/advisories/GHSA-qrjc-3jpc-3h2g) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/owasp-modsecurity/ModSecurity/releases/tag/v3.0.15](https://github.com/owasp-modsecurity/ModSecurity/releases/tag/v3.0.15) (`x_refsource_MISC`)

Affected packages
- `libmodsecurity` (3.0.14@nixos-25.11, 3.0.14@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517197
