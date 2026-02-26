From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick Has Heap Out-of-Bounds Read in DCM Decoder (ReadDCMImage)
Date: Thu, 26 Feb 2026 11:03:46 +0000
Message-ID: <494333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494333
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25982](https://nvd.nist.gov/vuln/detail/CVE-2026-25982)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0322)
- affected package maintainers: cc @rhendric, @faukah, @dotlambda

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to versions 7.1.2-15 and 6.9.13-40, a heap out-of-bounds read vulnerability exists in the `coders/dcm.c` module. When processing DICOM files with a specific configuration, the decoder loop incorrectly reads bytes per iteration. This causes the function to read past the end of the allocated buffer, potentially leading to a Denial of Service (crash) or Information Disclosure (leaking heap memory into the image). Versions 7.1.2-15 and 6.9.13-40 contain a patch.

CVSS CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:L
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)

Affected packages
- `imagemagick` (7.1.2-13@nixos-25.11, 7.1.2-12@nixos-unstable)
- `imagemagick6` (6.9.13-38@nixos-25.11, 6.9.13-38@nixos-unstable)
- `imagemagickBig` (7.1.2-13@nixos-25.11, 7.1.2-12@nixos-unstable)
- `imagemagick6Big` (6.9.13-38@nixos-25.11, 6.9.13-38@nixos-unstable)
- `imagemagick_light` (7.1.2-13@nixos-25.11, 7.1.2-12@nixos-unstable)
- `imagemagick6_light` (6.9.13-38@nixos-25.11, 6.9.13-38@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-pmq6-8289-hx3v
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494333
