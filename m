From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Addressable has a Regular Expression Denial of Service in Addressable templates
Date: Wed, 08 Apr 2026 12:21:41 +0000
Message-ID: <507909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507909
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-35611](https://nvd.nist.gov/vuln/detail/CVE-2026-35611)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0989)

## Description

Addressable is an alternative implementation to the URI implementation that is part of Ruby's standard library. From 2.3.0 to before 2.9.0, within the URI template implementation in Addressable, two classes of URI template generate regular expressions vulnerable to catastrophic backtracking. Templates using the * (explode) modifier with any expansion operator (e.g., {foo*}, {+var*}, {#var*}, {/var*}, {.var*}, {;var*}, {?var*}, {&var*}) generate patterns with nested unbounded quantifiers that are O(2^n) when matched against a maliciously crafted URI. Templates using multiple variables with the + or # operators (e.g., {+v1,v2,v3}) generate patterns with O(n^k) complexity due to the comma separator being within the matched character class, causing ambiguous backtracking across k variables. When matched against a maliciously crafted URI, this can result in catastrophic backtracking and uncontrolled resource consumption, leading to denial of service. This vulnerability is fixed in 2.9.0.

## References

- [https://github.com/sporkmonger/addressable/security/advisories/GHSA-h27x-rffw-24p4](https://github.com/sporkmonger/addressable/security/advisories/GHSA-h27x-rffw-24p4) (`x_refsource_CONFIRM`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `rubyPackages.addressable` (2.8.7@nixos-25.11, 2.8.7@nixos-unstable)
- `rubyPackages_3_1.addressable`
- `rubyPackages_3_2.addressable`
- `rubyPackages_3_3.addressable` (2.8.7@nixos-25.11, 2.8.7@nixos-unstable)
- `rubyPackages_3_4.addressable` (2.8.7@nixos-25.11, 2.8.7@nixos-unstable)
- `rubyPackages_4_0.addressable` (2.8.7@nixos-25.11, 2.8.7@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507909
