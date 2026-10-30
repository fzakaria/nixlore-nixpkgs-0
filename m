From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GraphQL-core: Denial of service via memory leak in aborted validations
Date: Fri, 30 Oct 2026 08:31:04 +0000
Message-ID: <580835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580835
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3224)

## [CVE-2026-119286](https://tracker.security.nixos.org/suggestions/by-id/63490) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-119286))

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

**GraphQL-core: Denial of service via memory leak in aborted validations**
GraphQL-core is a Python port of the GraphQL.js reference implementation. From 3.3.0a3 until 3.3.1, validate() reuses a module-level ValidationAbortedError when a document exceeds max_errors. Python appends frames to the reused exception's traceback on every raise, retaining each document, validation context, and error set for the process lifetime. An unauthenticated client can repeatedly submit a small document with more than 100 validation errors to cause unbounded memory growth before query execution, eventually exhausting worker memory without disclosing or modifying data. This issue is fixed in version 3.3.1.

### References

- [https://github.com/graphql-python/graphql-core/security/advisories/GHSA-mpqx-q82w-9x46](https://github.com/graphql-python/graphql-core/security/advisories/GHSA-mpqx-q82w-9x46) (`x_refsource_CONFIRM`)
- [https://github.com/graphql-python/graphql-core/issues/287](https://github.com/graphql-python/graphql-core/issues/287) (`x_refsource_MISC`)
- [https://github.com/graphql-python/graphql-core/pull/288](https://github.com/graphql-python/graphql-core/pull/288) (`x_refsource_MISC`)
- [https://github.com/graphql-python/graphql-core/commit/3c319fd9f4b8f6c9db4189520561bf8dd0e70be9](https://github.com/graphql-python/graphql-core/commit/3c319fd9f4b8f6c9db4189520561bf8dd0e70be9) (`x_refsource_MISC`)
- [https://github.com/graphql-python/graphql-core/releases/tag/v3.3.1](https://github.com/graphql-python/graphql-core/releases/tag/v3.3.1) (`x_refsource_MISC`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/580835
