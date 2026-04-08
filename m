From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Botan has a certificate authentication bypass due to trust anchor confusion
Date: Wed, 08 Apr 2026 12:01:30 +0000
Message-ID: <507881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507881
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-34580](https://nvd.nist.gov/vuln/detail/CVE-2026-34580)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0961)
- affected package maintainers: cc @7c6f434c, @thillux, @nikstur

## Description

Botan is a C++ cryptography library. In 3.11.0, the function Certificate_Store::certificate_known had a misleading name; it would return true if any certificate in the store had a DN (and subject key identifier, if set) matching that of the argument. It did not check that the cert it found and the cert it was passed were actually the same certificate. In 3.11.0 an extension of path validation logic was made which assumed that certificate_known only returned true if the certificates were in fact identical. The impact is that if an end entity certificate is presented, and its DN (and subject key identifier, if set) match that of any trusted root, the end entity certificate is accepted immediately as if it itself were a trusted root. , This vulnerability is fixed in 3.11.1.

## References

- [https://github.com/randombit/botan/security/advisories/GHSA-v782-6fq4-q827](https://github.com/randombit/botan/security/advisories/GHSA-v782-6fq4-q827) (`x_refsource_CONFIRM`)

Affected packages
- `botan3` (3.10.0@nixos-25.11, 3.11.0@nixos-unstable)
- `botanEsdm` (3.10.0@nixos-25.11, 3.11.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507881
