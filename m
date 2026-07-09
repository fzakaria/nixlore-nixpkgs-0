From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fluentd: security issues < 1.19.3
Date: Thu, 09 Jul 2026 09:14:24 +0000
Message-ID: <539882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539882
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2107)

## [CVE-2026-44161](https://nvd.nist.gov/vuln/detail/CVE-2026-44161)

**7.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:L/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Fluentd: Server-Side Request Forgery (SSRF) via Placeholder Expansion in `out_http`**
Fluentd collects events from various data sources and writes them to files, RDBMS, NoSQL, IaaS, SaaS, Hadoop and so on. Prior to 1.19.3, the Fluentd out_http output plugin allows placeholders such as ${tag} in the endpoint configuration parameter, and if a placeholder value is derived from untrusted input an attacker can control the destination hostname of outbound HTTP requests and force requests to arbitrary internal services. This issue is fixed in version 1.19.3.

### References

- [https://github.com/fluent/fluentd/security/advisories/GHSA-72f5-rr8c-r6gr](https://github.com/fluent/fluentd/security/advisories/GHSA-72f5-rr8c-r6gr) (`x_refsource_CONFIRM`)
- [https://github.com/fluent/fluentd/pull/5394](https://github.com/fluent/fluentd/pull/5394) (`x_refsource_MISC`)
- [https://github.com/fluent/fluentd/commit/c6a01ea2e0ea01977f8d615f7c6dbfae4cba88c9](https://github.com/fluent/fluentd/commit/c6a01ea2e0ea01977f8d615f7c6dbfae4cba88c9) (`x_refsource_MISC`)
- [https://github.com/fluent/fluentd/releases/tag/v1.19.3](https://github.com/fluent/fluentd/releases/tag/v1.19.3) (`x_refsource_MISC`)

### Affected packages

- `fluentd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fluentd+in%3Atitle+-%3E+in%3Atitle))
  - 1.18.0@nixos-26.05
  - 1.18.0@nixos-unstable
Affected package maintainers: cc @nicknovitski

## [CVE-2026-44160](https://nvd.nist.gov/vuln/detail/CVE-2026-44160)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Fluentd: Denial of Service (DoS) via Gzip Decompression Bomb in `in_http` and `in_forward`**
Fluentd collects events from various data sources and writes them to files, RDBMS, NoSQL, IaaS, SaaS, Hadoop and so on. Prior to 1.19.3, Fluentd's in_http and in_forward plugins support gzip-compressed data but enforce limits only on compressed payloads through settings such as body_size_limit and chunk_size_limit, allowing crafted compressed payloads to decompress in memory to an excessive size and cause denial of service through memory exhaustion. This issue is fixed in version 1.19.3.

### References

- [https://github.com/fluent/fluentd/security/advisories/GHSA-j9cw-hwqf-85w7](https://github.com/fluent/fluentd/security/advisories/GHSA-j9cw-hwqf-85w7) (`x_refsource_CONFIRM`)
- [https://github.com/fluent/fluentd/pull/5393](https://github.com/fluent/fluentd/pull/5393) (`x_refsource_MISC`)
- [https://github.com/fluent/fluentd/commit/f5f2b7cddf8aab3932e6dec9fa367a5f3eb27e10](https://github.com/fluent/fluentd/commit/f5f2b7cddf8aab3932e6dec9fa367a5f3eb27e10) (`x_refsource_MISC`)
- [https://github.com/fluent/fluentd/releases/tag/v1.19.3](https://github.com/fluent/fluentd/releases/tag/v1.19.3) (`x_refsource_MISC`)

### Affected packages

- `fluentd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fluentd+in%3Atitle+-%3E+in%3Atitle))
  - 1.18.0@nixos-26.05
  - 1.18.0@nixos-unstable
Affected package maintainers: cc @nicknovitski

## [CVE-2026-44025](https://nvd.nist.gov/vuln/detail/CVE-2026-44025)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Fluentd: Exposure of Sensitive Information via Monitor Agent API**
Fluentd collects events from various data sources and writes them to files, RDBMS, NoSQL, IaaS, SaaS, Hadoop and so on. Prior to 1.19.3, Fluentd's Monitor Agent plugin in_monitor_agent exposes internal metrics and plugin information via a REST API, and responses from /api/plugins.json and related endpoints unintentionally include internal instance variables that may contain database passwords, API keys, or cloud credentials. This issue is fixed in version 1.19.3.

### References

- [https://github.com/fluent/fluentd/security/advisories/GHSA-pr7j-96cj-549h](https://github.com/fluent/fluentd/security/advisories/GHSA-pr7j-96cj-549h) (`x_refsource_CONFIRM`)
- [https://github.com/fluent/fluentd/pull/5392](https://github.com/fluent/fluentd/pull/5392) (`x_refsource_MISC`)
- [https://github.com/fluent/fluentd/commit/990921518971699b9a97441970674d1800e29177](https://github.com/fluent/fluentd/commit/990921518971699b9a97441970674d1800e29177) (`x_refsource_MISC`)
- [https://github.com/fluent/fluentd/releases/tag/v1.19.3](https://github.com/fluent/fluentd/releases/tag/v1.19.3) (`x_refsource_MISC`)

### Affected packages

- `fluentd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fluentd+in%3Atitle+-%3E+in%3Atitle))
  - 1.18.0@nixos-26.05
  - 1.18.0@nixos-unstable
Affected package maintainers: cc @nicknovitski

## [CVE-2026-44024](https://nvd.nist.gov/vuln/detail/CVE-2026-44024)

**9.8 CRITICAL** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Fluentd: Remote Code Execution (RCE) via Arbitrary File Write in `${tag}` Placeholder**
Fluentd collects events from various data sources and writes them to files, RDBMS, NoSQL, IaaS, SaaS, Hadoop and so on. Prior to 1.19.3, Fluentd allows dynamically constructing file paths using the ${tag} placeholder, and insufficient validation of ${tag} in file configurations such as the path parameter of the out_file plugin allows attackers sending untrusted tags containing path traversal characters to write or overwrite arbitrary files and potentially achieve remote code execution. This issue is fixed in version 1.19.3.

### References

- [https://github.com/fluent/fluentd/security/advisories/GHSA-44hj-4m45-frj3](https://github.com/fluent/fluentd/security/advisories/GHSA-44hj-4m45-frj3) (`x_refsource_CONFIRM`)
- [https://github.com/fluent/fluentd/pull/5391](https://github.com/fluent/fluentd/pull/5391) (`x_refsource_MISC`)
- [https://github.com/fluent/fluentd/commit/45c87a81f3ac0b72b3f9dcfe8cfb5f9038f81437](https://github.com/fluent/fluentd/commit/45c87a81f3ac0b72b3f9dcfe8cfb5f9038f81437) (`x_refsource_MISC`)
- [https://github.com/fluent/fluentd/releases/tag/v1.19.3](https://github.com/fluent/fluentd/releases/tag/v1.19.3) (`x_refsource_MISC`)

### Affected packages

- `fluentd` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+fluentd+in%3Atitle+-%3E+in%3Atitle))
  - 1.18.0@nixos-26.05
  - 1.18.0@nixos-unstable
Affected package maintainers: cc @nicknovitski

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539882
