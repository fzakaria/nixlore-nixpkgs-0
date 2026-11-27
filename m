From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Librelp: process termination on a malformed tls record
Date: Fri, 27 Nov 2026 13:59:37 +0000
Message-ID: <594163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594163
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-3699)

## [CVE-2026-132889](https://tracker.security.nixos.org/suggestions/by-id/79558) ([NVD](https://nvd.nist.gov/vuln/detail/CVE-2026-132889))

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

**Librelp: process termination on a malformed tls record**
A flaw was found in librelp. When using the GnuTLS driver, an improper error handling vulnerability causes the library to terminate the entire host process upon encountering a Transport Layer Security (TLS) record-level error, rather than disconnecting only the affected session. A remote peer capable of establishing a TLS connection can exploit this flaw by sending a corrupted or invalid record, crashing the host application and leading to a Denial of Service (DoS).

### References

- https://access.redhat.com/security/cve/CVE-2026-132889 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2576327](https://bugzilla.redhat.com/show_bug.cgi?id=2576327) (`issue-tracking`, `x_refsource_REDHAT`)

## Affected packages

- `librelp` ([pull requests](https://github.com/NixOS/nixpkgs/pulls?q=sort%3Aupdated-desc+is%3Apr+librelp+in%3Atitle))
  - 1.12.0@master
  - 1.12.0@release-26.05
  - 1.12.0@release-26.11

# Next steps

- Start here if this is your first security issue: [Triaging and fixing security issues](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#triaging-and-fixing)
- Backports are usually needed: [Backporting security fixes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-backport-pull-requests)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/594163
