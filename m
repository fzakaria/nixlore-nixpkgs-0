From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cryptomator Hub OAuth token exchange HTTP downgrade via getAuthority() scheme confusion (CVE-2026-32303 bypass)
Date: Fri, 17 Apr 2026 12:14:25 +0000
Message-ID: <510869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510869
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33472](https://nvd.nist.gov/vuln/detail/CVE-2026-33472)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1139)

## Description

Cryptomator is an open-source client-side encryption application for cloud storage. Version 1.19.1 contains a logic flaw in CheckHostTrustController.getAuthority() that allows an attacker to bypass the security fix for CVE-2026-32303. The method hardcodes the URI scheme based on port number, causing HTTPS URLs with port 80 to produce the same authority string as HTTP URLs, which defeats both the consistency check and the HTTP block validation. An attacker with write access to a cloud-synced vault.cryptomator file can craft a Hub configuration where apiBaseUrl and authEndpoint use HTTPS with port 80 to pass auto-trust validation, while tokenEndpoint uses plaintext HTTP. The vault is auto-trusted without user prompt, and a network-positioned attacker can intercept the OAuth token exchange to access the Cryptomator Hub API as the victim. This issue has been fixed in version 1.19.2.

## References

- [https://github.com/cryptomator/cryptomator/security/advisories/GHSA-9q8x-whrw-x44p](https://github.com/cryptomator/cryptomator/security/advisories/GHSA-9q8x-whrw-x44p) (`x_refsource_CONFIRM`)
- [https://github.com/cryptomator/cryptomator/pull/4179](https://github.com/cryptomator/cryptomator/pull/4179) (`x_refsource_MISC`)
- [https://github.com/cryptomator/cryptomator/releases/tag/1.19.2](https://github.com/cryptomator/cryptomator/releases/tag/1.19.2) (`x_refsource_MISC`)

**4.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:R/S:U/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `cryptomator` (1.19.2@nixos-25.11, 1.19.2@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510869
