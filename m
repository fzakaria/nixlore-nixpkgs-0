From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?SiYuan_has_a_SVG_Sanitizer_Bypass_via_`<animate>`_Element_?= =?utf-8?q?=E2=80=94_Unauthenticated_XSS?=
Date: Wed, 11 Mar 2026 12:23:47 +0000
Message-ID: <498854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498854
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-31807](https://nvd.nist.gov/vuln/detail/CVE-2026-31807)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0620)
- affected package maintainers: cc @TomaSajt, @L-Trump

## Description

SiYuan is a personal knowledge management system. Prior to 3.5.10, SiYuan's SVG sanitizer (SanitizeSVG) blocks dangerous elements (<script>, <iframe>, <foreignobject>) and removes on* event handlers and javascript: in href attributes. However, it does NOT block SVG animation elements (<animate>, <set>) which can dynamically set attributes to dangerous values at runtime, bypassing the static sanitization. This allows an attacker to inject executable JavaScript into the unauthenticated /api/icon/getDynamicIcon endpoint (type=8), creating a reflected XSS. This is a bypass of the fix for CVE-2026-29183 (fixed in v3.5.9). This vulnerability is fixed in v3.5.10.

Affected packages
- `siyuan` (3.5.4@nixos-25.11, 3.5.8@nixos-unstable)

## Additional comment
```
https://github.com/siyuan-note/siyuan/security/advisories/GHSA-5hc8-qmg8-pw27
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498854
