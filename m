From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: editorconfig-core-c has incomplete fix for CVE-2023-0341
Date: Sun, 19 Apr 2026 15:02:59 +0000
Message-ID: <511414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511414
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-40489](https://nvd.nist.gov/vuln/detail/CVE-2026-40489)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1152)

## Description

editorconfig-core-c  is an EditorConfig core library for use by plugins supporting EditorConfig parsing. Versions up to and including 0.12.10 have a stack-based buffer overflow in ec_glob() that allows an attacker to crash any application using libeditorconfig by providing a specially crafted directory structure and .editorconfig file. This is an incomplete fix for CVE-2023-0341. The pcre_str buffer was protected in 0.12.6 but the adjacent l_pattern[8194] stack buffer received no equivalent protection. On Ubuntu 24.04, FORTIFY_SOURCE converts the overflow to SIGABRT (DoS). Version 0.12.11 contains an updated fix.

## References

- [https://github.com/editorconfig/editorconfig-core-c/security/advisories/GHSA-97xg-vrcq-254h](https://github.com/editorconfig/editorconfig-core-c/security/advisories/GHSA-97xg-vrcq-254h) (`x_refsource_CONFIRM`)
- [https://github.com/editorconfig/editorconfig-core-c/commit/5159be88ad50641d9843289adda791ba300421ff](https://github.com/editorconfig/editorconfig-core-c/commit/5159be88ad50641d9843289adda791ba300421ff) (`x_refsource_MISC`)

Affected packages
- `editorconfig-core-c` (0.12.9@nixos-25.11, 0.12.9@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/511414
