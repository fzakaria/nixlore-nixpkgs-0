From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vLLM: Remote DoS via Special-Token Placeholders
Date: Wed, 13 May 2026 09:07:42 +0000
Message-ID: <519719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519719
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-44222](https://nvd.nist.gov/vuln/detail/CVE-2026-44222)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1556)
- affected package maintainers: cc @happysalada, @LunNova, @CertainLach, @daniel-fahey

## Description

vLLM is an inference and serving engine for large language models (LLMs). From 0.6.1 to before 0.20.0, there is a a Token Injection vulnerability in vLLM’s multimodal processing. Unauthenticated, text-only prompts that spell special tokens are interpreted as control. Image and video placeholder sequences supplied without matching data cause vLLM to index into empty grids during input-position computation, raising an unhandled IndexError and terminating the worker or degrading availability. Multimodal paths that rely on image_grid_thw/video_grid_thw are affected. This vulnerability is fixed in 0.20.0.

## References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-hpv8-x276-m59f](https://github.com/vllm-project/vllm/security/advisories/GHSA-hpv8-x276-m59f) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/issues/32656](https://github.com/vllm-project/vllm/issues/32656) (`x_refsource_MISC`)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/519719
