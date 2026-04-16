From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pillow is vulnerable to a FITS GZIP decompression bomb
Date: Thu, 16 Apr 2026 07:39:18 +0000
Message-ID: <510505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510505
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40192](https://nvd.nist.gov/vuln/detail/CVE-2026-40192)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1124)

## Description

Pillow is a Python imaging library. Versions 10.3.0 through 12.1.1 did not limit the amount of GZIP-compressed data read when decoding a FITS image, making them vulnerable to decompression bomb attacks. A specially crafted FITS file could cause unbounded memory consumption, leading to denial of service (OOM crash or severe performance degradation). If users are unable to immediately upgrade, they should only open specific image formats, excluding FITS, as a workaround.

## References

- [https://github.com/python-pillow/Pillow/security/advisories/GHSA-whj4-6x5x-4v2j](https://github.com/python-pillow/Pillow/security/advisories/GHSA-whj4-6x5x-4v2j) (`x_refsource_CONFIRM`)
- [https://github.com/python-pillow/Pillow/pull/9521](https://github.com/python-pillow/Pillow/pull/9521) (`x_refsource_MISC`)
- [https://github.com/python-pillow/Pillow/commit/3cb854e8b2bab43f40e342e665f9340d861aa628](https://github.com/python-pillow/Pillow/commit/3cb854e8b2bab43f40e342e665f9340d861aa628) (`x_refsource_MISC`)
- [https://pillow.readthedocs.io/en/stable/releasenotes/12.2.0.html#prevent-fits-decompression-bomb](https://pillow.readthedocs.io/en/stable/releasenotes/12.2.0.html#prevent-fits-decompression-bomb) (`x_refsource_MISC`)

Affected packages
- `python312Packages.pillow` (12.1.1@nixos-25.11)
- `python313Packages.pillow` (12.1.1@nixos-25.11, 12.1.1@nixos-unstable)
- `python314Packages.pillow` (12.1.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510505
