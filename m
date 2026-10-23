From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GraphQL-core: Denial of service via quadratic complexity in the OverlappingFieldsCanBeMerged validation rule
Date: Fri, 23 Oct 2026 11:32:21 +0000
Message-ID: <577785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577785
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3151)

## [CVE-2026-75507](https://tracker.security.nixos.org/suggestions/by-id/60090) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-75507))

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

**GraphQL-core: Denial of service via quadratic complexity in the OverlappingFieldsCanBeMerged validation rule**
GraphQL-core is a Python port of the GraphQL.js reference implementation. From 3.0.0 until 3.2.12 and 3.3.0rc1, the OverlappingFieldsCanBeMerged rule in specified_rules repeatedly compares fields that share response names and recursively re-compares flattened inline fragments during the validation phase. The prior named-fragment memoization does not cover this path, so nested repeated inline fragments can drive quadratic and worst-case O(n²·m²) CPU work before any resolver or AST-based depth or complexity control runs. An unauthenticated remote attacker can submit a shallow, highly compressible GraphQL query that pins a worker process and can saturate a multi-worker service. This issue is fixed in versions 3.2.12 and 3.3.0rc1.

### References

- [https://github.com/graphql-python/graphql-core/security/advisories/GHSA-vj8h-fx38-h3vc](https://github.com/graphql-python/graphql-core/security/advisories/GHSA-vj8h-fx38-h3vc) (`x_refsource_CONFIRM`)
- [https://github.com/graphql-python/graphql-core/commit/150e59814d97d12140be005a558c93188ef89198](https://github.com/graphql-python/graphql-core/commit/150e59814d97d12140be005a558c93188ef89198) (`x_refsource_MISC`)
- [https://github.com/graphql-python/graphql-core/commit/29c2753a7ee30a96a4109e7c6add1a2dae0497d7](https://github.com/graphql-python/graphql-core/commit/29c2753a7ee30a96a4109e7c6add1a2dae0497d7) (`x_refsource_MISC`)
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
GitHub: https://github.com/NixOS/nixpkgs/issues/577785
