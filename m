From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?CyberChef=E2=80=99s_pretty-recipe_parser_vulnerable_to_client-s?= =?utf-8?q?ide_ReDoS_/_CPU_exhaustion_when_parsing_a_malformed_#recipe=3D_?= =?utf-8?q?URL?=
Date: Tue, 11 Aug 2026 08:32:16 +0000
Message-ID: <551402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551402
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2388)

## [CVE-2026-72912](https://nvd.nist.gov/vuln/detail/CVE-2026-72912)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**CyberChef’s pretty-recipe parser vulnerable to client-side ReDoS / CPU exhaustion when parsing a malformed #recipe= URL**
CyberChef is a web app for encryption, encoding, compression, and data analysis. Prior to 11.3.0, CyberChef's pretty-recipe parser in src/core/Utils.mjs can exhaust client-side CPU when a malformed #recipe= URL fragment containing a large number of unmatched quote characters reaches Utils.parseRecipeConfig(). The function synchronously applies a complex global regular expression that may perform heavy backtracking before rejecting the input, causing the victim's browser tab to freeze during startup for seconds or longer. No code execution, data exfiltration, or privilege escalation occurs. This issue is fixed in version 11.3.0.

### References

- [https://github.com/gchq/CyberChef/security/advisories/GHSA-w74r-jxjh-gwr6](https://github.com/gchq/CyberChef/security/advisories/GHSA-w74r-jxjh-gwr6) (`x_refsource_CONFIRM`)
- [https://github.com/gchq/CyberChef/pull/2687](https://github.com/gchq/CyberChef/pull/2687) (`x_refsource_MISC`)
- [https://github.com/gchq/CyberChef/commit/f77ddf489050b339faa978bb28da954bafd289ae](https://github.com/gchq/CyberChef/commit/f77ddf489050b339faa978bb28da954bafd289ae) (`x_refsource_MISC`)
- [https://github.com/gchq/CyberChef/releases/tag/v11.3.0](https://github.com/gchq/CyberChef/releases/tag/v11.3.0) (`x_refsource_MISC`)

### Affected packages

- `cyberchef` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+cyberchef+in%3Atitle+-%3E+in%3Atitle))
  - 11.0.0@nixos-26.05
  - 11.2.0@nixos-unstable
Affected package maintainers: cc @aldenparker, @sebastianblunt

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/551402
