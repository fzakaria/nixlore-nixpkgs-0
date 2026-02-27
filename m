From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick vulnerable to Release of Invalid Pointer in BilateralBlur when memory allocation fails
Date: Fri, 27 Feb 2026 20:23:06 +0000
Message-ID: <494969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494969
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-22770](https://nvd.nist.gov/vuln/detail/CVE-2026-22770)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0483)

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. The BilateralBlurImage method will allocate a set of double buffers inside AcquireBilateralTLS. But, in versions prior to 7.1.2-13, the last element in the set is not properly initialized. This will result in a release of an invalid pointer inside DestroyBilateralTLS when the memory allocation fails. Version 7.1.2-13 contains a patch for the issue.

CVSS CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:L/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): Low (L)
- Availability (A): High (H)

Affected packages
- `imagemagick` (7.1.2-8@nixos-unstable)
- `imagemagick6` (6.9.13-10@nixos-unstable)
- `imagemagickBig` (7.1.2-8@nixos-unstable)
- `imagemagick6Big` (6.9.13-10@nixos-unstable)
- `imagemagick_light` (7.1.2-8@nixos-unstable)
- `imagemagick6_light` (6.9.13-10@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494969
