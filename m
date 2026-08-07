From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dgraph: DQL Injection via unvalidated regexp filter argument in GraphQL query rewriter
Date: Fri, 07 Aug 2026 15:12:28 +0000
Message-ID: <550213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550213
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2370)

## [CVE-2026-63637](https://nvd.nist.gov/vuln/detail/CVE-2026-63637)

**8.6 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:L/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): Low (L)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): Low (L)

**Dgraph: DQL Injection via unvalidated regexp filter argument in GraphQL query rewriter**
Dgraph is an open source distributed GraphQL database. Prior to 25.3.8, maybeQuoteArg in graphql/resolve/query_rewriter.go passes regexp filter strings into generated DQL without quoting or validating the /pattern/flags form, allowing crafted GraphQL query or mutation filters to inject DQL operators, disclose unintended nodes, or expand modification and deletion targets. This issue is fixed in version 25.3.8.

### References

- [https://github.com/dgraph-io/dgraph/security/advisories/GHSA-33p8-wc97-5qcj](https://github.com/dgraph-io/dgraph/security/advisories/GHSA-33p8-wc97-5qcj) (`x_refsource_CONFIRM`)
- [https://github.com/dgraph-io/dgraph/commit/aaff09ab9608f87d88e9d601e71d271306083392](https://github.com/dgraph-io/dgraph/commit/aaff09ab9608f87d88e9d601e71d271306083392) (`x_refsource_MISC`)

### Affected packages

- `dgraph` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+dgraph+in%3Atitle+-%3E+in%3Atitle))
  - 25.3.3@nixos-26.05
  - 25.3.4@nixos-unstable
Affected package maintainers: cc @sarahec, @sigma

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550213
