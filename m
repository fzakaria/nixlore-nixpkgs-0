From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rclone: security issues < 1.75.0
Date: Thu, 06 Aug 2026 06:49:51 +0000
Message-ID: <549773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549773
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2353)

## [CVE-2026-71311](https://nvd.nist.gov/vuln/detail/CVE-2026-71311)

**6.4 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:L/UI:R/S:U/C:N/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**rclone: FTP Command Arguments Permit CRLF Injection When Custom Encoding Preserves Newlines**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. Prior to 1.75.0, a valid but nondefault FTP filename encoding in backend/ftp/ftp.go can restore raw CR/LF immediately before an attacker-controlled path is interpolated into the line-oriented FTP control channel, and github.com/jlaffaye/ftp formats the argument through textproto.Conn.Cmd without rejecting CR or LF, allowing a filename such as victim CRLF DELE other-secret CRLF NOOP to inject an independent authenticated FTP command when the victim copies or syncs to a more-privileged FTP destination. This issue is fixed in 1.75.0.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-8c48-q9wj-3w37](https://github.com/rclone/rclone/security/advisories/GHSA-8c48-q9wj-3w37) (`x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/commit/1df2b70753286c1dfe8366078cbedfdf7f96472c](https://github.com/rclone/rclone/commit/1df2b70753286c1dfe8366078cbedfdf7f96472c) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.0](https://github.com/rclone/rclone/releases/tag/v1.75.0) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable
- `librclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable

## [CVE-2026-71310](https://nvd.nist.gov/vuln/detail/CVE-2026-71310)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**rclone: Unbounded HTTP CONNECT Response Headers Can Exhaust rclone Memory**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. Prior to 1.75.0, the shared HTTP CONNECT helper in lib/proxy/http.go parses proxy CONNECT responses with http.ReadResponse over an unrestricted buffered reader, allowing a malicious or compromised configured proxy, or an active on-path actor controlling a plaintext HTTP proxy hop, to send oversized headers that grow memory until the rclone process fails. The affected helper is used by FTP and SFTP proxy connections, and SFTP reaches the parser before SSH server authentication, so target host key validation does not constrain a malicious proxy. This issue is fixed in 1.75.0.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-xhf4-832v-7xcr](https://github.com/rclone/rclone/security/advisories/GHSA-xhf4-832v-7xcr) (`x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/commit/21d8cd3b92cd81d987f485051d454ea675d91a2b](https://github.com/rclone/rclone/commit/21d8cd3b92cd81d987f485051d454ea675d91a2b) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.0](https://github.com/rclone/rclone/releases/tag/v1.75.0) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable
- `librclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable

## [CVE-2026-71312](https://nvd.nist.gov/vuln/detail/CVE-2026-71312)

**8.0 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**rclone: PowerShell Smart-Quote Filename Injection Enables SFTP Server-Side Command Execution**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. Prior to v1.75.0, rclone interpolates remote SFTP paths into PowerShell hash commands in backend/sftp/sftp.go, and quoteOrEscapeShellPath escapes only ASCII apostrophe even though PowerShell treats U+2018, U+2019, U+201A, and U+201B as single-quote delimiters, allowing an attacker-controlled filename to terminate the intended path literal and append PowerShell statements that execute as the victim SSH account when server-side hashing is invoked. This issue is fixed in v1.75.0.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-2m8m-jhrm-w6j2](https://github.com/rclone/rclone/security/advisories/GHSA-2m8m-jhrm-w6j2) (`x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/commit/e122fba1a57641b63a580aa26c026903a84e2e88](https://github.com/rclone/rclone/commit/e122fba1a57641b63a580aa26c026903a84e2e88) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.0](https://github.com/rclone/rclone/releases/tag/v1.75.0) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable
- `librclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable

## [CVE-2026-71309](https://nvd.nist.gov/vuln/detail/CVE-2026-71309)

**8.6 HIGH** | CVSS:4.0/AV:N/AC:L/AT:N/PR:L/UI:N/VC:H/VI:H/VA:N/SC:N/SI:N/SA:N
- CVSS version (CVSS): 4.0
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Attack Requirement (AT): None (N)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Vulnerable System Impact Confidentiality (VC): High (H)
- Vulnerable System Impact Integrity (VI): High (H)
- Vulnerable System Impact Availability (VA): None (N)
- Subsequent System Impact Confidentiality (SC): None (N)
- Subsequent System Impact Integrity (SI): None (N)
- Subsequent System Impact Availability (SA): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Attack Requirement (MAT): None (N)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Vulnerable System Impact Confidentiality (MVC): High (H)
- Modified Vulnerable System Impact Integrity (MVI): High (H)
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

**rclone: Incomplete path validation allows backend root escape in serve restic**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. From 1.40.0 until 1.75.0, rclone serve restic does not correctly reject URL paths beginning with ../ in cmd/serve/restic/restic.go WithRemote, which accepts a leading parent path and passes it to GET, HEAD, POST, and DELETE handlers for configured backends including WebDAV, FTP, HTTP, Memory, and SFTP. An attacker who can access the REST endpoint may read, create, overwrite, or delete objects outside the path configured by the operator when the operator publishes a backend subdirectory and the backend credential can access parent or sibling objects. This issue is fixed in 1.75.0.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-45pq-889g-fcgh](https://github.com/rclone/rclone/security/advisories/GHSA-45pq-889g-fcgh) (`x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/commit/cc5a189f00efe68ed0ddb32d3237b42549a9f264](https://github.com/rclone/rclone/commit/cc5a189f00efe68ed0ddb32d3237b42549a9f264) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.0](https://github.com/rclone/rclone/releases/tag/v1.75.0) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable
- `librclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable

## [CVE-2026-71313](https://nvd.nist.gov/vuln/detail/CVE-2026-71313)

**6.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:R/S:C/C:N/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**rclone: Local Encoding Path Traversal**
rclone is a command-line program to sync files and directories to and from different cloud storage providers. From v1.51.0 until v1.75.0, the local backend in backend/local/local.go relies on the configurable filename encoder to prevent remote filename data from becoming operating-system path syntax, so a local destination using Slash, None, Raw, or on Windows an encoding that preserves backslash can decode a standard-encoded fullwidth dot-dot component or native backslash form into an actual parent-directory component before filepath.Join resolves it outside the configured local root, allowing an attacker-controlled source object to create or overwrite files outside the selected destination directory as the rclone process. This issue is fixed in v1.75.0.

### References

- [https://github.com/rclone/rclone/security/advisories/GHSA-7p4m-qxvv-g567](https://github.com/rclone/rclone/security/advisories/GHSA-7p4m-qxvv-g567) (`x_refsource_CONFIRM`)
- [https://github.com/rclone/rclone/commit/6a69713864b1d8f6edbc03d8af735f9624576d6e](https://github.com/rclone/rclone/commit/6a69713864b1d8f6edbc03d8af735f9624576d6e) (`x_refsource_MISC`)
- [https://github.com/rclone/rclone/releases/tag/v1.75.0](https://github.com/rclone/rclone/releases/tag/v1.75.0) (`x_refsource_MISC`)

### Affected packages

- `rclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+rclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable
- `librclone` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librclone+in%3Atitle+-%3E+in%3Atitle))
  - 1.74.3@nixos-26.05
  - 1.74.3@nixos-unstable
Affected package maintainers: cc @SuperSandro2000, @dotlambda

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549773
