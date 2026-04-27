From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LangChain: HTMLHeaderTextSplitter.split_text_from_url SSRF Redirect Bypass
Date: Mon, 27 Apr 2026 08:36:34 +0000
Message-ID: <513915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513915
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41481](https://nvd.nist.gov/vuln/detail/CVE-2026-41481)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1262)
- affected package maintainers: cc @sarahec, @fabaff

## Description

LangChain is a framework for building agents and LLM-powered applications. Prior to langchain-text-splitters
 1.1.2, HTMLHeaderTextSplitter.split_text_from_url() validated the initial URL using validate_safe_url() but then performed the fetch with requests.get() with redirects enabled (the default). Because redirect targets were not revalidated, a URL pointing to an attacker-controlled server could redirect to internal, localhost, or cloud metadata endpoints, bypassing SSRF protections. The response body is parsed and returned as Document objects to the calling application code. Whether this constitutes a data exfiltration path depends on the application: if it exposes Document contents (or derivatives) back to the requester who supplied the URL, sensitive data from internal endpoints could be leaked. Applications that store or process Documents internally without returning raw content to the requester are not directly exposed to data exfiltration through this issue. This vulnerability is fixed in 1.1.2.

## References

- [https://github.com/langchain-ai/langchain/security/advisories/GHSA-fv5p-p927-qmxr](https://github.com/langchain-ai/langchain/security/advisories/GHSA-fv5p-p927-qmxr) (`x_refsource_CONFIRM`)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `python312Packages.langchain-text-splitters` (1.1.0@nixos-25.11)
- `python313Packages.langchain-text-splitters` (1.1.0@nixos-25.11, 1.1.1@nixos-unstable)
- `python314Packages.langchain-text-splitters` (1.1.1@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513915
