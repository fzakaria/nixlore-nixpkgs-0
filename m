From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vLLM: extract_hidden_states speculative decoding crashes server on any request with penalty parameters
Date: Wed, 13 May 2026 09:07:15 +0000
Message-ID: <519710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519710
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-44223](https://nvd.nist.gov/vuln/detail/CVE-2026-44223)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1547)
- affected package maintainers: cc @happysalada, @LunNova, @CertainLach, @daniel-fahey

## Description

vLLM is an inference and serving engine for large language models (LLMs). From  to before 0.20.0, the extract_hidden_states speculative decoding proposer in vLLM returns a tensor with an incorrect shape after the first decode step, causing a RuntimeError that crashes the EngineCore process. The crash is triggered when any request in the batch uses sampling penalty parameters (repetition_penalty, frequency_penalty, or presence_penalty). A single request with a penalty parameter (e.g., "repetition_penalty": 1.1) is sufficient to crash the server. This vulnerability is fixed in 0.20.0.

## References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-83vm-p52w-f9pw](https://github.com/vllm-project/vllm/security/advisories/GHSA-83vm-p52w-f9pw) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/pull/38610](https://github.com/vllm-project/vllm/pull/38610) (`x_refsource_MISC`)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

Affected packages
- `vllm` (0.11.2@nixos-25.11, 0.16.0@nixos-unstable)
- `pkgsRocm.vllm` (0.11.2@nixos-25.11, 0.16.0@nixos-unstable)
- `python312Packages.vllm` (0.11.2@nixos-25.11)
- `python313Packages.vllm` (0.11.2@nixos-25.11, 0.16.0@nixos-unstable)
- `pkgsRocm.python3Packages.vllm` (0.11.2@nixos-25.11, 0.16.0@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519710
