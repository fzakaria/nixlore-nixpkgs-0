From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Botan has a TLS 1.3 certificate authentication bypass
Date: Wed, 08 Apr 2026 11:58:55 +0000
Message-ID: <507880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507880
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34582](https://nvd.nist.gov/vuln/detail/CVE-2026-34582)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0960)
- affected package maintainers: cc @7c6f434c, @thillux, @nikstur

## Description

Botan is a C++ cryptography library. Prior to version 3.11.1, the TLS 1.3 implementation allowed ApplicationData records to be processed prior to the Finished message being received. A server which is attempting to enforce client authentication via certificates can by bypassed by a client which entirely omits Certificate, CertificateVerify, and the Finished message and instead sends application data records. This vulnerability is fixed in 3.11.1.

## References

- [https://github.com/randombit/botan/security/advisories/GHSA-pxcj-9ppx-g86g](https://github.com/randombit/botan/security/advisories/GHSA-pxcj-9ppx-g86g) (`x_refsource_CONFIRM`)

Affected packages
- `botan3` (3.10.0@nixos-25.11, 3.11.0@nixos-unstable)
- `botanEsdm` (3.10.0@nixos-25.11, 3.11.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507880
