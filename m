From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mockoon: Path traversal in templated `filePath` lets a request escape the served directory (prefix-only base check)
Date: Fri, 10 Jul 2026 12:42:36 +0000
Message-ID: <540323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540323
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2137)

## [CVE-2026-59149](https://nvd.nist.gov/vuln/detail/CVE-2026-59149)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Mockoon: Path traversal in templated `filePath` lets a request escape the served directory (prefix-only base check)**
Mockoon provides way to design and run mock APIs. Prior to 9.7.0, a FILE response whose filePath embeds request data is confined by getSafeFilePath in packages/commons-server/src/libs/server/server.ts with resolvedPath.startsWith(staticBaseDir). That prefix test has no path-separator boundary, so a ../-escaped path whose absolute form string-prefixes the base directory passes, allowing an unauthenticated client to read files from sibling paths outside the served directory through HTTP sendFile, WebSocket, or callbacks. This issue is fixed in version 9.7.0.

### References

- [https://github.com/mockoon/mockoon/security/advisories/GHSA-8wqc-v2q8-vff2](https://github.com/mockoon/mockoon/security/advisories/GHSA-8wqc-v2q8-vff2) (`exploit`, `x_refsource_CONFIRM`)
- [https://github.com/mockoon/mockoon/pull/2255](https://github.com/mockoon/mockoon/pull/2255) (`x_refsource_MISC`)
- [https://github.com/mockoon/mockoon/commit/b42bdfb7f82e83f0e81bea8e6fe41adf5ec82585](https://github.com/mockoon/mockoon/commit/b42bdfb7f82e83f0e81bea8e6fe41adf5ec82585) (`x_refsource_MISC`)
- [https://github.com/mockoon/mockoon/releases/tag/v9.7.0](https://github.com/mockoon/mockoon/releases/tag/v9.7.0) (`x_refsource_MISC`)
- [https://mockoon.com/releases/9.7.0](https://mockoon.com/releases/9.7.0) (`x_refsource_MISC`)

### Affected packages

- `mockoon` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+mockoon+in%3Atitle+-%3E+in%3Atitle))
  - 9.6.1@nixos-26.05
  - 9.6.1@nixos-unstable

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540323
