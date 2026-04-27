From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: angchain-openai: Image token counting SSRF protection can be bypassed via DNS rebinding
Date: Mon, 27 Apr 2026 08:37:19 +0000
Message-ID: <513926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513926
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-41488](https://nvd.nist.gov/vuln/detail/CVE-2026-41488)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1272)
- affected package maintainers: cc @sarahec, @natsukium

## Description

LangChain is a framework for building agents and LLM-powered applications. Prior to 1.1.14, langchain-openai's _url_to_size() helper (used by get_num_tokens_from_messages for image token counting) validated URLs for SSRF protection and then fetched them in a separate network operation with independent DNS resolution. This left a TOCTOU / DNS rebinding window: an attacker-controlled hostname could resolve to a public IP during validation and then to a private/localhost IP during the actual fetch.

## References

- [https://github.com/langchain-ai/langchain/security/advisories/GHSA-r7w7-9xr2-qq2r](https://github.com/langchain-ai/langchain/security/advisories/GHSA-r7w7-9xr2-qq2r) (`x_refsource_CONFIRM`)

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:L/I:N/A:N
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)

Affected packages
- `python312Packages.langchain-openai` (1.1.6@nixos-25.11)
- `python313Packages.langchain-openai` (1.1.6@nixos-25.11, 1.1.12@nixos-unstable)
- `python314Packages.langchain-openai` (1.1.12@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513926
