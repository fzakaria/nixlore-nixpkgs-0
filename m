From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Terser: Input sourcemap sourcesContent leaks, revealing input source code
Date: Tue, 01 Dec 2026 20:51:59 +0000
Message-ID: <596258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596258
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3742)

## [CVE-2026-140012](https://tracker.security.nixos.org/suggestions/by-id/80891) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-140012))

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Terser: Input sourcemap sourcesContent leaks, revealing input source code**
Terser is a JavaScript parser, mangler, and compressor toolkit for ES6+. Prior to 4.8.2, and from 5.0.0 to before 5.51.3, when minify() is given an input source map through the sourceMap.content option, Terser copies that map's sourcesContent into the generated source map even when includeSources is false. Anyone who receives the generated source map can read the original source code, which may include comments, constants, or embedded secret tokens. This issue is fixed in versions 4.8.2 and 5.51.3.

### References

- [https://github.com/terser/terser/releases/tag/v4.8.2](https://github.com/terser/terser/releases/tag/v4.8.2) (`x_refsource_MISC`)
- [https://github.com/terser/terser/releases/tag/v5.51.3](https://github.com/terser/terser/releases/tag/v5.51.3) (`x_refsource_MISC`)
- [https://github.com/terser/terser/security/advisories/GHSA-6jpm-p5cq-9q44](https://github.com/terser/terser/security/advisories/GHSA-6jpm-p5cq-9q44) (`x_refsource_CONFIRM`)
- [https://github.com/terser/terser/commit/a63e814e816405e1d9cad106b1aeaa29c5c12bdc](https://github.com/terser/terser/commit/a63e814e816405e1d9cad106b1aeaa29c5c12bdc) (`x_refsource_MISC`)
- [https://github.com/terser/terser/commit/bab93bde6e2156cdd2fdd27eadc4dffd7362dee3](https://github.com/terser/terser/commit/bab93bde6e2156cdd2fdd27eadc4dffd7362dee3) (`x_refsource_MISC`)

## Affected packages

- `terser` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+terser+in%3Atitle))
  - 5.51.2@master
  - 5.47.1@release-26.05
  - 5.51.2@release-26.11

## Affected package maintainers

@talyz

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596258
