From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libssh: security issues < 0.12.1
Date: Wed, 22 Jul 2026 17:33:19 +0000
Message-ID: <544618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544618
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-2236)

## [CVE-2026-59843](https://nvd.nist.gov/vuln/detail/CVE-2026-59843)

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

**Libssh: libssh: denial of service via zero advertised channel packet size**
A flaw was found in libssh. A remote authenticated peer can advertise a zero maximum packet size in SSH_MSG_CHANNEL_OPEN, causing later channel writes to loop indefinitely and consume CPU, leading to denial of service.

### References

- https://access.redhat.com/security/cve/CVE-2026-59843 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2498176](https://bugzilla.redhat.com/show_bug.cgi?id=2498176) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `libssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libssh+in%3Atitle+-%3E+in%3Atitle))
  - 0.12.0@nixos-26.05
  - 0.12.0@nixos-unstable
- `libsshWithGssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsshWithGssapi+in%3Atitle+-%3E+in%3Atitle))

### Additional comment
```
https://www.libssh.org/security/advisories/CVE-2026-59843.txt
```
## [CVE-2026-59850](https://nvd.nist.gov/vuln/detail/CVE-2026-59850)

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

**Libssh: libssh: use-after-free via data callbacks on closed channels**
A flaw was found in libssh. If data packets are processed after a channel is closed, channel data callbacks can be invoked after the associated data has already been freed, leading to crashes or possible use-after-free conditions.

### References

- https://access.redhat.com/security/cve/CVE-2026-59850 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2498183](https://bugzilla.redhat.com/show_bug.cgi?id=2498183) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `libssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libssh+in%3Atitle+-%3E+in%3Atitle))
  - 0.12.0@nixos-26.05
  - 0.12.0@nixos-unstable
- `libsshWithGssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsshWithGssapi+in%3Atitle+-%3E+in%3Atitle))

### Additional comment
```
https://www.libssh.org/security/advisories/CVE-2026-59850.txt
```
## [CVE-2026-59846](https://nvd.nist.gov/vuln/detail/CVE-2026-59846)

**3.9 LOW** | CVSS:3.1/AV:L/AC:L/PR:L/UI:R/S:U/C:L/I:L/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): Low (L)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): Low (L)
- Modified Availability (MA): None (N)

**Libssh: libssh: information disclosure via proxycommand %r username expansion**
A flaw was found in libssh. A malicious username expanded through %r in ProxyCommand handling can inject shell metacharacters, exposing environment variables and causing unintended shell behavior.

### References

- https://access.redhat.com/security/cve/CVE-2026-59846 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2498179](https://bugzilla.redhat.com/show_bug.cgi?id=2498179) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `libssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libssh+in%3Atitle+-%3E+in%3Atitle))
  - 0.12.0@nixos-26.05
  - 0.12.0@nixos-unstable
- `libsshWithGssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsshWithGssapi+in%3Atitle+-%3E+in%3Atitle))

### Additional comment
```
https://www.libssh.org/security/advisories/CVE-2026-59846.txt
```
## [CVE-2026-59851](https://nvd.nist.gov/vuln/detail/CVE-2026-59851)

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

**Libssh: libssh: authentication bypass via missing gssapi principal check**
A flaw was found in libssh. On servers with GSSAPIKeyExchange enabled, the gssapi-keyex path does not verify whether the authenticated Kerberos principal is authorized for the requested local user, allowing authenticated clients to log in as arbitrary users.

### References

- https://access.redhat.com/security/cve/CVE-2026-59851 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2498184](https://bugzilla.redhat.com/show_bug.cgi?id=2498184) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `libssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libssh+in%3Atitle+-%3E+in%3Atitle))
  - 0.12.0@nixos-26.05
  - 0.12.0@nixos-unstable
- `libsshWithGssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsshWithGssapi+in%3Atitle+-%3E+in%3Atitle))

### Additional comment
```
https://www.libssh.org/security/advisories/CVE-2026-59851.txt
```
## [CVE-2026-59845](https://nvd.nist.gov/vuln/detail/CVE-2026-59845)

**5.3 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:R/S:C/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Changed (C)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Libssh: libssh: denial of service via unchecked proxycommand fork() failure**
A flaw was found in libssh. When ProxyCommand is used, an unchecked fork() failure can be stored as process ID -1; during cleanup, signals may then be sent across the caller's accessible process tree, leading to local denial of service.

### References

- https://access.redhat.com/security/cve/CVE-2026-59845 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2498178](https://bugzilla.redhat.com/show_bug.cgi?id=2498178) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `libssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libssh+in%3Atitle+-%3E+in%3Atitle))
  - 0.12.0@nixos-26.05
  - 0.12.0@nixos-unstable
- `libsshWithGssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsshWithGssapi+in%3Atitle+-%3E+in%3Atitle))

### Additional comment
```
https://www.libssh.org/security/advisories/CVE-2026-59845.txt
```
## [CVE-2026-59848](https://nvd.nist.gov/vuln/detail/CVE-2026-59848)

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

**Libssh: libssh: denial of service via sftp responses with unknown request ids**
A flaw was found in libssh. A malicious SFTP server can send responses for unknown request IDs that libssh clients keep queued indefinitely, causing unbounded memory growth and client-side denial of service.

### References

- https://access.redhat.com/security/cve/CVE-2026-59848 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2498181](https://bugzilla.redhat.com/show_bug.cgi?id=2498181) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `libssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libssh+in%3Atitle+-%3E+in%3Atitle))
  - 0.12.0@nixos-26.05
  - 0.12.0@nixos-unstable
