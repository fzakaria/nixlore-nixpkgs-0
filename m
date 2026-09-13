From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vllm: security issues < 0.28.0
Date: Sun, 13 Sep 2026 10:20:59 +0000
Message-ID: <562846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562846
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2565)

## [CVE-2026-73555](https://nvd.nist.gov/vuln/detail/CVE-2026-73555)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**vLLM: Unauthenticated Internal Path and Username Disclosure via Validation Error Messages**
vLLM is an inference and serving engine for large language models. Prior to 0.26.0, the validation_exception_handler in vllm/entrypoints/openai/server_utils.py converts FastAPI RequestValidationError objects with str(exc), and sanitize_message in vllm/entrypoints/utils.py does not remove traceback-style file paths, allowing unauthenticated malformed JSON requests to /v1/chat/completions, /v1/completions, /tokenize, and /detokenize to disclose the OS username, home and virtual-environment paths, Python version, internal package structure, line numbers, and endpoint handler names. This issue is fixed in version 0.26.0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-hwrm-c4cx-rf4j](https://github.com/vllm-project/vllm/security/advisories/GHSA-hwrm-c4cx-rf4j) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/pull/46415](https://github.com/vllm-project/vllm/pull/46415) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/commit/e87521626febe2763f997691d1599de4175f4324](https://github.com/vllm-project/vllm/commit/e87521626febe2763f997691d1599de4175f4324) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/releases/tag/v0.26.0](https://github.com/vllm-project/vllm/releases/tag/v0.26.0) (`x_refsource_MISC`)

### Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `python313Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
Affected package maintainers: cc @happysalada, @daniel-fahey, @LunNova, @CertainLach

## [CVE-2026-73560](https://nvd.nist.gov/vuln/detail/CVE-2026-73560)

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

**vLLM: SSRF + arbitrary local file read in MiMoV2OmniMultiModalProcessor `_fetch_image` and audio loader bypass MediaConnector protections**
vLLM is an inference and serving engine for large language models. Prior to 0.26.0, the MiMoV2OmniMultiModalProcessor in vllm/transformers_utils/processors/mimo_v2_omni.py passes attacker-controlled image and audio strings through _fetch_image, requests.get, and Image.open instead of MediaConnector, bypassing allowed_media_domains and allowed_local_media_path protections and allowing server-side requests and reads of arbitrary files accessible to the vLLM process. This issue is fixed in version 0.26.0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-4hhp-h66f-j5j7](https://github.com/vllm-project/vllm/security/advisories/GHSA-4hhp-h66f-j5j7) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/pull/43117](https://github.com/vllm-project/vllm/pull/43117) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/commit/54503ecec0f3ac31e5ecfc5f28652e4cc42307b5](https://github.com/vllm-project/vllm/commit/54503ecec0f3ac31e5ecfc5f28652e4cc42307b5) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/releases/tag/v0.26.0](https://github.com/vllm-project/vllm/releases/tag/v0.26.0) (`x_refsource_MISC`)

### Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `python313Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
Affected package maintainers: cc @CertainLach, @happysalada, @LunNova, @daniel-fahey

## [CVE-2026-73558](https://nvd.nist.gov/vuln/detail/CVE-2026-73558)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**vLLM: Cross-User Data Leak Vulnerability**
vLLM is an inference and serving engine for large language models. Prior to 0.27.0, an integer overflow in blockIdx.x * 2 * d in activation_kernels.cu can cause act_and_mul_kernel to consume another batched user's input, allowing a request processed in the same inference batch to receive a partial or complete copy of another user's inference result. This issue is fixed in version 0.27.0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-7m6h-x95x-82q5](https://github.com/vllm-project/vllm/security/advisories/GHSA-7m6h-x95x-82q5) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/vllm-project/vllm/issues/42860](https://github.com/vllm-project/vllm/issues/42860) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/pull/49660](https://github.com/vllm-project/vllm/pull/49660) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/commit/451227cb3ff07989698fed982c2d3e4300257924](https://github.com/vllm-project/vllm/commit/451227cb3ff07989698fed982c2d3e4300257924) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/releases/tag/v0.27.0](https://github.com/vllm-project/vllm/releases/tag/v0.27.0) (`x_refsource_MISC`)

### Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `python313Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
Affected package maintainers: cc @happysalada, @daniel-fahey, @LunNova, @CertainLach

## [CVE-2026-73559](https://nvd.nist.gov/vuln/detail/CVE-2026-73559)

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

**vLLM: Completion prompt lists fan out into unbounded engine requests**
vLLM is an inference and serving engine for large language models. From 0.19.0 until 0.26.0, the /v1/completions CompletionRequest.prompt field in vllm/entrypoints/openai/completion/protocol.py accepts an unbounded list[str] or list[list[int]], prompt_to_seq() in vllm/renderers/inputs/preprocess.py and OnlineRenderer.preprocess_completion() in vllm/renderers/online_renderer.py expand every element, and vllm/entrypoints/openai/completion/serving.py creates one engine generator and response slot per prompt, allowing an authenticated API client to exhaust CPU, memory, async scheduling capacity, engine request slots, and response buffering with one request. This issue is fixed in version 0.26.0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-87x5-vmc3-756j](https://github.com/vllm-project/vllm/security/advisories/GHSA-87x5-vmc3-756j) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/pull/47845](https://github.com/vllm-project/vllm/pull/47845) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/commit/675f4295cdfe0d870471c2b51bfeca3a68a9569e](https://github.com/vllm-project/vllm/commit/675f4295cdfe0d870471c2b51bfeca3a68a9569e) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/releases/tag/v0.26.0](https://github.com/vllm-project/vllm/releases/tag/v0.26.0) (`x_refsource_MISC`)

### Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `python313Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
Affected package maintainers: cc @happysalada, @daniel-fahey, @LunNova, @CertainLach

## [CVE-2026-73556](https://nvd.nist.gov/vuln/detail/CVE-2026-73556)

**5.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**vLLM: ReDoS via structured_outputs.regex in the lm-format-enforcer backend (no compile timeout) — missed sibling of CVE-2026-55574**
vLLM is an inference and serving engine for large language models. Prior to 0.26.0, the structured_outputs.regex parameter in vllm/v1/structured_output/backend_lm_format_enforcer.py is passed to lmformatenforcer.RegexParser without compile_regex_with_timeout or validation in validate_structured_output_request_lm_format_enforcer, allowing an unauthenticated /v1/completions request against the lm-format-enforcer backend to consume a CPU core and stall the structured-output engine path with a catastrophic regular expression. This issue is fixed in version 0.26.0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-48jh-3gj7-fg8v](https://github.com/vllm-project/vllm/security/advisories/GHSA-48jh-3gj7-fg8v) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/pull/47595](https://github.com/vllm-project/vllm/pull/47595) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/commit/c9a788eedc412acceaa5112e0d44624b49841577](https://github.com/vllm-project/vllm/commit/c9a788eedc412acceaa5112e0d44624b49841577) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/releases/tag/v0.26.0](https://github.com/vllm-project/vllm/releases/tag/v0.26.0) (`x_refsource_MISC`)

### Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `python313Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
Affected package maintainers: cc @happysalada, @daniel-fahey, @LunNova, @CertainLach

## [CVE-2026-73557](https://nvd.nist.gov/vuln/detail/CVE-2026-73557)

**6.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:P/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**vLLM: Incomplete CVE-2025-62164 remediation can be bypassed by concurrent prompt parts**
vLLM is an inference and serving engine for large language models. From 0.20.2rc0 until 0.26.0, safe_load_prompt_embeds in vllm/renderers/embed_utils.py uses torch.sparse.check_sparse_tensor_invariants, whose process-global save, enable, and restore state can be raced by concurrent prompt_embeds parts submitted to POST /v1/chat/completions through AsyncMultiModalItemTracker.resolve_items, asyncio.gather, and the default executor, allowing an invalid sparse tensor to reach tensor.to_dense despite the CVE-2025-62164 guard when enable_prompt_embeds is enabled. This issue is fixed in version 0.26.0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-pr7f-p5mw-fc87](https://github.com/vllm-project/vllm/security/advisories/GHSA-pr7f-p5mw-fc87) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/pull/48583](https://github.com/vllm-project/vllm/pull/48583) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/commit/793cf79c89d4049124e756915468ac30318f2e50](https://github.com/vllm-project/vllm/commit/793cf79c89d4049124e756915468ac30318f2e50) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/releases/tag/v0.26.0](https://github.com/vllm-project/vllm/releases/tag/v0.26.0) (`x_refsource_MISC`)

### Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `python313Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
Affected package maintainers: cc @happysalada, @daniel-fahey, @LunNova, @CertainLach

## [CVE-2026-71486](https://nvd.nist.gov/vuln/detail/CVE-2026-71486)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**vLLM: Derender endpoints decode caller-supplied GenerateResponse token IDs without output bounds**
vLLM is an inference and serving engine for large language models. Prior to 0.26.0, the /v1/completions/derender and /v1/chat/completions/derender endpoints accept caller-supplied GenerateResponse objects whose generate_responses, choices, token_ids, prompt_logprobs, logprobs.content, top_logprobs, and routed_experts structures are processed by OnlineDerenderer and tokenizer.decode before max_model_len, max_tokens, max_num_seqs, or response-size limits are enforced, allowing an authenticated API client to consume excessive CPU and memory and produce oversized responses. This issue is fixed in version 0.26.0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-8737-qx52-hjff](https://github.com/vllm-project/vllm/security/advisories/GHSA-8737-qx52-hjff) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/pull/47260](https://github.com/vllm-project/vllm/pull/47260) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/commit/8e61b646e2d157f9b93451fa048f9c8530c8a67b](https://github.com/vllm-project/vllm/commit/8e61b646e2d157f9b93451fa048f9c8530c8a67b) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/releases/tag/v0.26.0](https://github.com/vllm-project/vllm/releases/tag/v0.26.0) (`x_refsource_MISC`)

### Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `python313Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
Affected package maintainers: cc @CertainLach, @happysalada, @LunNova, @daniel-fahey

## [CVE-2026-78684](https://nvd.nist.gov/vuln/detail/CVE-2026-78684)

**6.9 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:L/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): Low (L)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): Low (L)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**vLLM before 0.27.0 Denial of Service via DeepStream Backend**
vLLM before 0.27.0 fails to properly classify DeepStream as a GPU backend and omits pixel-limit enforcement in its decode path. Unauthenticated attackers can activate DeepStream at request time to initialize the process-wide GPU decode pool and submit video that bypasses resource controls, causing partial denial of service for concurrent requests.

