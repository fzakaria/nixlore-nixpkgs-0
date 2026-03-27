From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vLLM's hardcoded trust_remote_code=True in NemotronVL and KimiK25 bypasses user security opt-out
Date: Fri, 27 Mar 2026 11:37:20 +0000
Message-ID: <504049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504049
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-27893](https://nvd.nist.gov/vuln/detail/CVE-2026-27893)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0798)
- affected package maintainers: cc @CertainLach, @happysalada, @daniel-fahey

## Description

vLLM is an inference and serving engine for large language models (LLMs). Starting in version 0.10.1 and prior to version 0.18.0, two model implementation files hardcode `trust_remote_code=True` when loading sub-components, bypassing the user's explicit `--trust-remote-code=False` security opt-out. This enables remote code execution via malicious model repositories even when the user has explicitly disabled remote code trust. Version 0.18.0 patches the issue.

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)

Affected packages
- `vllm` (0.11.2@nixos-25.11, 0.16.0@nixos-unstable)
- `pkgsRocm.vllm` (0.11.2@nixos-25.11, 0.16.0@nixos-unstable)
- `python312Packages.vllm` (0.11.2@nixos-25.11)
- `python313Packages.vllm` (0.11.2@nixos-25.11, 0.16.0@nixos-unstable)
- `pkgsRocm.python3Packages.vllm` (0.11.2@nixos-25.11, 0.16.0@nixos-unstable)

## Additional comment
```
Upstream advisory: https://github.com/vllm-project/vllm/security/advisories/GHSA-7972-pg2x-xr59
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/504049