- `libsshWithGssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsshWithGssapi+in%3Atitle+-%3E+in%3Atitle))

### Additional comment
```
https://www.libssh.org/security/advisories/CVE-2026-59848.txt
```
## [CVE-2026-15370](https://nvd.nist.gov/vuln/detail/CVE-2026-15370)

**6.7 MEDIUM** | CVSS:3.1/AV:L/AC:H/PR:L/UI:R/S:U/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Local (L)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

**Libssh: libssh: stack buffer overflow in sftp server longname construction**
A flaw was found in libssh. During SFTP server directory listing, the longname field is constructed with unsafe concatenation into a fixed-size stack buffer. When a client causes the server to list attacker-controlled filenames, sufficiently long names can overflow that stack buffer and may lead to crashes or possible code execution on the server.

### References

- https://access.redhat.com/security/cve/CVE-2026-15370 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2499049](https://bugzilla.redhat.com/show_bug.cgi?id=2499049) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `libssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libssh+in%3Atitle+-%3E+in%3Atitle))
  - 0.12.0@nixos-26.05
  - 0.12.0@nixos-unstable
- `libsshWithGssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsshWithGssapi+in%3Atitle+-%3E+in%3Atitle))

### Additional comment
```
https://www.libssh.org/security/advisories/CVE-2026-15370.txt
```
## [CVE-2026-59842](https://nvd.nist.gov/vuln/detail/CVE-2026-59842)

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

**Libssh: libssh: information disclosure via short gssapi curve25519 public key**
A flaw was found in libssh. During server-side GSSAPI key exchange, a client-supplied Curve25519 public key shorter than the expected length is copied without proper length validation, leading to an out-of-bounds heap read. This could allow a remote unauthenticated attacker to disclose small amounts of server memory.

### References

- https://access.redhat.com/security/cve/CVE-2026-59842 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2498168](https://bugzilla.redhat.com/show_bug.cgi?id=2498168) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `libssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libssh+in%3Atitle+-%3E+in%3Atitle))
  - 0.12.0@nixos-26.05
  - 0.12.0@nixos-unstable
- `libsshWithGssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsshWithGssapi+in%3Atitle+-%3E+in%3Atitle))

### Additional comment
```
https://www.libssh.org/security/advisories/CVE-2026-59842.txt
```
## [CVE-2026-59847](https://nvd.nist.gov/vuln/detail/CVE-2026-59847)

**5.9 MEDIUM** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:H/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): High (H)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): None (N)

**Libssh: libssh: integrity downgrade via openssl aes-gcm tag verification**
A flaw was found in libssh. Incorrect AES-GCM finalization checks in builds using the OpenSSL backend can effectively remove integrity protection, allowing an in-path attacker to modify plaintext on the wire without detection.

### References

- https://access.redhat.com/security/cve/CVE-2026-59847 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2498180](https://bugzilla.redhat.com/show_bug.cgi?id=2498180) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `libssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libssh+in%3Atitle+-%3E+in%3Atitle))
  - 0.12.0@nixos-26.05
  - 0.12.0@nixos-unstable
- `libsshWithGssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsshWithGssapi+in%3Atitle+-%3E+in%3Atitle))

### Additional comment
```
https://www.libssh.org/security/advisories/CVE-2026-59847.txt
```
## [CVE-2026-59849](https://nvd.nist.gov/vuln/detail/CVE-2026-59849)

**3.1 LOW** | CVSS:3.1/AV:N/AC:H/PR:L/UI:N/S:U/C:N/I:N/A:L
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): Low (L)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): Low (L)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): Low (L)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): Low (L)

**Libssh: libssh: denial of service via automatic certificate authentication loop**
A flaw was found in libssh. Logic errors in automatic certificate-based public key authentication can cause libssh clients to loop indefinitely when configured certificates are missing or repeatedly rejected by a server, leading to denial of service.

### References

- https://access.redhat.com/security/cve/CVE-2026-59849 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2498182](https://bugzilla.redhat.com/show_bug.cgi?id=2498182) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `libssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libssh+in%3Atitle+-%3E+in%3Atitle))
  - 0.12.0@nixos-26.05
  - 0.12.0@nixos-unstable
- `libsshWithGssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsshWithGssapi+in%3Atitle+-%3E+in%3Atitle))

### Additional comment
```
https://www.libssh.org/security/advisories/CVE-2026-59849.txt
```
## [CVE-2026-59844](https://nvd.nist.gov/vuln/detail/CVE-2026-59844)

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

**Libssh: libssh: denial of service via oversized sftp read length**
A flaw was found in libssh. A remote authenticated client can issue SSH_FXP_READ requests with an arbitrarily large length, causing a libssh SFTP server to allocate excessive memory and potentially exhaust it through repeated requests.

### References

- https://access.redhat.com/security/cve/CVE-2026-59844 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2498177](https://bugzilla.redhat.com/show_bug.cgi?id=2498177) (`issue-tracking`, `x_refsource_REDHAT`)

### Affected packages

- `libssh` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libssh+in%3Atitle+-%3E+in%3Atitle))
  - 0.12.0@nixos-26.05
  - 0.12.0@nixos-unstable
- `libsshWithGssapi` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+libsshWithGssapi+in%3Atitle+-%3E+in%3Atitle))

### Additional comment
```
https://www.libssh.org/security/advisories/CVE-2026-59844.txt
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544618
