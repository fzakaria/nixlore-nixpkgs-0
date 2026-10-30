From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LangGraph: Unencoded identifiers in LangGraph SDK v3 streaming can redirect authenticated GET requests
Date: Fri, 30 Oct 2026 08:40:24 +0000
Message-ID: <580861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580861
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3249)

## [CVE-2026-118667](https://tracker.security.nixos.org/suggestions/by-id/62979) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-118667))

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**LangGraph: Unencoded identifiers in LangGraph SDK v3 streaming can redirect authenticated GET requests**
LangGraph Python SDK is used to connect to running LangGraph API servers, manage assistants, threads and stream runs from Python applications. From langgraph-sdk 0.4.0 until 0.4.6, and from langgraph 1.2.3 until 1.2.14 when RemoteGraph v3 streaming uses an affected langgraph-sdk version, the synchronous and asynchronous v3 stream get_tree and _fetch_state helpers interpolate caller-controlled assistant_id and thread_id values into authenticated GET request paths without using _quote_path_param. Relative path segments can therefore be normalized into another readable path on the configured server while retaining authentication headers. This issue is fixed in langgraph-sdk 0.4.6 and langgraph 1.2.14.

### References

- [https://github.com/langchain-ai/langgraph/security/advisories/GHSA-3fx2-cqw9-xr3c](https://github.com/langchain-ai/langgraph/security/advisories/GHSA-3fx2-cqw9-xr3c) (`x_refsource_CONFIRM`)
- [https://github.com/langchain-ai/langgraph/pull/9213](https://github.com/langchain-ai/langgraph/pull/9213) (`x_refsource_MISC`)
- [https://github.com/langchain-ai/langgraph/commit/d89c7e100ec6fc1512544d23b0a7c5169699ef3e](https://github.com/langchain-ai/langgraph/commit/d89c7e100ec6fc1512544d23b0a7c5169699ef3e) (`x_refsource_MISC`)
- [https://github.com/langchain-ai/langgraph/releases/tag/1.2.14](https://github.com/langchain-ai/langgraph/releases/tag/1.2.14) (`x_refsource_MISC`)
- [https://github.com/langchain-ai/langgraph/releases/tag/sdk%3D%3D0.4.6](https://github.com/langchain-ai/langgraph/releases/tag/sdk%3D%3D0.4.6) (`x_refsource_MISC`)

## Affected packages

- `python313Packages.langgraph` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.langgraph+in%3Atitle+-%3E+in%3Atitle))
  - 1.2.11@master
  - 1.1.10@release-26.05
- `python314Packages.langgraph` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.langgraph+in%3Atitle+-%3E+in%3Atitle))
  - 1.2.11@master
  - 1.1.10@release-26.05
- `python313Packages.langgraph-sdk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.langgraph-sdk+in%3Atitle+-%3E+in%3Atitle))
  - 0.4.10@master
  - 0.3.14@release-26.05
- `python314Packages.langgraph-sdk` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.langgraph-sdk+in%3Atitle+-%3E+in%3Atitle))
  - 0.4.10@master
  - 0.3.14@release-26.05

## Affected package maintainers

@sarahec

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580861
