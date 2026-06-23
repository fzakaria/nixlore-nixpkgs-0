From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vLLM: security issues < 0.23.1rc0
Date: Tue, 23 Jun 2026 06:23:41 +0000
Message-ID: <534486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534486
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1958)

## [CVE-2026-41523](https://nvd.nist.gov/vuln/detail/CVE-2026-41523)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**vLLM: Security Check Bypass via assert Statement in Activation Function Loading Allows Arbitrary Code Execution**
vLLM is an inference and serving engine for large language models (LLMs). Prior to 0.22.0, an assert-based security check in vLLM's activation function loading allows any unauthenticated attacker to achieve arbitrary code execution on the server by publishing a malicious HuggingFace model, when vLLM runs in Python optimized mode (python -O or PYTHONOPTIMIZE=1). This vulnerability is fixed in 0.22.0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-q8gq-377p-jq3r](https://github.com/vllm-project/vllm/security/advisories/GHSA-q8gq-377p-jq3r) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/commit/b3c7ffcab82c2439726f8cb213800f6f38c023d3](https://github.com/vllm-project/vllm/commit/b3c7ffcab82c2439726f8cb213800f6f38c023d3) (`x_refsource_MISC`)
- [https://huntr.com/bounties/dcb05b04-e625-41e7-adbc-bbae0cc2d64c](https://huntr.com/bounties/dcb05b04-e625-41e7-adbc-bbae0cc2d64c) (`x_refsource_MISC`)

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

## [CVE-2026-48746](https://nvd.nist.gov/vuln/detail/CVE-2026-48746)

**9.1 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**vLLM: OpenAI auth bypass**
vLLM is an inference and serving engine for large language models (LLMs). From 0.3.0 until 0.22.0, a vulnerability in ASGI web servers and starlette's trust on those web servers enables an authentication bypass of the OpenAI API AuthenticationMiddleware. It allows to use the API without providing the configured VLLM_API_KEY or --api-key. This vulnerability is fixed in 0.22.0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-94f4-hr76-p5j6](https://github.com/vllm-project/vllm/security/advisories/GHSA-94f4-hr76-p5j6) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/pull/43426](https://github.com/vllm-project/vllm/pull/43426) (`x_refsource_MISC`)
- [https://x41-dsec.de/lab/advisories/x41-2026-002-starlette](https://x41-dsec.de/lab/advisories/x41-2026-002-starlette) (`x_refsource_MISC`)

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

## [CVE-2026-53923](https://nvd.nist.gov/vuln/detail/CVE-2026-53923)

**5.3 MEDIUM** | CVSS:4.0/AV:N/AC:L/AT:N/PR:N/UI:P/VC:L/VI:L/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): None (N)
- User Interaction (UI): Passive (P)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): Low (L)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Passive (P)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): Low (L)
- Modified Vulnerable System Impact Availability (MVA): None (N)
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

