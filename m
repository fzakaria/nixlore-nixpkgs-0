From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Samba: remote code execution in samr
Date: Fri, 29 May 2026 09:44:06 +0000
Message-ID: <525510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525510
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-4408](https://nvd.nist.gov/vuln/detail/CVE-2026-4408)
- [Nixpkgs security tracker issue](https://tracker.security.nixos.org/issues/NIXPKGS-2026-1778)

## Description

A flaw was found in Samba. A remote attacker can exploit a misconfiguration in Samba file servers and classic domain controllers that use the "check password script" feature. If this script is configured with the %u substitution character, the client-controlled username is passed without proper escaping of shell meta-characters. This vulnerability allows an attacker to achieve remote command execution on the affected system. This issue primarily affects non-standard configurations where the "check password script" is used with %u and the samba-dcerpcd service is started as a system service.

## References

- https://access.redhat.com/security/cve/CVE-2026-4408 (`vdb-entry`, `x_refsource_REDHAT`)
- [RHBZ#2479762](https://bugzilla.redhat.com/show_bug.cgi?id=2479762) (`issue-tracking`, `x_refsource_REDHAT`)
- https://bugzilla.samba.org/show_bug.cgi?id=16034

**9.0 CRITICAL** | CVSS:3.1/AV:N/AC:H/PR:N/UI:N/S:C/C:H/I:H/A:H
- CVSS version (CVSS): 3.1
- Attack Vector (AV): Network (N)
- Attack Complexity (AC): High (H)
- Privileges Required (PR): None (N)
- User Interaction (UI): None (N)
- Scope (S): Changed (C)
- Confidentiality (C): High (H)
- Integrity (I): High (H)
- Availability (A): High (H)
- Modified Attack Vector (MAV): Network (N)
- Modified Attack Complexity (MAC): High (H)
- Modified Privileges Required (MPR): None (N)
- Modified User Interaction (MUI): None (N)
- Modified Confidentiality (MC): High (H)
- Modified Scope (MS): Changed (C)
- Modified Integrity (MI): High (H)
- Modified Availability (MA): High (H)

Affected packages
- `samba` (4.22.6@nixos-25.11, 4.23.5@nixos-unstable)
- `samba4` (4.22.6@nixos-25.11, 4.23.5@nixos-unstable)
- `sambaFull` (4.22.6@nixos-25.11, 4.23.5@nixos-unstable)
- `samba4Full` (4.22.6@nixos-25.11, 4.23.5@nixos-unstable)

## Additional comment
```
https://www.samba.org/samba/security/CVE-2026-4408.html
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525510
