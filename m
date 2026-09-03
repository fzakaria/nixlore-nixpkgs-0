From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: LiteLLM: Authenticated SSRF and provider-credential exfiltration via unvalidated request-body routing parameters
Date: Thu, 03 Sep 2026 11:48:04 +0000
Message-ID: <559509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559509
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2490)

## [CVE-2026-84377](https://nvd.nist.gov/vuln/detail/CVE-2026-84377)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**LiteLLM: Authenticated SSRF and provider-credential exfiltration via unvalidated request-body routing parameters**
LiteLLM is a proxy server (AI Gateway) to call LLM APIs in OpenAI (or native) format. Prior to versions 1.88.6 and 1.96.2, any authenticated LiteLLM proxy user could redirect an outbound provider call to a destination the user controls and cause the proxy to send its configured provider credentials to that destination. Request validation in litellm/proxy/auth/auth_utils.py, litellm/proxy/common_request_processing.py, litellm/proxy/health_endpoints/_health_endpoints.py, litellm/proxy/image_endpoints/endpoints.py, and litellm/proxy/litellm_pre_call_utils.py used incomplete checks that did not cover every sensitive parameter or inspect equivalent values across nested request fields, path values, and bracket-notation form data. Routing and credential parameters including api_base, base_url, model_list, fallbacks, and litellm_credential_name could therefore be applied without clearing the operator's stored key, exposing upstream provider credentials and other configured secrets and permitting server-side requests to internal services reachable by the proxy. This issue is fixed in versions 1.88.6 and 1.96.2.

### References

- [https://github.com/BerriAI/litellm/security/advisories/GHSA-3cv6-jpf6-8222](https://github.com/BerriAI/litellm/security/advisories/GHSA-3cv6-jpf6-8222) (`x_refsource_CONFIRM`)
- [https://github.com/BerriAI/litellm/pull/36011](https://github.com/BerriAI/litellm/pull/36011) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/pull/36314](https://github.com/BerriAI/litellm/pull/36314) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/pull/36494](https://github.com/BerriAI/litellm/pull/36494) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/commit/473f72e63a9777d793fbbf57194d8ec4fb97bc1b](https://github.com/BerriAI/litellm/commit/473f72e63a9777d793fbbf57194d8ec4fb97bc1b) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/commit/820f247a6abba55cd87d130bef7bba7be3b29d37](https://github.com/BerriAI/litellm/commit/820f247a6abba55cd87d130bef7bba7be3b29d37) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/commit/c898d341c02299cf2506d0d8e84cc67953043593](https://github.com/BerriAI/litellm/commit/c898d341c02299cf2506d0d8e84cc67953043593) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/releases/tag/v1.88.6](https://github.com/BerriAI/litellm/releases/tag/v1.88.6) (`x_refsource_MISC`)
- [https://github.com/BerriAI/litellm/releases/tag/v1.96.2](https://github.com/BerriAI/litellm/releases/tag/v1.96.2) (`x_refsource_MISC`)

### Affected packages

- `litellm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+litellm+in%3Atitle+-%3E+in%3Atitle))
  - 1.83.14@nixos-26.05
  - 1.89.0@nixos-unstable
- `python313Packages.litellm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.litellm+in%3Atitle+-%3E+in%3Atitle))
  - 1.83.14@nixos-26.05
  - 1.89.0@nixos-unstable
- `python314Packages.litellm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.litellm+in%3Atitle+-%3E+in%3Atitle))
  - 1.83.14@nixos-26.05
  - 1.89.0@nixos-unstable
Affected package maintainers: cc @happysalada

### Additional comment
```
Needs a backport on stable
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559509
