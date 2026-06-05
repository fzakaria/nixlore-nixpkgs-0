From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strawberry GraphQL information leak and DoS
Date: Fri, 05 Jun 2026 07:33:44 +0000
Message-ID: <528258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528258
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1863)

## [CVE-2026-45739](https://nvd.nist.gov/vuln/detail/CVE-2026-45739)

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Strawberry GraphQL: Default GraphiQL may expose HTTP headers in URLs**
Strawberry GraphQL is a library for creating GraphQL APIs. In versions 0.288.4 through 0.315.3, Strawberry's bundled GraphiQL template wrote values from the GraphiQL headers editor into the browser URL query string. If a user entered a sensitive header, such as `Authorization: Bearer <token>`, the value could become visible in browser history, copied links, and server/proxy/CDN access logs after a page reload or shared request. Version 0.315.4 patches the issue.

### References

- [https://github.com/strawberry-graphql/strawberry/security/advisories/GHSA-x97m-qp5c-w9xj](https://github.com/strawberry-graphql/strawberry/security/advisories/GHSA-x97m-qp5c-w9xj) (`x_refsource_CONFIRM`)
- [https://github.com/strawberry-graphql/strawberry/issues/4398](https://github.com/strawberry-graphql/strawberry/issues/4398) (`x_refsource_MISC`)
- [https://github.com/strawberry-graphql/strawberry/pull/2842](https://github.com/strawberry-graphql/strawberry/pull/2842) (`x_refsource_MISC`)
- [https://github.com/strawberry-graphql/strawberry/commit/9315ef80a621ae50ca0bc5c82f560ca4ee7e47a9](https://github.com/strawberry-graphql/strawberry/commit/9315ef80a621ae50ca0bc5c82f560ca4ee7e47a9) (`x_refsource_MISC`)
- [https://github.com/strawberry-graphql/strawberry/releases/tag/0.315.4](https://github.com/strawberry-graphql/strawberry/releases/tag/0.315.4) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.strawberry-graphql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.strawberry-graphql+in%3Atitle+-%3E+in%3Atitle))
  - 0.289.2@nixos-26.05
  - 0.289.2@nixos-unstable
- `pkgsRocm.python3Packages.strawberry-graphql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.strawberry-graphql+in%3Atitle+-%3E+in%3Atitle))
  - 0.289.2@nixos-26.05
  - 0.289.2@nixos-unstable
Affected package maintainers: cc @Izorkin

## [CVE-2026-47706](https://nvd.nist.gov/vuln/detail/CVE-2026-47706)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Strawberry GraphQL has a Circular Fragment Reference DOS**
Strawberry GraphQL is a library for creating GraphQL APIs. In versions 0.71.0 through 0.315.6, the QueryDepthLimiter extension is vulnerable to an Application-level DOS due to a lack of cycle detection in fragment spreads. When a query contains circular fragment references the determine_depth function enters an infinite recursion, leading to a RecursionError and crashing the validation process. Version 0.315.7 patches the issue.

### References

- [https://github.com/strawberry-graphql/strawberry/security/advisories/GHSA-qfwv-87qj-98xq](https://github.com/strawberry-graphql/strawberry/security/advisories/GHSA-qfwv-87qj-98xq) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/strawberry-graphql/strawberry/releases/tag/0.315.7](https://github.com/strawberry-graphql/strawberry/releases/tag/0.315.7) (`x_refsource_MISC`)

### Affected packages

- `python313Packages.strawberry-graphql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.strawberry-graphql+in%3Atitle+-%3E+in%3Atitle))
  - 0.289.2@nixos-26.05
  - 0.289.2@nixos-unstable
- `pkgsRocm.python3Packages.strawberry-graphql` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.strawberry-graphql+in%3Atitle+-%3E+in%3Atitle))
  - 0.289.2@nixos-26.05
  - 0.289.2@nixos-unstable
Affected package maintainers: cc @Izorkin

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528258
