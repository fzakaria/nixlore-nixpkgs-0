From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenImageIO: Segmentation Fault in BmpInput::read_native_scanline (bmpinput.cpp:399)
Date: Fri, 18 Sep 2026 09:44:16 +0000
Message-ID: <564530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564530
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2659)

## [CVE-2026-50291](https://nvd.nist.gov/vuln/detail/CVE-2026-50291)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**OpenImageIO: Segmentation Fault in BmpInput::read_native_scanline (bmpinput.cpp:399)**
OpenImageIO is a toolset for reading, writing, and manipulating image files of any image file format relevant to VFX / animation. Prior to versions 3.0.16.0 and 3.1.11.0, processing a crafted BMP file through oiiotool or an application linked to OpenImageIO can reach BMP palette handling in src/bmp.imageio/bmpinput.cpp with an empty color table. BmpInput::read_native_scanline then performs an invalid palette read while decoding an RLE-compressed scanline, causing a process crash and denial of service. This issue is fixed in versions 3.0.16.0 and 3.1.11.0.

### References

- [https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-q3c7-3225-66h7](https://github.com/AcademySoftwareFoundation/OpenImageIO/security/advisories/GHSA-q3c7-3225-66h7) (`x_refsource_CONFIRM`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5030](https://github.com/AcademySoftwareFoundation/OpenImageIO/pull/5030) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/91500ed58ce927b7e710c6bbc3b7f795bb0791b5](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/91500ed58ce927b7e710c6bbc3b7f795bb0791b5) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/be984856e315e0a82cd866745b544c8c4cb8bd45](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/be984856e315e0a82cd866745b544c8c4cb8bd45) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/ee3370d004d5895554239b4302c59eedb721f086](https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/ee3370d004d5895554239b4302c59eedb721f086) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.16.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.0.16.0) (`x_refsource_MISC`)
- [https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.11.0](https://github.com/AcademySoftwareFoundation/OpenImageIO/releases/tag/v3.1.11.0) (`x_refsource_MISC`)

### Affected packages

- `openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+openimageio+in%3Atitle+-%3E+in%3Atitle))
  - 3.1.13.1@nixos-26.05
  - 3.1.14.1@nixos-unstable
- `python313Packages.openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.openimageio+in%3Atitle+-%3E+in%3Atitle))
  - 3.1.13.1@nixos-26.05
  - 3.1.14.1@nixos-unstable
- `python314Packages.openimageio` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.openimageio+in%3Atitle+-%3E+in%3Atitle))
  - 3.1.13.1@nixos-26.05
  - 3.1.14.1@nixos-unstable
Affected package maintainers: cc @yzx9

### Additional comment
```
Needs something for stable.
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564530
