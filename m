From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strawberry GraphQL: Synchronous permission checks can treat an awaitable authorization result as truthy
Date: Sat, 10 Oct 2026 08:25:02 +0000
Message-ID: <572412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572412
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2961)

## [CVE-2026-107728](https://tracker.security.nixos.org/suggestions/by-id/50202) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107728))

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Strawberry GraphQL: Synchronous permission checks can treat an awaitable authorization result as truthy**
Strawberry GraphQL is a library for creating GraphQL APIs. From 0.217.0 until 0.326.1, PermissionExtension.resolve() on a synchronous field resolver evaluates the result of has_permission() for truthiness. When a custom permission declares has_permission() as a normal function but returns an awaitable, supports_sync does not classify it as asynchronous, the awaitable is not awaited, and its inherently truthy object value permits the protected resolver to run even when the result would resolve to false. This affects synchronous field resolvers under both execute_sync() and execute(); permissions declared with async def has_permission() and synchronous permissions returning a boolean are not affected. This issue is fixed in version 0.326.1.

### References

- [https://github.com/strawberry-graphql/strawberry/security/advisories/GHSA-pfvf-fwfp-25mp](https://github.com/strawberry-graphql/strawberry/security/advisories/GHSA-pfvf-fwfp-25mp) (`x_refsource_CONFIRM`)
- [https://github.com/strawberry-graphql/strawberry/pull/4605](https://github.com/strawberry-graphql/strawberry/pull/4605) (`x_refsource_MISC`)
- [https://github.com/strawberry-graphql/strawberry/commit/2ebb79796c0e5ebb43cae1abd2b5a21363b1c00e](https://github.com/strawberry-graphql/strawberry/commit/2ebb79796c0e5ebb43cae1abd2b5a21363b1c00e) (`x_refsource_MISC`)
- [https://github.com/strawberry-graphql/strawberry/releases/tag/0.326.1](https://github.com/strawberry-graphql/strawberry/releases/tag/0.326.1) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.strawberry-graphql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.strawberry-graphql+in%3Atitle+-%3E+in%3Atitle))
  - 0.319.0@master
  - 0.263.1@release-25.05
  - 0.278.0@release-25.11
  - 0.289.2@release-26.05
- `python314Packages.strawberry-graphql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.strawberry-graphql+in%3Atitle+-%3E+in%3Atitle))
  - 0.319.0@master
- `pkgsRocm.python3Packages.strawberry-graphql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.strawberry-graphql+in%3Atitle+-%3E+in%3Atitle))
  - 0.289.2@release-26.05

## Affected package maintainers

@Izorkin

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572412
