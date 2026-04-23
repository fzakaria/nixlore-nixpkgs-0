From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypdf: Manipulated FlateDecode image dimensions can exhaust RAM
Date: Thu, 23 Apr 2026 09:33:46 +0000
Message-ID: <512705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512705
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41314](https://nvd.nist.gov/vuln/detail/CVE-2026-41314)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1234)
- affected package maintainers: cc @javaes

## Description

pypdf is a free and open-source pure-python PDF library. An attacker who uses a vulnerability present in versions prior to 6.10.2 can craft a PDF which leads to the RAM being exhausted. This requires accessing an image using `/FlateDecode` with large size values. This has been fixed in pypdf 6.10.2. As a workaround, one may apply the changes from the patch manually.

## References

- [https://github.com/py-pdf/pypdf/security/advisories/GHSA-x284-j5p8-9c5p](https://github.com/py-pdf/pypdf/security/advisories/GHSA-x284-j5p8-9c5p) (`x_refsource_CONFIRM`)
- [https://github.com/py-pdf/pypdf/pull/3734](https://github.com/py-pdf/pypdf/pull/3734) (`x_refsource_MISC`)
- [https://github.com/py-pdf/pypdf/commit/ac734dab4eef92bcce50d503949b4d9887d89f11](https://github.com/py-pdf/pypdf/commit/ac734dab4eef92bcce50d503949b4d9887d89f11) (`x_refsource_MISC`)

Affected packages
- `python312Packages.pypdf` (6.10.0@nixos-25.11)
- `python313Packages.pypdf` (6.10.0@nixos-25.11, 6.10.0@nixos-unstable)
- `python314Packages.pypdf` (6.10.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512705
