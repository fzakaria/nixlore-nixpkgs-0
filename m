From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xrdp: security issues < 0.10.6.1
Date: Tue, 21 Jul 2026 10:17:34 +0000
Message-ID: <544122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544122
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2177)

## [CVE-2026-55639](https://nvd.nist.gov/vuln/detail/CVE-2026-55639)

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

**xrdp: Out-of-bounds read in GCC Conference Create Request CS_SECURITY processing (xrdp_sec_process_mcs_data_CS_SECURITY)**
xrdp is an open source RDP server. Versions 0.10.6 and prior contain a vulnerability concerning the parsing of Client Security Data within the Client MCS Connect Initial PDU with GCC Conference Create Request during the connection sequence. During the initial capability and security negotiation phase, the parser fails to perform sufficient length validation for the incoming data block. A remote, unauthenticated attacker could potentially exploit this flaw by sending a specially crafted RDP packet containing malformed data. Due to missing bounds checks, the xrdp process may read a small number of bytes beyond the declared data block boundary, potentially disclosing process memory contents that could be combined with other vulnerabilities. This issue has been fixed in version 0.10.6.1.

### References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-6g36-mxcf-r3gc](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-6g36-mxcf-r3gc) (`x_refsource_CONFIRM`)
- [https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1](https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1) (`x_refsource_MISC`)

### Affected packages

- `xrdp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+xrdp+in%3Atitle+-%3E+in%3Atitle))
  - 0.10.6@nixos-26.05
  - 0.10.6@nixos-unstable
Affected package maintainers: cc @chvp

## [CVE-2026-54538](https://nvd.nist.gov/vuln/detail/CVE-2026-54538)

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

**xrdp: Pre-auth infinite loop via totalLength=0 in TS_SHARECONTROLHEADER**
xrdp is an open source RDP server. In versions 0.10.6 and prior, a n issue was discovered where the software fails to properly validate the totalLength field within the RDP protocol control header during packet reception. An unauthenticated remote attacker can exploit this vulnerability by sending a specially crafted packet that forces the xrdp process or thread into an infinite, CPU-bound loop. Because the internal pointer fails to advance and the deadlock prevention mechanism is bypassed for specific protocol data unit types, the process consumes excessive CPU resources indefinitely. This can render the xrdp service unavailable and potentially lead to system-wide resource exhaustion if multiple malicious connections are established. This issue has been fixed in version 0.10.6.1.

### References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-9j3q-9mvw-qv7j](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-9j3q-9mvw-qv7j) (`x_refsource_CONFIRM`)
- [https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1](https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1) (`x_refsource_MISC`)

### Affected packages

- `xrdp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+xrdp+in%3Atitle+-%3E+in%3Atitle))
  - 0.10.6@nixos-26.05
  - 0.10.6@nixos-unstable
Affected package maintainers: cc @chvp

## [CVE-2026-55645](https://nvd.nist.gov/vuln/detail/CVE-2026-55645)

**6.5 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:L/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**xrdp: Out-of-bounds read in Client Control PDU processing (xrdp_rdp_process_data_control)**
xrdp is an open source RDP server. Versions 0.10.6 and prior contain a vulnerability concerning the processing of Client Control PDUs. During the RDP connection sequence, the parser does not perform sufficient length validation before reading specific data fields from the network stream. A remote, unauthenticated attacker could potentially exploit this flaw by sending a specially crafted, truncated Client Control PDU. Due to missing bounds checks, the xrdp process may perform out-of-bounds memory reads, which can result in the termination of the service (Denial of Service). However, since xrdp forks a new process for each connection by default, an out-of-bounds read causing a process crash is unlikely to bring down the entire xrdp service.This issue has been fixed in version 0.10.6.1.

### References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-3m4m-h22g-c7xx](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-3m4m-h22g-c7xx) (`x_refsource_CONFIRM`)
- [https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1](https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1) (`x_refsource_MISC`)

### Affected packages

