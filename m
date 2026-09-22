From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dasel: Selector lexer panics on trailing whitespace in `parseCurRune`
Date: Tue, 22 Sep 2026 06:28:25 +0000
Message-ID: <565739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565739
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2703)

## [CVE-2026-62866](https://nvd.nist.gov/vuln/detail/CVE-2026-62866)

**6.2 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Dasel: Selector lexer panics on trailing whitespace in `parseCurRune`**
Dasel is a command-line tool and library for querying, modifying, and transforming data structures. From 3.0.0 until 3.11.2, selector/lexer/tokenize.go parseCurRune advances the input index across trailing whitespace and then reads the source at the exhausted index without an end-of-input check. A selector ending in whitespace, including input passed through lexer.NewTokenizer(...).Tokenize() or dasel.Query, can therefore cause an index-out-of-range panic and terminate the process. This issue is fixed in version 3.11.2.

### References

- [https://github.com/TomWright/dasel/security/advisories/GHSA-65gg-g7rw-6cpc](https://github.com/TomWright/dasel/security/advisories/GHSA-65gg-g7rw-6cpc) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/TomWright/dasel/commit/eee03aec28d4a33d6138098d065b7b37b85e3c55](https://github.com/TomWright/dasel/commit/eee03aec28d4a33d6138098d065b7b37b85e3c55) (`x_refsource_MISC`)
- [https://github.com/TomWright/dasel/releases/tag/v3.11.2](https://github.com/TomWright/dasel/releases/tag/v3.11.2) (`x_refsource_MISC`)

### Affected packages

- `dasel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dasel+in%3Atitle+-%3E+in%3Atitle))
Affected package maintainers: cc @0x4A6F

### Additional comment
```
Needs a backport
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565739
