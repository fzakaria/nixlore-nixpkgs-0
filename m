From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick's Security Policy Bypass through config/policy-secure.xml via "fd handler" leads to stdin/stdout access
Date: Fri, 27 Feb 2026 20:12:35 +0000
Message-ID: <494947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494947
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-25966](https://nvd.nist.gov/vuln/detail/CVE-2026-25966)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0465)

## Description

ImageMagick is free and open-source software used for editing and manipulating digital images. The shipped "secure" security policy includes a rule intended to prevent reading/writing from standard streams. However, ImageMagick also supports fd:<n> pseudo-filenames (e.g., fd:0, fd:1). Prior to versions 7.1.2-15 and 6.9.13-40, this path form is not blocked by the secure policy templates, and therefore bypasses the protection goal of "no stdin/stdout." Versions 7.1.2-15 and 6.9.13-40 contain a patch by including a change to the more secure policies by default. As a workaround, add the change to one's security policy manually.

CVSS CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:L/I:L/A:L
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): Low (L)

Affected packages
- `imagemagick` (7.1.2-13@nixos-25.11, 7.1.2-12@nixos-unstable)
- `imagemagick6` (6.9.13-38@nixos-25.11, 6.9.13-38@nixos-unstable)
- `imagemagickBig` (7.1.2-13@nixos-25.11, 7.1.2-12@nixos-unstable)
- `imagemagick6Big` (6.9.13-38@nixos-25.11, 6.9.13-38@nixos-unstable)
- `imagemagick_light` (7.1.2-13@nixos-25.11, 7.1.2-12@nixos-unstable)
- `imagemagick6_light` (6.9.13-38@nixos-25.11, 6.9.13-38@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494947