**vLLM GGUF Kernels: int64_t to int truncation of tensor dimensions causes GPU buffer overflow**
vLLM is an inference and serving engine for large language models (LLMs). From 0.5.5 until 0.23.1rc0, integer truncation of tensor dimensions in vLLM's GGUF dequantize kernels (csrc/quantization/gguf/gguf_kernel.cu) causes partial tensor processing. The output tensor is allocated at full size via torch::empty (uninitialized memory), but the dequantize CUDA kernel processes only a truncated number of elements. The unfilled portion of the output tensor retains whatever was previously in GPU memory. In multi-tenant inference deployments, this residual GPU memory may contain tensor data from other users' inference requests, constituting information disclosure. This vulnerability is fixed in 0.23.1rc0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-5jv2-g5wq-cmr4](https://github.com/vllm-project/vllm/security/advisories/GHSA-5jv2-g5wq-cmr4) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/pull/44971](https://github.com/vllm-project/vllm/pull/44971) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/commit/f219788f91952827132fa4fdf916427cd20d225e](https://github.com/vllm-project/vllm/commit/f219788f91952827132fa4fdf916427cd20d225e) (`x_refsource_MISC`)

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

## [CVE-2026-54233](https://nvd.nist.gov/vuln/detail/CVE-2026-54233)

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

**vLLM: OOM Denial of Service via Audio Decompression Bomb**
vLLM is an inference and serving engine for large language models (LLMs). Prior to 0.23.1rc0, vLLM's /v1/audio/transcriptions endpoint limits compressed upload size but not decoded PCM output. A 25MB OPUS file expands to ~14.9GB of float32 PCM at decode time. This vulnerability is fixed in 0.23.1rc0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-6pr9-rp53-2pmc](https://github.com/vllm-project/vllm/security/advisories/GHSA-6pr9-rp53-2pmc) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/pull/44970](https://github.com/vllm-project/vllm/pull/44970) (`x_refsource_MISC`)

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

## [CVE-2026-54232](https://nvd.nist.gov/vuln/detail/CVE-2026-54232)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**vLLM:  Dependency Confusion Vulnerability in vLLM Dockerfile**
vLLM is an inference and serving engine for large language models (LLMs). Prior to 0.22.1, the vLLM Dockerfile is vulnerable to a dependency confusion attack through the flashinfer-jit-cache package. The package is installed from a custom index (flashinfer.ai/whl/) using --extra-index-url, but the package name was not registered on PyPI, and UV_INDEX_STRATEGY="unsafe-best-match" is set globally. An attacker who registers flashinfer-jit-cache on PyPI with version 0.6.11.post2 can execute arbitrary code as root during the Docker build and backdoor every resulting container image, enabling exfiltration of all user prompts, API credentials, and model data from production vLLM deployments This vulnerability is fixed in 0.22.1.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-jrf6-vqxq-pjv2](https://github.com/vllm-project/vllm/security/advisories/GHSA-jrf6-vqxq-pjv2) (`x_refsource_CONFIRM`)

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

## [CVE-2026-54235](https://nvd.nist.gov/vuln/detail/CVE-2026-54235)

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

**vLLM: temperature=NaN and temperature=Infinity bypass validation and propagate to GPU kernels**
vLLM is an inference and serving engine for large language models (LLMs). Prior to 0.23.1rc0, ll temperature validation gates use comparison operators (<, >), which silently evaluate to False for NaN and for positive Infinity in Python's IEEE 754 float semantics. Both values pass every guard and propagate to GPU sampling kernels, where they produce undefined behavior or CUDA errors that can crash the inference worker. This vulnerability is fixed in 0.23.1rc0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-7h4p-rffg-7823](https://github.com/vllm-project/vllm/security/advisories/GHSA-7h4p-rffg-7823) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/pull/45116](https://github.com/vllm-project/vllm/pull/45116) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/commit/d598d239737cfa37bcfcb98886ec3f3557fc7198](https://github.com/vllm-project/vllm/commit/d598d239737cfa37bcfcb98886ec3f3557fc7198) (`x_refsource_MISC`)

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

## [CVE-2026-47155](https://nvd.nist.gov/vuln/detail/CVE-2026-47155)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**vLLM: Artifact Pin Decay in vLLM allows pinned deployments to load unpinned code, weights, and processors**
vLLM is an inference and serving engine for large language models (LLMs). Prior to 0.22.0, vLLM's revision pinning controls do not consistently apply to all artifacts loaded for a model. A deployment that supplies --revision or --code-revision can still load dynamic code, GGUF files, image processors, retrieval side weights, or same-repository subfolder weights/config from an unpinned/default revision. This is a supply-chain integrity issue for pinned vLLM deployments. Operators can believe they are serving a reviewed model revision while vLLM resolves behavior-affecting nested or sibling artifacts outside that reviewed revision. This vulnerability is fixed in 0.22.0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-3ww4-5jv9-j5gm](https://github.com/vllm-project/vllm/security/advisories/GHSA-3ww4-5jv9-j5gm) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/pull/42616](https://github.com/vllm-project/vllm/pull/42616) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/commit/d26a28ab033697f55a1414b5b0435de7cd6045b6](https://github.com/vllm-project/vllm/commit/d26a28ab033697f55a1414b5b0435de7cd6045b6) (`x_refsource_MISC`)
- [https://huntr.com/bounties/3f1e24c0-87d2-4f6c-a705-820f380879ac](https://huntr.com/bounties/3f1e24c0-87d2-4f6c-a705-820f380879ac) (`x_refsource_MISC`)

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

## [CVE-2026-54236](https://nvd.nist.gov/vuln/detail/CVE-2026-54236)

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

**vLLM: incomplete CVE-2026-22778 fix leaks PIL repr addresses via Anthropic router**
vLLM is an inference and serving engine for large language models (LLMs). Prior to 0.23.1rc0, the fix for CVE-2026-22778, which introduced a sanitize_message helper that strips object-repr memory addresses from error messages before they reach the client, is incomplete: several response paths echo str(exc) directly to clients without calling sanitize_message. The unsanitized sites include the Anthropic API router in vllm/entrypoints/anthropic/api_router.py (the POST /v1/messages and POST /v1/messages/count_tokens handlers), the Server-Sent Events streaming converter in vllm/entrypoints/anthropic/serving.py, and the realtime speech-to-text WebSocket in vllm/entrypoints/speech_to_text/realtime/connection.py. These paths catch the exception inside the route coroutine and construct the JSONResponse themselves, bypassing the sanitizing global FastAPI exception handler, and WebSocket frames do not traverse that handler chain at all. Using the same primitive as the parent issue, an unauthenticated attacker can send malformed image bytes through the Anthropic Messages API image content parts so that PIL.Image.open raises an UnidentifiedImageError whose message contains the BytesIO object repr, leaking the heap memory address verbatim in the error.message field of the response body. This vulnerability is fixed in 0.23.1rc0.

### References

- [https://github.com/vllm-project/vllm/security/advisories/GHSA-hgg8-fqqc-vfmw](https://github.com/vllm-project/vllm/security/advisories/GHSA-hgg8-fqqc-vfmw) (`x_refsource_CONFIRM`)
- [https://github.com/vllm-project/vllm/pull/45119](https://github.com/vllm-project/vllm/pull/45119) (`x_refsource_MISC`)
- [https://github.com/vllm-project/vllm/commit/94923629729381d7f7c9efde72071a2441f7fd82](https://github.com/vllm-project/vllm/commit/94923629729381d7f7c9efde72071a2441f7fd82) (`x_refsource_MISC`)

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

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/534486
