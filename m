From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cryptography has a buffer overflow if non-contiguous buffers were passed to APIs
Date: Thu, 09 Apr 2026 07:41:36 +0000
Message-ID: <508220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508220
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-39892](https://nvd.nist.gov/vuln/detail/CVE-2026-39892)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1018)

## Description

cryptography is a package designed to expose cryptographic primitives and recipes to Python developers. From 45.0.0 to before 46.0.7, if a non-contiguous buffer was passed to APIs which accepted Python buffers (e.g. Hash.update()), this could lead to buffer overflows. This vulnerability is fixed in 46.0.7.

## References

- [https://github.com/pyca/cryptography/security/advisories/GHSA-p423-j2cm-9vmq](https://github.com/pyca/cryptography/security/advisories/GHSA-p423-j2cm-9vmq) (`x_refsource_CONFIRM`)
- http://www.openwall.com/lists/oss-security/2026/04/08/12

Affected packages
- `python312Packages.cryptography` (46.0.5@nixos-25.11)
- `python313Packages.cryptography` (46.0.5@nixos-25.11, 46.0.5@nixos-unstable)
- `python314Packages.cryptography` (46.0.5@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508220
