From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mistune TOC Anchor Injection XSS
Date: Wed, 27 May 2026 10:05:29 +0000
Message-ID: <524785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524785
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-44898](https://nvd.nist.gov/vuln/detail/CVE-2026-44898)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1732)
- affected package maintainers: cc @dotlambda

## Description

Mistune is a Python Markdown parser with renderers and plugins. Prior to 3.2.1, render_toc_ul() builds a  table-of-contents tree from a list of (level, id, text) tuples. Both the id value (used as href="#<id>") and the text value (used as the visible link label) are inserted into <a> tags via a plain Python format string — with no HTML escaping applied to either value. When heading IDs are derived from user-supplied heading text (the standard use-case for readable slug anchors), an attacker can craft a heading whose text breaks out of the href="#..." attribute context, injecting arbitrary HTML tags including <script> blocks directly into the rendered TOC. This vulnerability is fixed in 3.2.1.

## References

- [https://github.com/lepture/mistune/security/advisories/GHSA-6269-cqxg-mhhv](https://github.com/lepture/mistune/security/advisories/GHSA-6269-cqxg-mhhv) (`x_refsource_CONFIRM`)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/524785
