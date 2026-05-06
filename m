From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnutls: gnutls: denial of service via heap buffer overflow in dtls handshake fragment reassembly
Date: Wed, 06 May 2026 06:58:07 +0000
Message-ID: <517157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517157
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-33846](https://nvd.nist.gov/vuln/detail/CVE-2026-33846)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1378)

## Description

A heap buffer overflow vulnerability exists in the DTLS handshake fragment reassembly logic of GnuTLS. The issue arises in merge_handshake_packet() where incoming handshake fragments are matched and merged based solely on handshake type, without validating that the message_length field remains consistent across all fragments of the same logical message. An attacker can exploit this by sending crafted DTLS fragments with conflicting message_length values, causing the implementation to allocate a buffer based on a smaller initial fragment and subsequently write beyond its bounds using larger, inconsistent fragments. Because the merge operation does not enforce proper bounds checking against the allocated buffer size, this results in an out-of-bounds write on the heap. The vulnerability is remotely exploitable without authentication via the DTLS handshake path and can lead to application crashes or potential memory corruption.

## References

- [RHSA-2026:13274](https://access.redhat.com/errata/RHSA-2026:13274) (`vendor-advisory`, `x_refsource_REDHAT`)
- https://access.redhat.com/security/cve/CVE-2026-33846 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2450625](https://bugzilla.redhat.com/show_bug.cgi?id=2450625) (`issue-tracking`, `x_refsource_REDHAT`)

**7.5 HIGH** | CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `gnutls` (3.8.12@nixos-25.11, 3.8.12@nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/517157
