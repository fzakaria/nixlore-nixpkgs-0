From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dasel: Index-out-of-range panic in dasel selector lexer on trailing backslash in quoted string
Date: Tue, 21 Jul 2026 11:28:55 +0000
Message-ID: <544180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544180
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2223)

## [CVE-2026-46377](https://nvd.nist.gov/vuln/detail/CVE-2026-46377)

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

**Dasel: Index-out-of-range panic in dasel selector lexer on trailing backslash in quoted string**
Dasel is a command-line tool and library for querying, modifying, and transforming data structures. From 3.0.0 until 3.10.1, the escape sequence handler in (*Tokenizer).parseCurRune in selector/lexer/tokenize.go increments past a trailing backslash in a quoted string such as "\ or '\ and then reads p.src[pos] without a bounds check, allowing attacker-controlled selector strings to trigger a Go index-out-of-range panic. This issue is fixed in version 3.10.1.

### References

- [https://github.com/TomWright/dasel/security/advisories/GHSA-m5j3-4634-c2vq](https://github.com/TomWright/dasel/security/advisories/GHSA-m5j3-4634-c2vq) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/TomWright/dasel/commit/5fc1172287df89860caf139b146007d7ed12178c](https://github.com/TomWright/dasel/commit/5fc1172287df89860caf139b146007d7ed12178c) (`x_refsource_MISC`)
- [https://github.com/TomWright/dasel/releases/tag/v3.10.1](https://github.com/TomWright/dasel/releases/tag/v3.10.1) (`x_refsource_MISC`)

### Affected packages

- `dasel` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dasel+in%3Atitle+-%3E+in%3Atitle))
  - 3.8.1@nixos-26.05
  - 3.8.1@nixos-unstable
Affected package maintainers: cc @0x4A6F

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544180