### References

- [GitHub Security Advisory (GHSA-cqm8-jxg6-fqfq)](https://github.com/vllm-project/vllm/security/advisories/GHSA-cqm8-jxg6-fqfq) (`vendor-advisory`)
- [Patch Commit](https://github.com/vllm-project/vllm/commit/e23b19309b8705b21c3b3ff4129c9974ba15a419) (`patch`)
- [VulnCheck Advisory: vLLM before 0.27.0 Denial of Service via DeepStream Backend](https://www.vulncheck.com/advisories/vllm-before-denial-of-service-via-deepstream-backend) (`third-party-advisory`)

### Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `python313Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
Affected package maintainers: cc @CertainLach, @daniel-fahey, @LunNova, @happysalada

## [CVE-2026-90553](https://nvd.nist.gov/vuln/detail/CVE-2026-90553)

**8.5 HIGH** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:P/VC:H/VI:H/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**vLLM before 0.28.0 Remote Code Execution via LlavaOnevision2 processor**
vLLM before 0.28.0 contains a remote code execution vulnerability in the LlavaOnevision2 processor loader that ignores the trust_remote_code parameter when loading remote processor classes. Attackers can craft a malicious model with arbitrary code in processing_llava_onevision2.py that executes with vLLM process authority even when trust_remote_code is set to False.

### References

- [GitHub Security Advisory (GHSA-3c86-2m5g-59q7)](https://github.com/vllm-project/vllm/security/advisories/GHSA-3c86-2m5g-59q7) (`vendor-advisory`)
- [VulnCheck Advisory: vLLM before 0.28.0 Remote Code Execution via LlavaOnevision2 processor](https://www.vulncheck.com/advisories/vllm-before-0.28.0-remote-code-execution-via-llavaonevision2-processor) (`third-party-advisory`)

### Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `python313Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
Affected package maintainers: cc @CertainLach, @LunNova, @happysalada, @daniel-fahey

## [CVE-2026-90554](https://nvd.nist.gov/vuln/detail/CVE-2026-90554)

**6.9 MEDIUM** | CVSS:4.0/AV:L/AC:L/AT:N/PR:N/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**vLLM before 0.28.0 Denial of Service via audio extraction**
vLLM versions >=0.10.2 and <0.28.0 do not apply any audio decode-size or duration limit when extracting audio from video input for NanoNemotronVL models. In nano_nemotron_vl.py, _extract_audio_from_videos calls load_audio_pyav(BytesIO(video_bytes)) without the max_duration_s or max_decode_bytes parameters, so neither VLLM_MAX_AUDIO_DECODE_DURATION_S nor VLLM_MAX_AUDIO_DECODE_BYTES is enforced (unlike the direct audio upload path in AudioMediaIO). When a NanoNemotronVL model is served with use_audio_in_video=True, an attacker who supplies a small, highly compressed video as multimodal input can force the server to allocate gigabytes of memory during audio decoding, resulting in a denial of service. Fixed in vLLM 0.28.0.

### References

- [GitHub Security Advisory (GHSA-936p-m5pv-vvjf)](https://github.com/vllm-project/vllm/security/advisories/GHSA-936p-m5pv-vvjf) (`vendor-advisory`)
- [VulnCheck Advisory: vLLM before 0.28.0 Denial of Service via audio extraction](https://www.vulncheck.com/advisories/vllm-before-0.28.0-denial-of-service-via-audio-extraction) (`third-party-advisory`)

### Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `python313Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
Affected package maintainers: cc @CertainLach, @LunNova, @happysalada, @daniel-fahey

## [CVE-2026-90555](https://nvd.nist.gov/vuln/detail/CVE-2026-90555)

**7.1 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:N/VI:N/VA:H/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): None (N)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): High (H)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): None (N)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
- Modified Vulnerable System Impact Availability (MVA): High (H)
- Modified Subsequent System Impact Confidentiality (MSC): Negligible (N)
- Modified Subsequent System Impact Integrity (MSI): Negligible (N)
- Modified Subsequent System Impact Availability (MSA): Negligible (N)
- Safety (S): Not Defined (X)
- Automatable (AU): Not Defined (X)
- Recovery (R): Not Defined (X)
- Value Density (V): Not Defined (X)
- Vulnerability Response Effort (RE): Not Defined (X)
- Provider Urgency (U): Not Defined (X)
- Confidentiality Req. (CR): Not Defined (X)
- Integrity Req. (IR): Not Defined (X)
- Availability Req. (AR): Not Defined (X)
- Exploit Maturity (E): Not Defined (X)

**vLLM before 0.28.0 Denial of Service via Audio Header**
vLLM versions before 0.28.0 fail to validate audio sample rate headers in the transcription endpoint, allowing authenticated clients to bypass duration checks. Attackers can submit forged FLAC headers with inflated sample rates to trigger excessive memory allocation and crash the API server process affecting all tenants.

### References

- [GitHub Security Advisory (GHSA-99f2-hwrc-gvq8)](https://github.com/vllm-project/vllm/security/advisories/GHSA-99f2-hwrc-gvq8) (`vendor-advisory`)
- [VulnCheck Advisory: vLLM before 0.28.0 Denial of Service via Audio Header](https://www.vulncheck.com/advisories/vllm-before-0.28.0-denial-of-service-via-audio-header) (`third-party-advisory`)

### Affected packages

- `vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `python313Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
- `pkgsRocm.python3Packages.vllm` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+pkgsRocm.python3Packages.vllm+in%3Atitle+-%3E+in%3Atitle))
  - 0.16.0@nixos-26.05
  - 0.16.0@nixos-unstable
Affected package maintainers: cc @CertainLach, @LunNova, @happysalada, @daniel-fahey

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/562846
