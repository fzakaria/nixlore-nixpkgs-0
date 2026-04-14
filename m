From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick is vulnerable to Stack Overflow in DestroyXMLTree()
Date: Tue, 14 Apr 2026 11:24:38 +0000
Message-ID: <509922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509922
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33908](https://nvd.nist.gov/vuln/detail/CVE-2026-33908)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1100)
- affected package maintainers: cc @dotlambda, @rhendric, @faukah

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. In versions below both 7.1.2-19 and 6.9.13-44, Magick frees the memory of the XML tree via the `DestroyXMLTree()` function; however, this process is executed recursively with no depth limit imposed. When Magick processes an XML file with deeply nested structures, it will exhaust the stack memory, resulting in a Denial of Service (DoS) attack. This issue has been fixed in versions 6.9.13-44 and 7.1.2-19.

## References

- [https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-fwvm-ggf6-2p4x](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-fwvm-ggf6-2p4x) (`x_refsource_CONFIRM`)
- [https://github.com/ImageMagick/ImageMagick/commit/ccdc01180276aa2cb3d4a32a611aa4f417061cd8](https://github.com/ImageMagick/ImageMagick/commit/ccdc01180276aa2cb3d4a32a611aa4f417061cd8) (`x_refsource_MISC`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `imagemagick` (7.1.2-18@nixos-25.11, 7.1.2-17@nixos-unstable)
- `imagemagick6` (6.9.13-38@nixos-25.11)
- `imagemagickBig` (7.1.2-18@nixos-25.11, 7.1.2-17@nixos-unstable)
- `imagemagick6Big` (6.9.13-38@nixos-25.11)
- `imagemagick_light` (7.1.2-18@nixos-25.11, 7.1.2-17@nixos-unstable)
- `imagemagick6_light` (6.9.13-38@nixos-25.11)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509922
