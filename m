From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenEXR has integer overflow in DWA decoder outBufferEnd pointer arithmetic (missed variant of CVE-2026-34589)
Date: Wed, 22 Apr 2026 14:51:50 +0000
Message-ID: <512420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512420
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40250](https://nvd.nist.gov/vuln/detail/CVE-2026-40250)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1217)
- affected package maintainers: cc @paperdigits

## Description

OpenEXR provides the specification and reference implementation of the EXR file format, an image storage format for the motion picture industry. In versions 3.4.0 through 3.4.9, 3.3.0 through 3.3.9, and 3.2.0 through 3.2.7, `internal_dwa_compressor.h:1040` performs `chan->width * chan->bytes_per_element` in `int32` arithmetic without a `(size_t)` cast. This is the same overflow pattern fixed in other decoders by CVE-2026-34589/34588/34544, but this line was missed. Versions 3.4.10, 3.3.10, and 3.2.8 contain a fix that addresses `internal_dwa_compressor.h:1040`.

## References

- [https://github.com/AcademySoftwareFoundation/openexr/security/advisories/GHSA-m5qw-23x2-6phj](https://github.com/AcademySoftwareFoundation/openexr/security/advisories/GHSA-m5qw-23x2-6phj) (`x_refsource_CONFIRM`)
- [https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.2.8](https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.2.8) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.3.10](https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.3.10) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.4.10](https://github.com/AcademySoftwareFoundation/openexr/releases/tag/v3.4.10) (`x_refsource_MISC`)

Affected packages
- `openexr` (3.3.8@nixos-25.11, 3.3.5@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512420
