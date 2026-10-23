From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GraphQL-core: Denial of service via comment tokens bypassing the parser's max_tokens limit
Date: Fri, 23 Oct 2026 11:33:07 +0000
Message-ID: <577794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577794
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3160)

## [CVE-2026-75508](https://tracker.security.nixos.org/suggestions/by-id/60269) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-75508))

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

**GraphQL-core: Denial of service via comment tokens bypassing the parser's max_tokens limit**
GraphQL-core is a Python port of the GraphQL.js reference implementation. From 3.2.3 until 3.2.12 and 3.3.0rc1, the parser's max_tokens limit in Parser.advance_lexer counts only non-comment tokens returned after Lexer.lookahead skips comments. Each skipped comment is still allocated as a Token and retained through token.next and token.prev, allowing a highly compressible comment-padded GraphQL document to pass a low token limit while consuming memory. An unauthenticated remote attacker can exhaust worker memory before AST-based depth or complexity controls run. This issue is fixed in versions 3.2.12 and 3.3.0rc1.

### References

- [https://github.com/graphql-python/graphql-core/security/advisories/GHSA-r77w-qph3-7vf8](https://github.com/graphql-python/graphql-core/security/advisories/GHSA-r77w-qph3-7vf8) (`x_refsource_CONFIRM`)
- [https://github.com/graphql-python/graphql-core/commit/437dea102e92fdf05a2971ca76787c5a5bad875a](https://github.com/graphql-python/graphql-core/commit/437dea102e92fdf05a2971ca76787c5a5bad875a) (`x_refsource_MISC`)
- [https://github.com/graphql-python/graphql-core/commit/80ef435a1808fbbcc4aaac63ae76771a1c91002d](https://github.com/graphql-python/graphql-core/commit/80ef435a1808fbbcc4aaac63ae76771a1c91002d) (`x_refsource_MISC`)
- [https://github.com/graphql-python/graphql-core/releases/tag/v3.2.12](https://github.com/graphql-python/graphql-core/releases/tag/v3.2.12) (`x_refsource_MISC`)
- [https://github.com/graphql-python/graphql-core/releases/tag/v3.3.0rc1](https://github.com/graphql-python/graphql-core/releases/tag/v3.3.0rc1) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.graphql-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.graphql-core+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.7@master
  - 3.2.7@release-26.05
- `python314Packages.graphql-core` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.graphql-core+in%3Atitle+-%3E+in%3Atitle))
  - 3.2.7@master
  - 3.2.7@release-26.05

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577794
