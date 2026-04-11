From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Integer underflow in X.509 SAN parsing in wolfSSL
Date: Sat, 11 Apr 2026 08:51:51 +0000
Message-ID: <508893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508893
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5188](https://nvd.nist.gov/vuln/detail/CVE-2026-5188)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1063)
- affected package maintainers: cc @fabaff, @vifino

## Description

An integer underflow issue exists in wolfSSL when parsing the Subject Alternative Name (SAN) extension of X.509 certificates. A malformed certificate can specify an entry length larger than the enclosing sequence, causing the internal length counter to wrap during parsing. This results in incorrect handling of certificate data. The issue is limited to configurations using the original ASN.1 parsing implementation which is off by default.

## References

- https://github.com/wolfSSL/wolfssl/pull/10024

Affected packages
- `wolfssl` (5.9.0@nixos-25.11, 5.9.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508893
