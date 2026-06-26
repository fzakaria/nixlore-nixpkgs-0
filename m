From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glances: security issues < 4.5.5
Date: Fri, 26 Jun 2026 10:44:40 +0000
Message-ID: <535582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535582
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1996)

## [CVE-2026-46607](https://nvd.nist.gov/vuln/detail/CVE-2026-46607)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Glances: Insecure Pickle Deserialization in Version Cache Leads to Arbitrary Code Execution**
Glances is an open-source system cross-platform monitoring tool. Prior to 4.5.5, glances/outdated.py uses pickle.load() to read a version-check cache file stored at a predictable, world-accessible path (~/.cache/glances/glances-version.db or $XDG_CACHE_HOME/glances/glances-version.db). No integrity check, signature verification, or format validation is performed before deserialization. An attacker with write access to that path — through any of several realistic local or container-level scenarios — can plant a malicious pickle file and achieve arbitrary code execution as the OS user running Glances the next time it starts with version checking enabled (the default). This vulnerability is fixed in 4.5.5.

### References

- [https://github.com/nicolargo/glances/security/advisories/GHSA-9837-48hr-q32j](https://github.com/nicolargo/glances/security/advisories/GHSA-9837-48hr-q32j) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/nicolargo/glances/releases/tag/v4.5.5](https://github.com/nicolargo/glances/releases/tag/v4.5.5) (`x_refsource_MISC`)

### Affected packages

- `glances` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+glances+in%3Atitle+-%3E+in%3Atitle))
  - 4.5.4@nixos-26.05
  - 4.5.4@nixos-unstable
Affected package maintainers: cc @MiniHarinn, @k0ral

## [CVE-2026-46608](https://nvd.nist.gov/vuln/detail/CVE-2026-46608)

**7.4 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:C/C:H/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Glances: XML-RPC Multi-Origin CORS Configuration Silently Falls Back to Wildcard (Incomplete Fix for CVE-2026-33533)**
Glances is an open-source system cross-platform monitoring tool. Prior to 4.5.5, the Glances XML-RPC server (glances -s) introduced a configurable CORS origin list in version 4.5.3 as a mitigation for CVE-2026-33533. However, the implementation silently falls back to Access-Control-Allow-Origin: * whenever cors_origins contains more than one entry. An operator who configures an explicit two-entry allowlist (e.g. two internal dashboard origins) intending to restrict browser access instead receives the unrestricted wildcard. A malicious web page served from any origin can issue a CORS simple request to /RPC2 and read the full system monitoring dataset without the victim's knowledge. This vulnerability is fixed in 4.5.5.

### References

- [https://github.com/nicolargo/glances/security/advisories/GHSA-87qc-fj39-wccr](https://github.com/nicolargo/glances/security/advisories/GHSA-87qc-fj39-wccr) (`x_refsource_CONFIRM`)
- [https://github.com/nicolargo/glances/releases/tag/v4.5.5](https://github.com/nicolargo/glances/releases/tag/v4.5.5) (`x_refsource_MISC`)

### Affected packages

- `glances` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+glances+in%3Atitle+-%3E+in%3Atitle))
  - 4.5.4@nixos-26.05
  - 4.5.4@nixos-unstable
Affected package maintainers: cc @MiniHarinn, @k0ral

## [CVE-2026-46606](https://nvd.nist.gov/vuln/detail/CVE-2026-46606)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Glances: Command Injection via KVM/QEMU VM Domain Names in glances/plugins/vms/engines/virsh.py**
Glances is an open-source system cross-platform monitoring tool. Prior to 4.5.5, the Glances KVM/QEMU monitoring engine (glances/plugins/vms/engines/virsh.py) passes VM domain names, read directly from virsh list --all output, into f-string command templates that are processed by secure_popen(). secure_popen() is explicitly designed to interpret &&, |, and > as shell operators. Because domain names are never sanitised before interpolation, any user with the ability to create or rename a KVM/QEMU virtual machine can execute arbitrary commands as the OS user running Glances — commonly root on hypervisor hosts. This vulnerability is fixed in 4.5.5.

### References

- [https://github.com/nicolargo/glances/security/advisories/GHSA-v5r2-qh84-fjx5](https://github.com/nicolargo/glances/security/advisories/GHSA-v5r2-qh84-fjx5) (`x_refsource_CONFIRM`, `exploit`)
- [https://github.com/nicolargo/glances/releases/tag/v4.5.5](https://github.com/nicolargo/glances/releases/tag/v4.5.5) (`x_refsource_MISC`)

### Affected packages

- `glances` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+glances+in%3Atitle+-%3E+in%3Atitle))
  - 4.5.4@nixos-26.05
  - 4.5.4@nixos-unstable
Affected package maintainers: cc @MiniHarinn, @k0ral

## [CVE-2026-46611](https://nvd.nist.gov/vuln/detail/CVE-2026-46611)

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

**Glances: XML-RPC Server Missing Host Header Validation Enables DNS Rebinding Attack**
Glances is an open-source system cross-platform monitoring tool. Prior to 4.5.5, the Glances XML-RPC server (glances -s, implemented in glances/server.py) does not validate the HTTP Host header, leaving it vulnerable to DNS rebinding attacks. An attacker can exploit DNS rebinding to exfiltrate the full system monitoring dataset from a victim's browser. This vulnerability is fixed in 4.5.5.

### References

- [https://github.com/nicolargo/glances/security/advisories/GHSA-w856-8p3r-p338](https://github.com/nicolargo/glances/security/advisories/GHSA-w856-8p3r-p338) (`x_refsource_CONFIRM`)
- [https://github.com/nicolargo/glances/releases/tag/v4.5.5](https://github.com/nicolargo/glances/releases/tag/v4.5.5) (`x_refsource_MISC`)

### Affected packages

- `glances` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+glances+in%3Atitle+-%3E+in%3Atitle))
  - 4.5.4@nixos-26.05
  - 4.5.4@nixos-unstable
Affected package maintainers: cc @MiniHarinn, @k0ral

## [CVE-2026-53925](https://nvd.nist.gov/vuln/detail/CVE-2026-53925)

**7.8 HIGH** | CVSS:3.1/AV:L/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Glances: Arbitrary file write and command execution via `secure_popen` redirection and chaining operators in AMP command configuration**
Glances is an open-source system cross-platform monitoring tool. From 4.0.8 until 4.5.5, the secure_popen() function in glances/secure.py interprets > (file redirection), | (pipe), and && (command chaining) operators in command strings. These operators are applied without any validation on the target file path, piped command, or chained command. When Application Monitoring Process (AMP) modules load their command or service_cmd configuration values from glances.conf, those values are passed directly to secure_popen() with no sanitization. This allows an attacker who can modify the Glances configuration file to write arbitrary content to arbitrary filesystem paths (via >), chain arbitrary commands (via &&), or pipe command output to arbitrary programs (via |). This vulnerability is fixed in 4.5.5.

### References

- [https://github.com/nicolargo/glances/security/advisories/GHSA-3vwc-qwhc-3mj7](https://github.com/nicolargo/glances/security/advisories/GHSA-3vwc-qwhc-3mj7) (`x_refsource_CONFIRM`, `exploit`)

### Affected packages

- `glances` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+glances+in%3Atitle+-%3E+in%3Atitle))
  - 4.5.4@nixos-26.05
  - 4.5.4@nixos-unstable
Affected package maintainers: cc @MiniHarinn, @k0ral

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/535582
