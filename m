From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick has a Heap overflow caused by integer overflow/wraparound in viff encoder on 32-bit builds
Date: Tue, 14 Apr 2026 11:24:52 +0000
Message-ID: <509927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509927
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33900](https://nvd.nist.gov/vuln/detail/CVE-2026-33900)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1105)
- affected package maintainers: cc @dotlambda, @rhendric, @faukah

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. In versions below both 7.1.2-19 and 6.9.13-44, the viff encoder contains an integer truncation/wraparound issue on 32-bit builds that could trigger an out of bounds heap write, potentially causing a crash. This issue has been fixed in versions 6.9.13-44 and 7.1.2-19.

## References

- [https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-v67w-737x-v2c9](https://github.com/ImageMagick/ImageMagick/security/advisories/GHSA-v67w-737x-v2c9) (`x_refsource_CONFIRM`)
- [https://github.com/ImageMagick/ImageMagick/commit/d27b840a61b322419a66d0d192ff56d52498148d](https://github.com/ImageMagick/ImageMagick/commit/d27b840a61b322419a66d0d192ff56d52498148d) (`x_refsource_MISC`)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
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

## Additional comment
```
Very low impact, we do not have 32 bits system in tier 1 and 2 targets.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/509927
