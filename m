From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Soup Sieve: Regular Expression Denial of Service (ReDoS) in soupsieve Selector Parser
Date: Tue, 21 Jul 2026 11:25:37 +0000
Message-ID: <544164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544164
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2207)

## [CVE-2026-49477](https://nvd.nist.gov/vuln/detail/CVE-2026-49477)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Soup Sieve: Regular Expression Denial of Service (ReDoS) in soupsieve Selector Parser**
Soup Sieve is a CSS selector library designed to be used with Beautiful Soup 4. Prior to 2.8.4, the CSS selector parser in soupsieve contains a regular expression vulnerable to catastrophic backtracking when processing an attribute selector with an unterminated quoted value in soupsieve/css_parser.py, allowing an attacker who can supply untrusted CSS selector strings to soupsieve.compile() or Beautiful Soup .select() / .select_one() to cause CPU exhaustion and denial of service. This issue is fixed in version 2.8.4.

### References

- [https://github.com/facelessuser/soupsieve/security/advisories/GHSA-836r-79rf-4m37](https://github.com/facelessuser/soupsieve/security/advisories/GHSA-836r-79rf-4m37) (`x_refsource_CONFIRM`)
- [https://github.com/facelessuser/soupsieve/commit/eb4397618709186c109400448c6043b728217dc3](https://github.com/facelessuser/soupsieve/commit/eb4397618709186c109400448c6043b728217dc3) (`x_refsource_MISC`)
- [https://github.com/facelessuser/soupsieve/releases/tag/2.8.4](https://github.com/facelessuser/soupsieve/releases/tag/2.8.4) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.soupsieve` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.soupsieve+in%3Atitle+-%3E+in%3Atitle))
  - 2.8.3@nixos-26.05
  - 2.8.3@nixos-unstable
- `python314Packages.soupsieve` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.soupsieve+in%3Atitle+-%3E+in%3Atitle))
  - 2.8.3@nixos-26.05
  - 2.8.3@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544164
