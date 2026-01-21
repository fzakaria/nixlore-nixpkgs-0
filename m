From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Heap buffer overflow with attacker-controlled data in XBM parser
Date: Wed, 21 Jan 2026 19:35:51 +0000
Message-ID: <482396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482396
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-23876](https://nvd.nist.gov/vuln/detail/CVE-2026-23876)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0074)
- affected package maintainers: cc @dotlambda, @rhendric, @faukah

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. Prior to versions 7.1.2-13 and 6.9.13-38, a heap buffer overflow vulnerability in the XBM image decoder (ReadXBMImage) allows an attacker to write controlled data past the allocated heap buffer when processing a maliciously crafted image file. Any operation that reads or identifies an image can trigger the overflow, making it exploitable via common image upload and processing pipelines. Versions 7.1.2-13 and 6.9.13-38 fix the issue.

CVSS CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `imagemagick` (7.1.2-8@nixos-25.05, 7.1.2-8@nixos-unstable)
- `imagemagick6` (6.9.13-10@nixos-25.05, 6.9.13-10@nixos-unstable)
- `imagemagickBig` (7.1.2-8@nixos-25.05, 7.1.2-8@nixos-unstable)
- `imagemagick6Big` (6.9.13-10@nixos-25.05, 6.9.13-10@nixos-unstable)
- `imagemagick_light` (7.1.2-8@nixos-25.05, 7.1.2-8@nixos-unstable)
- `imagemagick6_light` (6.9.13-10@nixos-25.05, 6.9.13-10@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-r49w-jqq3-3gx8
Upstream fix: https://github.com/ImageMagick/ImageMagick/commit/2fae24192b78fdfdd27d766fd21d90aeac6ea8b8
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/482396