- `xrdp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+xrdp+in%3Atitle+-%3E+in%3Atitle))
  - 0.10.6@nixos-26.05
  - 0.10.6@nixos-unstable
Affected package maintainers: cc @chvp

## [CVE-2026-41521](https://nvd.nist.gov/vuln/detail/CVE-2026-41521)

**8.2 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**xrdp: lib_framebuffer_update Has Integer Overflow Heap Info Leak & ASLR Bypass**
xrdp is an open source RDP server. Versions 0.10.6 and prior contain an integer overflow vulnerability when processing screen update messages within the vnc-any connection mode. A malicious remote VNC server can send crafted image dimensions that cause an integer overflow during memory buffer size calculation, resulting in an undersized allocation. Subsequent processing of the incoming image data using the original oversized parameters leads to an out-of-bounds read. An unauthenticated remote attacker could exploit this flaw to disclose sensitive information from the heap memory or cause a denial of service (DoS) via a process crash. This issue has been fixed in version 0.10.6.1.

### References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-v8w6-pf78-9458](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-v8w6-pf78-9458) (`x_refsource_CONFIRM`)
- [https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1](https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1) (`x_refsource_MISC`)

### Affected packages

- `xrdp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+xrdp+in%3Atitle+-%3E+in%3Atitle))
  - 0.10.6@nixos-26.05
  - 0.10.6@nixos-unstable
Affected package maintainers: cc @chvp

## [CVE-2026-44178](https://nvd.nist.gov/vuln/detail/CVE-2026-44178)

**8.8 HIGH** | CVSS:3.1/AV:N/AC:L/PR:L/UI:N/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**xrdp: Channel Data Forwarding Fixed-Size Buffer Overflow**
xrdp is an open source RDP server. Versions 0.10.6 and prior contain a heap-based buffer overflow vulnerability within the virtual channel forwarding mechanism. When forwarding data from a remote client to the internal channel server, the xrdp process utilizes a fixed-size buffer without adequate bounds checking on the incoming payload. An authenticated remote attacker can exploit this flaw by sending a specially crafted virtual channel message that exceeds the buffer capacity, leading to heap memory corruption. This may result in a denial of service or the execution of arbitrary code with the privileges of the xrdp process. This issue has been fixed in version 0.10.6.1.

### References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-hh7r-2rmq-q4g4](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-hh7r-2rmq-q4g4) (`x_refsource_CONFIRM`)
- [https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1](https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1) (`x_refsource_MISC`)

### Affected packages

- `xrdp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+xrdp+in%3Atitle+-%3E+in%3Atitle))
  - 0.10.6@nixos-26.05
  - 0.10.6@nixos-unstable
Affected package maintainers: cc @chvp

## [CVE-2026-55626](https://nvd.nist.gov/vuln/detail/CVE-2026-55626)

**8.0 HIGH** | CVSS:3.1/AV:L/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): Low (L)

**xrdp: No authentication required with Xvnc backend on RHEL 9**
xrdp is an open source RDP server. In versions 0.10.6 and prior, when an authenticated user session is initialized using the Xvnc backend over UNIX domain sockets, the Xvnc process is launched with insufficient authentication mechanisms. A local authenticated attacker could exploit this vulnerability to bypass intended session isolation, allowing them to unauthorizedly view or control the active desktop sessions of other users on the same system. Users using other backends, such as xorgxrdp or Xvnc over TCP sockets, are not affected. This issue has been fixed in version 0.10.6.1.

### References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-m3xx-cpc4-982r](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-m3xx-cpc4-982r) (`x_refsource_CONFIRM`)
- [https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1](https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1) (`x_refsource_MISC`)

### Affected packages

- `xrdp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+xrdp+in%3Atitle+-%3E+in%3Atitle))
  - 0.10.6@nixos-26.05
  - 0.10.6@nixos-unstable
Affected package maintainers: cc @chvp

## [CVE-2026-44978](https://nvd.nist.gov/vuln/detail/CVE-2026-44978)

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

**xrdp: Unchecked FIPS padding length in standard RDP Security causes heap out-of-bounds read in HMAC verification**
xrdp is an open source RDP server. Versions 0.10.6 and prior contain a heap out-of-bounds read vulnerability within the FIPS-specific receive paths. This vulnerability does not affect the default configuration of xrdp. The vulnerability is only exploitable when the security layer is set to security_layer=negotiate or security_layer=rdp, and the crypto level is changed to crypt_level=fips in xrdp.ini. In this specific non-default mode, the server fails to validate the FIPS padding length field, leading to a pointer underflow and a subsequent negative length calculation. An unauthenticated remote attacker can exploit this by sending a crafted FIPS-protected PDU, causing a heap out-of-bounds read that results in a process crash and denial of service (DoS). However, since xrdp forks a new process for each connection by default, an out-of-bounds read causing a process crash is unlikely to bring down the entire xrdp service. This issue has been fixed in version 0.10.6.1.

