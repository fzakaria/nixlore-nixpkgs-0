From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libarchive: a null pointer dereference vulnerability exists in the acl parser of libarchive
Date: Wed, 08 Apr 2026 12:22:34 +0000
Message-ID: <507927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507927
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-5745](https://nvd.nist.gov/vuln/detail/CVE-2026-5745)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-1006)
- affected package maintainers: cc @jcumming

## Description

A flaw was found in libarchive. A NULL pointer dereference vulnerability exists in the ACL parsing logic, specifically within the archive_acl_from_text_nl() function. When processing a malformed ACL string (such as a bare "d" or "default" tag without subsequent fields), the function fails to perform adequate validation before advancing the pointer. An attacker can exploit this by providing a maliciously crafted archive, causing an application utilizing the libarchive API (such as bsdtar) to crash, resulting in a Denial of Service (DoS).

## References

- https://access.redhat.com/security/cve/CVE-2026-5745 (`x_refsource_REDHAT`, `vdb-entry`)
- [RHBZ#2455921](https://bugzilla.redhat.com/show_bug.cgi?id=2455921) (`issue-tracking`, `x_refsource_REDHAT`)

**5.5 MEDIUM** | CVSS:3.1/AV:L/AC:L/PR:N/UI:R/S:U/C:N/I:N/A:H
- CVSS version: 3.1
- Attack Vector (AV): Local (L)
- Attack Complexity (AC): Low (L)
- Privileges Required (PR): None (N)
- User Interaction (UI): Required (R)
- Scope (S): Unchanged (U)
- Confidentiality (C): None (N)
- Integrity (I): None (N)
- Availability (A): High (H)

Affected packages
- `libarchive` (3.8.6@nixos-25.11, 3.8.4@nixos-unstable)

## Additional comment
```
Upstream issue: https://github.com/libarchive/libarchive/issues/2904
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507927
