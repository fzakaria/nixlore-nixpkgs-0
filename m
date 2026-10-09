From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pydantic-ai-slim: security issues < 1.107.7
Date: Fri, 09 Oct 2026 13:40:38 +0000
Message-ID: <572129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572129
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2936)

## [CVE-2026-107287](https://tracker.security.nixos.org/suggestions/by-id/49958) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107287))

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Pydantic AI: Excessive resource use when local web fetching converts nested HTML**
Pydantic AI is a Python agent framework for building applications and workflows with Generative AI. From 1.77.0 until 1.107.7 and 2.52.0, the local web_fetch_tool and the WebFetch local fallback can consume excessive CPU and memory during HTML-to-Markdown conversion of attacker-controlled HTML containing deeply nested block elements. Conversion repeatedly reprocesses accumulated text and can greatly expand intermediate output before the returned-content limit is applied, allowing a model-directed fetch to delay other work in the process. Provider-native web fetching is not affected. This issue is fixed in versions 1.107.7 and 2.52.0.

### References

- [https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-v36g-jcw9-x7cw](https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-v36g-jcw9-x7cw) (`x_refsource_CONFIRM`)
- [https://github.com/pydantic/pydantic-ai/pull/8984](https://github.com/pydantic/pydantic-ai/pull/8984) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/8985](https://github.com/pydantic/pydantic-ai/pull/8985) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/2b247add4950bef61d352e7ca8aefbd20539180c](https://github.com/pydantic/pydantic-ai/commit/2b247add4950bef61d352e7ca8aefbd20539180c) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/2fd38792693da00a3ca5412aeffb436787af3545](https://github.com/pydantic/pydantic-ai/commit/2fd38792693da00a3ca5412aeffb436787af3545) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.7](https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.7) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v2.52.0](https://github.com/pydantic/pydantic-ai/releases/tag/v2.52.0) (`x_refsource_MISC`)

## [CVE-2026-107295](https://tracker.security.nixos.org/suggestions/by-id/50014) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107295))

**7.6 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:L/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**`pydantic-ai-slim` web UI `/api/chat` accepts browser-simple cross-origin requests that can trigger agent tool execution**
Pydantic AI is a Python agent framework for building applications and workflows with Generative AI. From 1.34.0 until 1.107.4 and 2.28.0, the Agent.to_web() and clai web development chat endpoint has missing request content-type validation. A website visited by a developer can submit a browser-compatible request to a loopback-hosted chat server, causing the served agent to run and execute tools with the privileges and credentials of the local process; client-relayed approval decisions also leave requires_approval=True tools exposed. Binding to localhost does not prevent a browser page from reaching the loopback address. This issue is fixed in versions 1.107.4 and 2.28.0.

### References

- [https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-h4xc-3qfq-jf93](https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-h4xc-3qfq-jf93) (`x_refsource_CONFIRM`)
- [https://github.com/pydantic/pydantic-ai/pull/7382](https://github.com/pydantic/pydantic-ai/pull/7382) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/7383](https://github.com/pydantic/pydantic-ai/pull/7383) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/d2690201a1834005d382dbf5c47e0ed94ef8bf46](https://github.com/pydantic/pydantic-ai/commit/d2690201a1834005d382dbf5c47e0ed94ef8bf46) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/dd2abbdfa029c9ad138e7cc0edd2eaeaf9ed69c0](https://github.com/pydantic/pydantic-ai/commit/dd2abbdfa029c9ad138e7cc0edd2eaeaf9ed69c0) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.4](https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.4) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v2.28.0](https://github.com/pydantic/pydantic-ai/releases/tag/v2.28.0) (`x_refsource_MISC`)

## [CVE-2026-107293](https://tracker.security.nixos.org/suggestions/by-id/50046) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107293))

**2.3 LOW** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Pydantic AI OpenTelemetry instrumentation: retry prompt content is not redacted when `include_content=False`**
Pydantic AI is a Python agent framework for building applications and workflows with Generative AI. From 0.3.4 until 1.107.4 and 2.27.1, OpenTelemetry instrumentation configured with InstrumentationSettings(include_content=False) can export retry prompts outside tool calls in gen_ai.input.messages and pydantic_ai.all_messages. Agents using NativeOutput, PromptedOutput, or output validators on text output can therefore disclose validation feedback, including invalid model values quoted by that feedback, to readers of the telemetry backend. Tool-call retries and deployments that do not use include_content=False are not affected by this specific path. This issue is fixed in versions 1.107.4 and 2.27.1.

### References

- [https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-3gh4-cghq-f8v4](https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-3gh4-cghq-f8v4) (`x_refsource_CONFIRM`)
- [https://github.com/pydantic/pydantic-ai/pull/7357](https://github.com/pydantic/pydantic-ai/pull/7357) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/fe9dbed7b7ccf7e7128b5786886e4441f6f5594f](https://github.com/pydantic/pydantic-ai/commit/fe9dbed7b7ccf7e7128b5786886e4441f6f5594f) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v2.27.1](https://github.com/pydantic/pydantic-ai/releases/tag/v2.27.1) (`x_refsource_MISC`)

## [CVE-2026-107289](https://tracker.security.nixos.org/suggestions/by-id/50188) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107289))

**6.8 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:C/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Pydantic AI: SSRF cloud-metadata blocklist bypass via IPv6 zone identifier (incomplete fix for CVE-2026-46678 and CVE-2026-48782)**
Pydantic AI is a Python agent framework for building applications and workflows with Generative AI. From 1.56.0 until 1.107.6 and 2.44.0, applications that opt attacker-influenced URLs into local network access through FileUrl with force_download='allow-local' or web_fetch_tool with allow_local_urls=True can bypass the cloud-metadata blocklist by appending an IPv6 zone identifier to an IPv6 metadata address. IPv6Address equality and hashing include the zone identifier, so the blocklist comparison fails even though the network stack ignores the zone on a non-link-local destination and reaches the metadata service, potentially exposing cloud IAM credentials. The opt-in settings are disabled by default, and the issue requires an IPv6-enabled environment. This issue is fixed in versions 1.107.6 and 2.44.0.

### References

- [https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-vmxc-h2x2-jmf3](https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-vmxc-h2x2-jmf3) (`x_refsource_CONFIRM`)
- [https://github.com/pydantic/pydantic-ai/pull/8401](https://github.com/pydantic/pydantic-ai/pull/8401) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/8402](https://github.com/pydantic/pydantic-ai/pull/8402) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/02157e1b87bd45d3f2e111ce07afdf89f9fb0e5b](https://github.com/pydantic/pydantic-ai/commit/02157e1b87bd45d3f2e111ce07afdf89f9fb0e5b) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/4da70591460f51a8c4f128eaeef70a33340dbd55](https://github.com/pydantic/pydantic-ai/commit/4da70591460f51a8c4f128eaeef70a33340dbd55) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.6](https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.6) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v2.44.0](https://github.com/pydantic/pydantic-ai/releases/tag/v2.44.0) (`x_refsource_MISC`)

## [CVE-2026-107288](https://tracker.security.nixos.org/suggestions/by-id/50397) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107288))

**3.7 LOW** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Pydantic AI: web_fetch_tool blocked_domains bypass via a hostname the resolver normalizes differently**
Pydantic AI is a Python agent framework for building applications and workflows with Generative AI. From 1.77.0 until 1.107.6 and 2.44.0, the local web_fetch_tool and the WebFetch local fallback compare blocked_domains entries with a URL hostname before both values are normalized to the form used by getaddrinfo. An attacker-influenced model can use an equivalent IDNA spelling, non-ASCII label separator, case variation, or trailing root label that resolves to a blocked host but does not match the configured string, causing the application to fetch that host with its own privileges. allowed_domains fails closed for unmatched spellings, and private-IP and cloud-metadata protections remain effective. This issue is fixed in versions 1.107.6 and 2.44.0.

### References

- [https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-22h6-qm39-v87j](https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-22h6-qm39-v87j) (`x_refsource_CONFIRM`)
- [https://github.com/pydantic/pydantic-ai/pull/8407](https://github.com/pydantic/pydantic-ai/pull/8407) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/8409](https://github.com/pydantic/pydantic-ai/pull/8409) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/8421](https://github.com/pydantic/pydantic-ai/pull/8421) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/490335f8e2322e143a79337ddca9410e0176c812](https://github.com/pydantic/pydantic-ai/commit/490335f8e2322e143a79337ddca9410e0176c812) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/a9dab92099d0ef9d5d4aa34ccac8a6f1b0e51284](https://github.com/pydantic/pydantic-ai/commit/a9dab92099d0ef9d5d4aa34ccac8a6f1b0e51284) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/c1f212a084cbfa0012f2044cdb4731d214b3b983](https://github.com/pydantic/pydantic-ai/commit/c1f212a084cbfa0012f2044cdb4731d214b3b983) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.6](https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.6) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v2.44.0](https://github.com/pydantic/pydantic-ai/releases/tag/v2.44.0) (`x_refsource_MISC`)

### Additional comment
```
Needs something for stable
```
## [CVE-2026-107291](https://tracker.security.nixos.org/suggestions/by-id/50134) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107291))

**2.3 LOW** | CVSS:4.0/AV:N/AC:L/AT:P/PR:L/UI:N/VC:L/VI:N/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): Present (P)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): Low (L)
- Vulnerable System Impact Integrity (VI): None (N)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): Present (P)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): Low (L)
- Modified Vulnerable System Impact Integrity (MVI): None (N)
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

**Pydantic AI OpenTelemetry instrumentation: exception events on tool and agent run spans include content when `include_content=False`**
Pydantic AI is a Python agent framework for building applications and workflows with Generative AI. From 0.3.4 until 1.107.6 and 2.44.0, OpenTelemetry instrumentation configured with InstrumentationSettings(include_content=False) can still export sensitive agent content through exception.message and exception.stacktrace events, error status descriptions, and model_request_parameters containing instructions or the prompted_output_template. The exposed data is available to readers of the configured telemetry backend and can include tool feedback, provider error bodies, runtime instructions, and structured-output templates even though message attributes are redacted. This issue does not grant new access to agent data, and deployments that do not use include_content=False are not affected by the setting bypass. This issue is fixed in versions 1.107.6 and 2.44.0.

### References

- [https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-4x9p-g9wm-8q7f](https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-4x9p-g9wm-8q7f) (`x_refsource_CONFIRM`)
- [https://github.com/pydantic/pydantic-ai/pull/8403](https://github.com/pydantic/pydantic-ai/pull/8403) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/8404](https://github.com/pydantic/pydantic-ai/pull/8404) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/8408](https://github.com/pydantic/pydantic-ai/pull/8408) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/8428](https://github.com/pydantic/pydantic-ai/pull/8428) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/8429](https://github.com/pydantic/pydantic-ai/pull/8429) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/4e013c51a50659aba2adf7853bfb22bb77f6a518](https://github.com/pydantic/pydantic-ai/commit/4e013c51a50659aba2adf7853bfb22bb77f6a518) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/6b14c74cb281f899a2ae4fae5327111e33f60771](https://github.com/pydantic/pydantic-ai/commit/6b14c74cb281f899a2ae4fae5327111e33f60771) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/7ee27e38ab2e525ca60ff1a25d16413ff989fd79](https://github.com/pydantic/pydantic-ai/commit/7ee27e38ab2e525ca60ff1a25d16413ff989fd79) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/963dec5f70d6f558997fc259356c0090cc5ea487](https://github.com/pydantic/pydantic-ai/commit/963dec5f70d6f558997fc259356c0090cc5ea487) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/de4e61515327bd80a19cd8552001c30933e6acc3](https://github.com/pydantic/pydantic-ai/commit/de4e61515327bd80a19cd8552001c30933e6acc3) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.6](https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.6) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v2.44.0](https://github.com/pydantic/pydantic-ai/releases/tag/v2.44.0) (`x_refsource_MISC`)

## [CVE-2026-107294](https://tracker.security.nixos.org/suggestions/by-id/50028) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107294))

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

**Pydantic AI: Unbounded memory use when downloading remote content via web_fetch or FileUrl**
Pydantic AI is a Python agent framework for building applications and workflows with Generative AI. From 1.77.0 until 1.107.2 and 2.24.0, web_fetch_tool, the WebFetch local fallback, and remote FileUrl media downloads buffer the complete HTTP response body before enforcing content-size controls. An attacker-influenced URL can stream an arbitrarily large response that exhausts process memory and crashes the worker; affected media types include ImageUrl, DocumentUrl, VideoUrl, and AudioUrl. SSRF protections remain effective, and the impact is limited to availability. This issue is fixed in versions 1.107.2 and 2.24.0.

### References

- [https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-v2xh-2vp8-57h8](https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-v2xh-2vp8-57h8) (`x_refsource_CONFIRM`)
- [https://github.com/pydantic/pydantic-ai/pull/7141](https://github.com/pydantic/pydantic-ai/pull/7141) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/7308](https://github.com/pydantic/pydantic-ai/pull/7308) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/7a64d049c3f5271a975cd1d64b2fa876d83ede1d](https://github.com/pydantic/pydantic-ai/commit/7a64d049c3f5271a975cd1d64b2fa876d83ede1d) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/e3824a58c82864ed26afb2887619834a4eb86cc8](https://github.com/pydantic/pydantic-ai/commit/e3824a58c82864ed26afb2887619834a4eb86cc8) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.2](https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.2) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v2.24.0](https://github.com/pydantic/pydantic-ai/releases/tag/v2.24.0) (`x_refsource_MISC`)

## [CVE-2026-107292](https://tracker.security.nixos.org/suggestions/by-id/50316) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107292))

**6.4 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:U/C:L/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**Pydantic AI Web chat UI (`Agent.to_web()`, `clai web`): the local chat endpoint does not validate the `Host` header**
Pydantic AI is a Python agent framework for building applications and workflows with Generative AI. From 1.34.0 until 2.30.0, the Agent.to_web() and clai web development chat server does not validate the Host header, allowing a website visited by a developer to use DNS rebinding to reach a loopback-hosted agent as a same-origin service. The hostile page can read the served UI and submit chat requests that execute agent tools with the local process's privileges and credentials, causing data disclosure or unwanted side effects. Binding to localhost, Origin checks, and CSRF tokens do not prevent the same-origin DNS rebinding path. This issue is fixed in versions 1.107.5 and 2.30.0.

### References

- [https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-q2xc-rrxj-58x9](https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-q2xc-rrxj-58x9) (`x_refsource_CONFIRM`)
- [https://github.com/pydantic/pydantic-ai/pull/7437](https://github.com/pydantic/pydantic-ai/pull/7437) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/7438](https://github.com/pydantic/pydantic-ai/pull/7438) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/394cc1d31656620704a703a2daed752afa5135fe](https://github.com/pydantic/pydantic-ai/commit/394cc1d31656620704a703a2daed752afa5135fe) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/871c7aeec5dfed2138655ccbccbf15c6d763bae7](https://github.com/pydantic/pydantic-ai/commit/871c7aeec5dfed2138655ccbccbf15c6d763bae7) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.5](https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.5) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v2.30.0](https://github.com/pydantic/pydantic-ai/releases/tag/v2.30.0) (`x_refsource_MISC`)

### Additional comment
```
Needs a bump for stable
```
## [CVE-2026-107290](https://tracker.security.nixos.org/suggestions/by-id/50410) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-107290))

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

**Pydantic AI: Event loop blocked by quadratic title extraction in `web_fetch`**
Pydantic AI is a Python agent framework for building applications and workflows with Generative AI. From 1.77.0 until 1.107.6 and 2.44.0, the local web_fetch_tool and the WebFetch local fallback process server-controlled responses with quadratic title extraction, whitespace normalization, and ordered-list numbering. An attacker-controlled page of modest size can therefore block the event loop for an extended period, stalling other agent runs and requests, while unsupported codecs or excessive HTML or JSON nesting can abort an individual run. This issue is fixed in versions 1.107.6 and 2.44.0.

### References

- [https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-fpf4-vwcp-v4hp](https://github.com/pydantic/pydantic-ai/security/advisories/GHSA-fpf4-vwcp-v4hp) (`x_refsource_CONFIRM`)
- [https://github.com/pydantic/pydantic-ai/pull/8397](https://github.com/pydantic/pydantic-ai/pull/8397) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/8399](https://github.com/pydantic/pydantic-ai/pull/8399) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/8418](https://github.com/pydantic/pydantic-ai/pull/8418) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/84332](https://github.com/pydantic/pydantic-ai/pull/84332) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/pull/8434](https://github.com/pydantic/pydantic-ai/pull/8434) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/2faa6181d8a17d83bc9516d035c5270db8730fa0](https://github.com/pydantic/pydantic-ai/commit/2faa6181d8a17d83bc9516d035c5270db8730fa0) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/9cdc952e4c3319e85a3e04f2de49fbbb765bd38b](https://github.com/pydantic/pydantic-ai/commit/9cdc952e4c3319e85a3e04f2de49fbbb765bd38b) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/a93ea5226be1e93ae13131ae3f22287190411389](https://github.com/pydantic/pydantic-ai/commit/a93ea5226be1e93ae13131ae3f22287190411389) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/c3fd1cc1f15fdbf750d78e4e3ec1e8b4d6a3d920](https://github.com/pydantic/pydantic-ai/commit/c3fd1cc1f15fdbf750d78e4e3ec1e8b4d6a3d920) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/commit/fb92ccfc3ca2735dab877e2ed73856681bf72ad1](https://github.com/pydantic/pydantic-ai/commit/fb92ccfc3ca2735dab877e2ed73856681bf72ad1) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.6](https://github.com/pydantic/pydantic-ai/releases/tag/v1.107.6) (`x_refsource_MISC`)
- [https://github.com/pydantic/pydantic-ai/releases/tag/v2.44.0](https://github.com/pydantic/pydantic-ai/releases/tag/v2.44.0) (`x_refsource_MISC`)

### Additional comment
```
Needs something for 26.05
```
## Affected packages

- `python313Packages.pydantic-ai-slim` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python313Packages.pydantic-ai-slim+in%3Atitle+-%3E+in%3Atitle))
  - 2.52.0@master
  - 1.107.1@release-26.05
- `python314Packages.pydantic-ai-slim` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+python314Packages.pydantic-ai-slim+in%3Atitle+-%3E+in%3Atitle))
  - 2.52.0@master
  - 1.107.1@release-26.05

## Affected package maintainers

@mweinelt

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572129
