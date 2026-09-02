From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gvfs: security issues < 1.61.90
Date: Wed, 02 Sep 2026 10:04:09 +0000
Message-ID: <559071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/559071
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org//issues/NIXPKGS-2026-2472)

## [CVE-2026-84267](https://nvd.nist.gov/vuln/detail/CVE-2026-84267)

**4.3 MEDIUM** | CVSS:3.1/AV:N/AC:L/PR:N/UI:R/S:U/C:L/I:N/A:N
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): Low (L)
- Integrity (I): None (N)
- Availability (A): None (N)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): Low (L)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): None (N)

**Gvfs: sftp: uninitialized heap disclosure in read_string()**
A flaw was found in the SFTP backend in gvfs. When mounting a share, a malicious SFTP server can cause read_string() to allocate a buffer with a certain length but the function does not verify that the buffer is completely filled, leaving the remainder of the buffer containing uninitialized heap contents. If the server sends a short FXP_HANDLE reply, these uninitialized bytes are taken as the file handle. The client will then echo these uninitialized bytes back to the server on all subsequent requests using that handle. With a length of 128 bytes, this issue allows the malicious server to deterministically read uninitialized heap memory from the gvfsd-sftp process, leaking its heap base and the load address of the libgio library, resulting in a deterministic defeat of Address Space Layout Randomization (ASLR).

### References

- https://access.redhat.com/security/cve/CVE-2026-84267 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2526466](https://bugzilla.redhat.com/show_bug.cgi?id=2526466) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gvfs/-/issues/861 (`exploit`)

### Affected packages

- `gvfs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gvfs+in%3Atitle+-%3E+in%3Atitle))
  - 1.60.0@nixos-26.05
  - 1.60.0@nixos-unstable
- `gnome.gvfs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gnome.gvfs+in%3Atitle+-%3E+in%3Atitle))
  - 1.60.0@nixos-26.05
  - 1.60.0@nixos-unstable
Affected package maintainers: cc @theCapypara, @jtojnar, @bobby285271, @nekowinston, @thunze

### Additional comment
```
Fixed in 1.61.90

https://gitlab.gnome.org/GNOME/gvfs/-/commit/d9a59b8e385189b4783d9b66ca475f530fb26693
```
## [CVE-2026-84270](https://nvd.nist.gov/vuln/detail/CVE-2026-84270)

**4.3 MEDIUM** | CVSS:3.1/AV:P/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Physical (P)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Physical (P)
- Modified Attack Complexity (MAC): Low (L)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): Required (R)
- Modified Confidentiality (MC): None (N)
- Modified Scope (MS): Unchanged (U)
- Modified Integrity (MI): None (N)
- Modified Availability (MA): High (H)

**Gvfs: mtp: out-of-bounds read in do_read()**
A flaw was found in the MTP backend in gvfs. When reading a file from a mounted MTP device, do_read() in gvfsbackendmtp.c trusts the data length returned by the device without limiting it to the original size requested by the client. If a malicious MTP device responds with more bytes than requested, this unrestricted length is passed directly to memcpy(). This causes the operation to read memory outside the intended boundaries. This allows an attacker who plugs in a malicious MTP device to cause a segmentation fault when a file is read and crash the gvfsd-mtp process, resulting in a denial of service.

### References

- https://access.redhat.com/security/cve/CVE-2026-84270 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2526794](https://bugzilla.redhat.com/show_bug.cgi?id=2526794) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gvfs/-/issues/864

### Affected packages

- `gvfs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gvfs+in%3Atitle+-%3E+in%3Atitle))
  - 1.60.0@nixos-26.05
  - 1.60.0@nixos-unstable
- `gnome.gvfs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gnome.gvfs+in%3Atitle+-%3E+in%3Atitle))
  - 1.60.0@nixos-26.05
  - 1.60.0@nixos-unstable
Affected package maintainers: cc @theCapypara, @jtojnar, @bobby285271, @nekowinston, @thunze

### Additional comment
```
Fixed in 1.61.90

https://gitlab.gnome.org/GNOME/gvfs/-/commit/070e5e4223c97f7e793a342ba6e64df1095ccb0d
```
## [CVE-2026-84269](https://nvd.nist.gov/vuln/detail/CVE-2026-84269)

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

**Gvfs: afp: heap-based buffer overflow in dsi read path**
A flaw was found in the AFP backend in gvfs. When mounting a share, a malicious AFP server can cause the DSI read path to process a length that exceeds the size requested by the client. The function does not verify the server-provided length against the pre-sized reply buffer, causing the operation to access past the intended boundaries. This issue allows a malicious server to overflow a heap buffer and crash the gvfsd-afp process, resulting in a denial of service.

### References

- https://access.redhat.com/security/cve/CVE-2026-84269 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2526784](https://bugzilla.redhat.com/show_bug.cgi?id=2526784) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gvfs/-/issues/863

### Affected packages

- `gvfs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gvfs+in%3Atitle+-%3E+in%3Atitle))
  - 1.60.0@nixos-26.05
  - 1.60.0@nixos-unstable
- `gnome.gvfs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gnome.gvfs+in%3Atitle+-%3E+in%3Atitle))
  - 1.60.0@nixos-26.05
  - 1.60.0@nixos-unstable
Affected package maintainers: cc @theCapypara, @jtojnar, @bobby285271, @nekowinston, @thunze

### Additional comment
```
Fixed in 1.61.90

https://gitlab.gnome.org/GNOME/gvfs/-/commit/072a7e02d11f5b7dfa324b70dd0e16d60f9b9e60
```
## [CVE-2026-84268](https://nvd.nist.gov/vuln/detail/CVE-2026-84268)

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

**Gvfs: sftp: heap-based buffer overflow in read_reply()**
A flaw was found in the SFTP backend in gvfs. When mounting a share and reading a file, a malicious SFTP server can cause read_reply() to process a length that exceeds the size requested by the client. The function does not verify the server-provided length against the allocated buffer size, causing the operation to write past the intended boundaries. This issue allows a malicious server to corrupt adjacent heap memory in the gvfsd-sftp process, resulting in a denial of service as the process aborts upon detecting the heap corruption or potentially allowing arbitrary code execution.

### References

- https://access.redhat.com/security/cve/CVE-2026-84268 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2526485](https://bugzilla.redhat.com/show_bug.cgi?id=2526485) (`issue-tracking`, `x_refsource_REDHAT`)
- https://gitlab.gnome.org/GNOME/gvfs/-/issues/862

### Affected packages

- `gvfs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gvfs+in%3Atitle+-%3E+in%3Atitle))
  - 1.60.0@nixos-26.05
  - 1.60.0@nixos-unstable
- `gnome.gvfs` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+gnome.gvfs+in%3Atitle+-%3E+in%3Atitle))
  - 1.60.0@nixos-26.05
  - 1.60.0@nixos-unstable
Affected package maintainers: cc @theCapypara, @jtojnar, @bobby285271, @nekowinston, @thunze

### Additional comment
```
Fixed in 1.61.90

https://gitlab.gnome.org/GNOME/gvfs/-/commit/5ab77256f9c071c7c99a5298db1729cf143bff05
```
# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/559071
