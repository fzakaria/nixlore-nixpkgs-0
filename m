From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mistune Math Plugin XSS Escape Bypass
Date: Wed, 27 May 2026 10:05:31 +0000
Message-ID: <524786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524786
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-44708](https://nvd.nist.gov/vuln/detail/CVE-2026-44708)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1733)
- affected package maintainers: cc @dotlambda

## Description

Mistune is a Python Markdown parser with renderers and plugins. Prior to 3.2.1, the mistune math plugin renders inline math ($...$) and block math ($$...$$) by concatenating the raw user-supplied content directly into the HTML output without any HTML escaping. This occurs even when the parser is explicitly created with escape=True, which is supposed to guarantee that all user-controlled text is sanitised before reaching the DOM. This vulnerability is fixed in 3.2.1.

## References

- [https://github.com/lepture/mistune/security/advisories/GHSA-8g87-j6q8-g93x](https://github.com/lepture/mistune/security/advisories/GHSA-8g87-j6q8-g93x) (`x_refsource_CONFIRM`)
- [https://github.com/lepture/mistune/releases/tag/v3.2.1](https://github.com/lepture/mistune/releases/tag/v3.2.1) (`x_refsource_MISC`)

**6.1 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

Affected packages
- `python312Packages.mistune` (3.1.4@nixos-25.11)
- `python313Packages.mistune` (3.1.4@nixos-25.11, 3.2.0@nixos-unstable)
- `python314Packages.mistune` (3.2.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524786