### References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-9cg5-f7m7-ppvj](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-9cg5-f7m7-ppvj) (`x_refsource_CONFIRM`)
- [https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1](https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1) (`x_refsource_MISC`)

### Affected packages

- `xrdp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+xrdp+in%3Atitle+-%3E+in%3Atitle))
  - 0.10.6@nixos-26.05
  - 0.10.6@nixos-unstable
Affected package maintainers: cc @chvp

## [CVE-2026-42218](https://nvd.nist.gov/vuln/detail/CVE-2026-42218)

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

**XRDP is vulnerable to a server timing attack, leading to user enumeration**
xrdp is an open source RDP server. Versions 0.10.6 and prior contain a timing side-channel vulnerability in the login interface. Due to a discrepancy in response processing times, a remote attacker can infer the existence of a username on the system, leading to unauthorized information disclosure via username enumeration. This issue has been fixed in version 0.10.6.1.

### References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-3wr5-fwmh-qh34](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-3wr5-fwmh-qh34) (`x_refsource_CONFIRM`)
- [https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1](https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1) (`x_refsource_MISC`)

### Affected packages

- `xrdp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+xrdp+in%3Atitle+-%3E+in%3Atitle))
  - 0.10.6@nixos-26.05
  - 0.10.6@nixos-unstable
Affected package maintainers: cc @chvp

## [CVE-2026-41252](https://nvd.nist.gov/vuln/detail/CVE-2026-41252)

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

**xrdp: lib_palette_update Heap Buffer Overflow & RCE**
xrdp is an open source RDP server. Versions 0.10.6 and prior contain a missing bounds check in xrdp, which allows a heap-based buffer overflow when operating in vnc-any mode. The issue occurs during the handling of RFB protocol color map messages from a VNC server, where incoming color indices are not properly validated. A malicious VNC server can exploit this flaw by sending crafted messages with out-of-range values, leading to an out-of-bounds write on the heap. This memory corruption can result in a denial of service (DoS) or potentially allow remote code execution (RCE) prior to authentication. This issue has been fixed in version 0.10.6.1.

### References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-w5vg-6qmv-j63j](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-w5vg-6qmv-j63j) (`x_refsource_CONFIRM`)
- [https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1](https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1) (`x_refsource_MISC`)

### Affected packages

- `xrdp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+xrdp+in%3Atitle+-%3E+in%3Atitle))
  - 0.10.6@nixos-26.05
  - 0.10.6@nixos-unstable
Affected package maintainers: cc @chvp

## [CVE-2026-55238](https://nvd.nist.gov/vuln/detail/CVE-2026-55238)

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

**xrdp: Malformed Confirm Active capability sets cause out-of-bounds reads**
xrdp is an open source RDP server. Versions 0.10.6 and prior contain a vulnerability concerning the processing of RDP Confirm Active PDU, where during the capability negotiation phase, the parser did not perform sufficient length validation for specific capability sets. A remote, unauthenticated attacker could potentially exploit this flaw by sending a specially crafted RDP packet containing malformed capability data. Due to missing bounds checks, the xrdp process may perform out-of-bounds memory reads, which can result in the termination of the service (Denial of Service). However, since xrdp forks a new process for each connection by default, an out-of-bounds read causing a process crash is unlikely to bring down the entire xrdp service. This issue has been fixed in version 0.10.6.1.

### References

- [https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-mg8j-x9rw-9xv3](https://github.com/neutrinolabs/xrdp/security/advisories/GHSA-mg8j-x9rw-9xv3) (`x_refsource_CONFIRM`)
- [https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1](https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1) (`x_refsource_MISC`)

### Affected packages

- `xrdp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+xrdp+in%3Atitle+-%3E+in%3Atitle))
  - 0.10.6@nixos-26.05
  - 0.10.6@nixos-unstable
Affected package maintainers: cc @chvp

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544122
