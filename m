From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LiteLLM: Privilege Escalation to Proxy Admin via Cross-Domain Reuse of the Salt Key
Date: Fri, 23 Oct 2026 11:32:27 +0000
Message-ID: <577786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577786
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3152)

## [CVE-2026-114612](https://tracker.security.nixos.org/suggestions/by-id/60127) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-114612))

**9.9 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**LiteLLM: Privilege Escalation to Proxy Admin via Cross-Domain Reuse of the Salt Key**
LiteLLM is a proxy server (AI Gateway) to call LLM APIs in OpenAI (or native) format. From 1.87.0 until 1.100.4, 1.101.3, 1.102.2, 1.103.1, and 1.104.0-rc.2, the proxy reuses one cryptographic context for at-rest secrets and session tokens, allowing an authenticated internal user to have crafted metadata containing a forged administrator credential encrypted and returned by the API-key flow. Replaying that ciphertext as a bearer token causes the proxy to trust the forged proxy administrator identity, permitting administrative access and arbitrary commands through the MCP stdio endpoint. Versions 1.87.0 through 1.90.x require EXPERIMENTAL_UI_LOGIN to be enabled, while versions after 1.91.0 are exploitable in the default configuration. This issue was fixed in LiteLLM 1.100.4, 1.101.3, 1.102.2, 1.103.1, and 1.104.0-rc.2.

### References

- [https://github.com/BerriAI/litellm/security/advisories/GHSA-7hp6-4w63-5g45](https://github.com/BerriAI/litellm/security/advisories/GHSA-7hp6-4w63-5g45) (`x_refsource_CONFIRM`)
- [https://github.com/BerriAI/litellm/commit/1d5fdc87fed66b49e1df8cf7d708ad93249eb7d0](https://github.com/BerriAI/litellm/commit/1d5fdc87fed66b49e1df8cf7d708ad93249eb7d0) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/commit/9161d7f9d6073603ba61ee4aa5e2c0ef5b37a81b](https://github.com/BerriAI/litellm/commit/9161d7f9d6073603ba61ee4aa5e2c0ef5b37a81b) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/commit/9fa1a641119dd0d4fe43e93622eae5f482ceb63f](https://github.com/BerriAI/litellm/commit/9fa1a641119dd0d4fe43e93622eae5f482ceb63f) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/commit/a80eacacee118fbed54e3d98f239d17a63fac818](https://github.com/BerriAI/litellm/commit/a80eacacee118fbed54e3d98f239d17a63fac818) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/commit/f7cd90f09e9716652b38daec9f0640cdf49d582b](https://github.com/BerriAI/litellm/commit/f7cd90f09e9716652b38daec9f0640cdf49d582b) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/releases/tag/v1.100.4](https://github.com/BerriAI/litellm/releases/tag/v1.100.4) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/releases/tag/v1.101.3](https://github.com/BerriAI/litellm/releases/tag/v1.101.3) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/releases/tag/v1.102.2](https://github.com/BerriAI/litellm/releases/tag/v1.102.2) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/releases/tag/v1.103.1](https://github.com/BerriAI/litellm/releases/tag/v1.103.1) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/releases/tag/v1.104.0-rc.2](https://github.com/BerriAI/litellm/releases/tag/v1.104.0-rc.2) (`x_refsource_MISC`)

## Affected packages

- `litellm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+litellm+in%3Atitle+-%3E+in%3Atitle))
  - 1.102.1@master
  - 1.86.0@release-26.05
- `python313Packages.litellm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.litellm+in%3Atitle+-%3E+in%3Atitle))
  - 1.102.1@master
  - 1.86.0@release-26.05
- `python314Packages.litellm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.litellm+in%3Atitle+-%3E+in%3Atitle))
  - 1.102.1@master
  - 1.86.0@release-26.05

## Affected package maintainers

@happysalada

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/577786
